// M3: WAL mode + backup checksums. Real BackupManager + DatabaseHelper
// against ffi sqflite files in a temp dir.
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/backup/backup_manager.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/models/user.dart';

void main() {
  final testAdmin =
      User(id: 'admin-1', username: 'admin', password: '', userType: 'admin');
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_wal_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
  });

  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });

  var n = 0;
  setUp(() async => DatabaseHelper().switchToFile('wal_live_${n++}.db'));

  Future<String> backupDb() async {
    final r = await BackupManager().createBackup(
        companyId: 'default',
        companyName: 'Test',
        customPath: join(tmp.path, 'out'));
    expect(r.success, isTrue, reason: r.message);
    return r.filePath!;
  }

  Future<String> backupJson() async {
    final r = await BackupManager().createBackup(
        companyId: 'default',
        companyName: 'Test',
        customPath: join(tmp.path, 'out'),
        type: BackupType.json);
    expect(r.success, isTrue, reason: r.message);
    return r.filePath!;
  }

  test('opened database reports journal_mode wal', () async {
    final db = await DatabaseHelper().database;
    final mode = await db.rawQuery('PRAGMA journal_mode');
    expect((mode.first['journal_mode'] as String).toLowerCase(), 'wal');
  });

  test('database backup round-trips and carries a matching sidecar',
      () async {
    final db = await DatabaseHelper().database;
    await db.insert('customers', {'id': 'c1', 'name': 'Wal Customer'});
    final path = await backupDb();
    final sidecar = File(
        join(dirname(path), '${basenameWithoutExtension(path)}.sha256'));
    expect(await sidecar.exists(), isTrue);
    final stored = (await sidecar.readAsString()).trim();
    expect(stored, hasLength(64));
    expect(await BackupManager().verifyBackup(path), isTrue);

    // The backup holds the row written just before it (checkpointed, not
    // left behind in the -wal).
    final probe = await openDatabase(path, readOnly: true);
    expect(await probe.query('customers', where: "id = 'c1'"), hasLength(1));
    await probe.close();
  });

  test('tampered database backup fails verification', () async {
    final path = await backupDb();
    final bytes = await File(path).readAsBytes();
    // Flip a byte past the SQLite header so the file still opens but its
    // bytes no longer match the sidecar.
    bytes[100] = bytes[100] ^ 0xFF;
    await File(path).writeAsBytes(bytes);
    expect(await BackupManager().verifyBackup(path), isFalse);
    final r = await BackupManager()
        .restoreBackup(backupPath: path, actingUser: testAdmin);
    expect(r.success, isFalse);
  });

  test('JSON backup carries a sha256 in _metadata and verifies', () async {
    final db = await DatabaseHelper().database;
    await db.insert('customers', {'id': 'c2', 'name': 'Json Customer'});
    final path = await backupJson();
    final data =
        jsonDecode(await File(path).readAsString()) as Map<String, dynamic>;
    final metadata = data['_metadata'] as Map<String, dynamic>;
    expect(metadata['sha256'], isA<String>());
    expect((metadata['sha256'] as String), hasLength(64));
    expect(await BackupManager().verifyBackup(path), isTrue);
  });

  test('tampered JSON backup fails verification and restore', () async {
    final db = await DatabaseHelper().database;
    await db.insert('customers', {'id': 'c3', 'name': 'Before'});
    final path = await backupJson();
    final data =
        jsonDecode(await File(path).readAsString()) as Map<String, dynamic>;
    (data['customers'] as List).first['name'] = 'Tampered';
    await File(path).writeAsString(jsonEncode(data));
    expect(await BackupManager().verifyBackup(path), isFalse);
    final r = await BackupManager()
        .restoreBackup(backupPath: path, actingUser: testAdmin);
    expect(r.success, isFalse);
  });

  test('legacy backup without a checksum still verifies', () async {
    // A pre-checksum .invoicedb (bare copy, no sidecar) and a pre-checksum
    // JSON file (no sha256 in _metadata) must keep working.
    final db = await DatabaseHelper().database;
    await db.insert('customers', {'id': 'c4', 'name': 'Legacy'});
    final legacyDb = join(tmp.path, 'legacy.invoicedb');
    await File(DatabaseHelper.path!).copy(legacyDb);
    expect(await BackupManager().verifyBackup(legacyDb), isTrue);

    final legacyJson = join(tmp.path, 'legacy.json');
    await File(legacyJson).writeAsString(jsonEncode({
      'customers': [
        {'id': 'c5', 'name': 'Legacy Json'}
      ],
      '_metadata': {'version': '1.0'},
    }));
    expect(await BackupManager().verifyBackup(legacyJson), isTrue);
  });

  test('stale -wal sidecar cannot resurrect replaced data after restore',
      () async {
    final db = await DatabaseHelper().database;
    await db.insert('customers', {'id': 'keep', 'name': 'Backup Row'});
    final path = await backupDb();

    // Live data diverges after the backup; plant a stale -wal next to the
    // live file (as an un-checkpointed WAL would leave behind).
    await db.insert('customers', {'id': 'live-only', 'name': 'Live Row'});
    await db.execute('PRAGMA wal_checkpoint(TRUNCATE)');
    await File('${DatabaseHelper.path!}-wal')
        .writeAsBytes([1, 2, 3, 4, 5, 6, 7, 8]);

    final r = await BackupManager()
        .restoreBackup(backupPath: path, actingUser: testAdmin);
    expect(r.success, isTrue, reason: r.message);

    final after = await DatabaseHelper().database;
    expect(await after.query('customers', where: "id = 'keep'"), hasLength(1));
    expect(
        await after.query('customers', where: "id = 'live-only'"), isEmpty);
    // The planted stale -wal bytes are gone: a fresh -wal may exist (the
    // restored DB re-opens in WAL mode), but it must not be the planted
    // 8-byte file.
    final wal = File('${DatabaseHelper.path!}-wal');
    if (await wal.exists()) {
      expect(await wal.readAsBytes(), isNot([1, 2, 3, 4, 5, 6, 7, 8]));
    }
  });
}

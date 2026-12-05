// H4 + M8 (fix/restore-allowlist): a crafted JSON backup must never plant
// rows in tables outside the restore allowlist, a partial backup must never
// wipe tables it says nothing about, and a JSON restore takes the same
// timestamped safety copy of the live DB as the .invoicedb path.
// Real BackupManager + DatabaseHelper against ffi sqflite files in a temp dir.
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
// M2: restoreBackup() now takes the acting user; these tests restore as admin.
final testAdmin = User(id: 'admin-1', username: 'admin', password: '', userType: 'admin');
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_allowlist_test');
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
  setUp(() async => DatabaseHelper().switchToFile('live_${n++}.db'));

  String writeJson(String name, Map<String, dynamic> data) {
    final path = join(tmp.path, name);
    File(path).writeAsStringSync(
        jsonEncode({...data, '_metadata': {'version': '1.0'}}));
    return path;
  }

  List<String> safetyCopies() {
    final dbDir = Directory(dirname(DatabaseHelper.path!));
    return dbDir
        .listSync()
        .map((e) => e.path)
        .where((p) => p.contains('.pre_restore_backup_'))
        .toList();
  }

  // The seeded admin (id 'user-001', username 'admin') is created by
  // DatabaseHelper._createDB; snapshot it so the test can prove a refused
  // restore leaves it byte-identical.
  Future<Map<String, dynamic>> seededAdmin() async {
    final db = await DatabaseHelper().database;
    final rows = await db.query('users', where: "username = 'admin'");
    expect(rows, hasLength(1));
    return rows.first;
  }

  test('crafted JSON with a users row is refused; admin and data untouched',
      () async {
    final adminBefore = await seededAdmin();
    final db = await DatabaseHelper().database;
    await db.insert('customers', {'id': 'keep', 'name': 'Keep Me'});

    final path = writeJson('evil.json', {
      'customers': [
        {'id': 'c1', 'name': 'New Customer'}
      ],
      'users': [
        {
          'id': 'evil',
          'username': 'eviladmin',
          'password': 'planted',
          'user_type': 'admin',
          'salt': null,
          'password_changed': 1,
        }
      ],
    });

    final result = await BackupManager().restoreBackup(backupPath: path, actingUser: testAdmin);
    expect(result.success, isFalse);
    expect(result.message, contains('users'));

    // No planted row, seeded admin untouched, pre-existing data intact.
    expect(await db.query('users', where: "username = 'eviladmin'"), isEmpty);
    expect(await seededAdmin(), adminBefore);
    expect(await db.query('customers', where: "id = 'keep'"), hasLength(1));
    expect(await db.query('customers', where: "id = 'c1'"), isEmpty);
    expect(safetyCopies(), isEmpty);
  });

  test('settings key is restored (it stays in the allowlist)', () async {
    final path = writeJson('settings.json', {
      'settings': [
        {'key': 'currency', 'value': 'USD'}
      ],
    });

    final result = await BackupManager().restoreBackup(backupPath: path, actingUser: testAdmin);
    expect(result.success, isTrue, reason: result.message);
    final db = await DatabaseHelper().database;
    expect(await db.query('settings', where: "key = 'currency'"),
        [
          {'key': 'currency', 'value': 'USD'}
        ]);
  });

  test('_migration_log and android_metadata keys are refused', () async {
    final db = await DatabaseHelper().database;
    await db.insert('customers', {'id': 'keep', 'name': 'Keep Me'});

    for (final entry in {
      '_migration_log': [
        {
          'id': 1,
          'version': 62,
          'step': 'x',
          'status': 'ok',
          'message': '',
          'applied_at': '2026-01-01',
        }
      ],
      'android_metadata': [
        {'locale': 'en_US'}
      ],
    }.entries) {
      final result = await BackupManager().restoreBackup(
          backupPath: writeJson('bad.json', {entry.key: entry.value}),
          actingUser: testAdmin);
      expect(result.success, isFalse, reason: entry.key);
      expect(result.message, contains(entry.key));
    }
    expect(await db.query('customers', where: "id = 'keep'"), hasLength(1));
    expect(safetyCopies(), isEmpty);
  });

  test('partial backup: absent tables keep their live data', () async {
    final db = await DatabaseHelper().database;
    await db.insert('customers', {'id': 'c-live', 'name': 'Live Customer'});
    await db.insert('products', {'id': 'p-live', 'name': 'Live Product'});

    // The file carries products only — nothing about customers.
    final path = writeJson('partial.json', {
      'products': [
        {'id': 'p-new', 'name': 'New Product'}
      ],
    });

    final result = await BackupManager().restoreBackup(backupPath: path, actingUser: testAdmin);
    expect(result.success, isTrue, reason: result.message);

    // Live customers survive; products (present in the file) were replaced.
    expect(await db.query('customers', where: "id = 'c-live'"), hasLength(1));
    expect(await db.query('products', where: "id = 'p-live'"), isEmpty);
    expect(await db.query('products', where: "id = 'p-new'"), hasLength(1));
    // Safety copy is deleted once the restore succeeds.
    expect(safetyCopies(), isEmpty);
  });

  test('a restore that fails mid-transaction keeps the safety copy', () async {
    final db = await DatabaseHelper().database;
    await db.insert('customers', {'id': 'keep', 'name': 'Keep Me'});

    // Passes the allowlist, then dies inside the transaction:
    // company_info.name is TEXT NOT NULL, so a row without a name violates
    // the constraint. (SQLite lets a TEXT PRIMARY KEY hold NULL, so a null
    // settings key does NOT fail — that quirk is why this uses company_info.)
    final path = writeJson('boom.json', {
      'customers': [
        {'id': 'c1', 'name': 'New Customer'}
      ],
      'company_info': [
        {'id': 1}
      ],
    });

    final result = await BackupManager().restoreBackup(backupPath: path, actingUser: testAdmin);
    expect(result.success, isFalse);
    expect(result.message, contains('pre_restore_backup_'));

    // Transaction rolled back AND the safety copy was kept.
    expect(await db.query('customers', where: "id = 'keep'"), hasLength(1));
    expect(await db.query('customers', where: "id = 'c1'"), isEmpty);
    expect(safetyCopies(), hasLength(1));
    // The kept copy is a usable database with the live data in it.
    final kept = await openDatabase(safetyCopies().single, readOnly: true);
    expect(await kept.query('customers', where: "id = 'keep'"), hasLength(1));
    await kept.close();
  });

  test('verifyBackup rejects a users-key file and accepts a clean one',
      () async {
    final evil = writeJson('evil_verify.json', {
      'users': [
        {'id': 'evil', 'username': 'eviladmin'}
      ],
    });
    expect(await BackupManager().verifyBackup(evil), isFalse);

    final clean = writeJson('clean_verify.json', {
      'customers': [
        {'id': 'c1', 'name': 'New Customer'}
      ],
    });
    expect(await BackupManager().verifyBackup(clean), isTrue);
  });

  test('the app\'s own JSON export restores cleanly (exporter/allowlist agree)',
      () async {
    final db = await DatabaseHelper().database;
    await db.insert('customers', {'id': 'c1', 'name': 'Exported Customer'});
    await db.insert('cash_ledger', {
      'id': 'cl1',
      'entry_type': 'sale',
      'date_time': '2026-01-01',
    });

    final created = await BackupManager().createBackup(
      companyId: 'default',
      companyName: 'Test',
      customPath: join(tmp.path, 'out'),
      type: BackupType.json,
    );
    expect(created.success, isTrue, reason: created.message);
    final exported =
        jsonDecode(File(created.filePath!).readAsStringSync()) as Map<String, dynamic>;
    expect(
        exported.keys.every((k) =>
            k == '_metadata' ||
            BackupManager.allowedJsonRestoreTablesForTest.contains(k)),
        isTrue,
        reason: 'exporter wrote a key outside the restore allowlist: '
            '${exported.keys.toList()}');

    // Wipe live data, then restore the export.
    await db.delete('customers');
    await db.delete('cash_ledger');
    final result =
        await BackupManager().restoreBackup(backupPath: created.filePath!, actingUser: testAdmin);
    expect(result.success, isTrue, reason: result.message);
    expect(await db.query('customers', where: "id = 'c1'"), hasLength(1));
    expect(await db.query('cash_ledger', where: "id = 'cl1'"), hasLength(1));
  });
}

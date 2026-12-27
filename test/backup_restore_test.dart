// Backup restore across app versions (Issues.md #77–80): an older
// .invoicedb is upgraded on reopen, a newer one is refused; old JSON backups
// get item ids and keep the onboarding flag; JSON from a newer build is
// refused cleanly. Real BackupManager + DatabaseHelper against ffi sqflite
// files in a temp dir.
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/backup/backup_manager.dart';
import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_attachment_service.dart';
import 'package:invoiso/models/invoice_attachment.dart';
import 'package:archive/archive_io.dart';
import 'package:image/image.dart' as img;
import 'package:invoiso/services/templates/template_pack_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_restore_test');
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

  // A v49 (v4.4.6) database: current schema minus the purchase-bill tables.
  Future<String> makeV49Backup() async {
    final path = join(tmp.path, 'old_v49.invoicedb');
    final db = await openDatabase(path,
        version: DatabaseHelper().dbVersion,
        onCreate: (db, v) => DatabaseHelper().createDbForTest(db, v));
    for (final t in [
      'suppliers',
      'purchase_bills',
      'purchase_bill_items',
      'stock_transactions',
      'supplier_payments',
    ]) {
      await db.execute('DROP TABLE $t');
    }
    await db.execute('ALTER TABLE products DROP COLUMN last_purchase_date');
    await db.insert('customers', {'id': 'c-old', 'name': 'Old Customer'});
    await db.setVersion(49);
    await db.close();
    return path;
  }

  test('restoring a v49 .invoicedb backup upgrades it to the current schema',
      () async {
    final backupPath = await makeV49Backup();

    final result =
        await BackupManager().restoreBackup(backupPath: backupPath);
    expect(result.success, isTrue, reason: result.message);

    final db = await DatabaseHelper().database;
    expect(await db.getVersion(), DatabaseHelper().dbVersion);
    expect(await db.query('customers', where: "id = 'c-old'"), hasLength(1));
    final tables = (await db.rawQuery(
            "SELECT name FROM sqlite_master WHERE type = 'table'"))
        .map((r) => r['name']);
    expect(tables, containsAll(['suppliers', 'purchase_bills']));
    final productCols = (await db.rawQuery('PRAGMA table_info(products)'))
        .map((c) => c['name']);
    expect(productCols, contains('last_purchase_date'));
  });

  test('a .invoicedb from a newer app version is refused', () async {
    final path = join(tmp.path, 'newer.invoicedb');
    final db = await openDatabase(path,
        version: DatabaseHelper().dbVersion,
        onCreate: (db, v) => DatabaseHelper().createDbForTest(db, v));
    await db.setVersion(DatabaseHelper().dbVersion + 1);
    await db.close();

    final result = await BackupManager().restoreBackup(backupPath: path);
    expect(result.success, isFalse);
    expect(result.message, contains('newer version'));
    expect(await (await DatabaseHelper().database).getVersion(),
        DatabaseHelper().dbVersion);
  });

  test('old JSON backup: items without id get one, onboarding flag kept',
      () async {
    final live = await DatabaseHelper().database;
    await live.insert('settings', {'key': 'onboarding_completed', 'value': 'true'},
        conflictAlgorithm: ConflictAlgorithm.replace);
    final path = writeJson('old.json', {
      'invoices': [
        {'id': 'i1', 'customer_name': 'Old', 'type': 'Invoice', 'date': '2025-01-01'}
      ],
      'invoice_items': [
        {'invoice_id': 'i1', 'product_id': 'p1', 'product_name': 'A', 'quantity': 1, 'product_price': 50},
        {'invoice_id': 'i1', 'product_id': 'p2', 'product_name': 'B', 'quantity': 2, 'product_price': 20},
      ],
      'settings': [
        {'key': 'currency', 'value': 'INR'}
      ],
    });

    final result = await BackupManager().restoreBackup(backupPath: path);
    expect(result.success, isTrue, reason: result.message);

    final db = await DatabaseHelper().database;
    final ids = (await db.query('invoice_items')).map((r) => r['id']).toList();
    expect(ids, hasLength(2));
    expect(ids, everyElement(isNotNull));
    expect(ids.toSet(), hasLength(2));
    // Backups from before v67 have no stored total.
    expect((await db.query('invoices')).single['total_amount'], 90);
    expect(await db.query('settings', where: "key = 'onboarding_completed'"),
        [{'key': 'onboarding_completed', 'value': 'true'}]);
  });

  test('JSON restore replaces every company table (none left with stale rows)',
      () async {
    final live = await DatabaseHelper().database;
    const kept = {'users', '_migration_log', 'sqlite_sequence', 'android_metadata'};
    final tables = (await live.rawQuery(
            "SELECT name FROM sqlite_master WHERE type='table'"))
        .map((r) => r['name'] as String)
        .where((t) => !kept.contains(t))
        .toList();
    for (final t in tables) {
      final cols = await live.rawQuery('PRAGMA table_info($t)');
      await live.insert(t, {
        for (final c in cols)
          if (!(c['pk'] == 1 && c['type'] == 'INTEGER')) c['name'] as String: 'x'
      });
    }
    final path = writeJson('empty.json', {'settings': <Map<String, dynamic>>[]});

    final result = await BackupManager().restoreBackup(backupPath: path);
    expect(result.success, isTrue, reason: result.message);

    final db = await DatabaseHelper().database;
    for (final t in tables) {
      expect(await db.query(t), isEmpty, reason: '$t kept rows after restore');
    }
  });

  test('JSON from a newer build is refused with a readable message', () async {
    final db = await DatabaseHelper().database;
    await db.insert('customers', {'id': 'keep', 'name': 'Keep Me'});

    for (final data in [
      {'future_table': [{'id': 'x'}]},
      {'customers': [{'id': 'c1', 'name': 'New', 'loyalty_tier': 'gold'}]},
    ]) {
      final result = await BackupManager()
          .restoreBackup(backupPath: writeJson('newer.json', data));
      expect(result.success, isFalse);
      expect(result.message, contains('newer version'));
    }
    expect(await db.query('customers', where: "id = 'keep'"), hasLength(1));
  });

  // ── A backup file is not trusted (Issues.md #16) ──

  test('JSON restore never adds a login or a recovery code', () async {
    final db = await DatabaseHelper().database;
    await db.insert('users', {'id': 'me', 'username': 'me', 'user_type': 'admin'});
    final users = await db.query('users');
    final path = writeJson('planted.json', {
      'users': [
        {'id': 'me', 'username': 'me', 'password': 'known', 'user_type': 'admin'},
        {'id': 'evil', 'username': 'evil', 'password': 'known', 'user_type': 'admin'},
      ],
      'customers': [{'id': 'c1', 'name': 'Restored'}],
      'settings': [
        {'key': 'recovery_codes', 'value': '{"me":{"hash":"known","salt":"s"}}'},
        {'key': 'currency', 'value': 'INR'},
      ],
    });
    Future<List<Object?>> codes() async =>
        (await db.query('settings', where: "key = 'recovery_codes'"))
            .map((r) => r['value']).toList();

    // No code on this device: the file's is not taken over.
    var result = await BackupManager().restoreBackup(backupPath: path);
    expect(result.success, isTrue, reason: result.message);
    expect(await db.query('users'), users);
    expect(await codes(), isEmpty);
    expect((await db.query('customers')).single['name'], 'Restored');

    // This device's own code survives the restore.
    await db.insert('settings', {'key': 'recovery_codes', 'value': 'mine'});
    result = await BackupManager().restoreBackup(backupPath: path);
    expect(result.success, isTrue, reason: result.message);
    expect(await codes(), ['mine']);
  });

  test('JSON table and column names cannot carry SQL', () async {
    final db = await DatabaseHelper().database;
    await db.insert('customers', {'id': 'keep', 'name': 'Keep Me'});
    final users = await db.query('users');
    for (final data in [
      {'Users': [{'id': 'evil', 'username': 'evil'}]},
      {'main.users': [{'id': 'evil', 'username': 'evil'}]},
      {'users(id, username) VALUES ("evil", "evil") --': [{'id': 'x'}]},
      {'sqlite_master': [{'name': 'x'}]},
      {'customers': [{'id': 'c1', 'name) VALUES ("a", "b") --': 'x'}]},
    ]) {
      final result = await BackupManager()
          .restoreBackup(backupPath: writeJson('sql.json', data));
      expect(result.success, isFalse, reason: '$data');
      expect(await db.query('users'), users);
      expect((await db.query('customers')).single['id'], 'keep');
    }
  });

  test('a database that is not from this app is refused, live data stays', () async {
    final path = join(tmp.path, 'other.invoicedb');
    final other = await openDatabase(path, version: DatabaseHelper().dbVersion,
        onCreate: (db, _) => db.execute('CREATE TABLE notes (id TEXT)'));
    await other.close();
    await (await DatabaseHelper().database)
        .insert('customers', {'id': 'keep', 'name': 'Keep Me'});

    final result = await BackupManager().restoreBackup(backupPath: path);
    expect(result.success, isFalse);
    expect(result.message, contains('not a'));
    expect((await (await DatabaseHelper().database).query('customers')).single['id'], 'keep');
  });

  // ── Batch-wise stock (BatchStockPlan.md P8) ──

  Future<void> seedBatches() async {
    await ProductService.insertProduct(Product(
        id: 'vac', name: 'PPR Vaccine', description: '', price: 230, stock: 0,
        hsncode: '', tax_rate: 0));
    await BatchService.enableMode();
    final b = await BatchService.upsertByNumber(
        productId: 'vac', batchNumber: 'B-1', expiryDate: '2027-06-30',
        manufactureDate: '2026-01-31', mrp: 280, purchaseCost: 167.42, salePrice: 210);
    await BatchService.addStock(b.id, 12);
  }

  for (final type in [BackupType.json, BackupType.database]) {
    test('${type.name} backup round-trips batches, their details and the mode', () async {
      await seedBatches();
      final before = await (await DatabaseHelper().database).query('product_batches');
      final r = await BackupManager().createBackup(
          companyId: 'default', companyName: 'Test', type: type,
          customPath: join(tmp.path, 'out_${type.name}'));
      expect(r.success, isTrue, reason: r.message);

      await DatabaseHelper().switchToFile('live_${n++}.db'); // empty company
      final result = await BackupManager().restoreBackup(backupPath: r.filePath!);
      expect(result.success, isTrue, reason: result.message);

      final db = await DatabaseHelper().database;
      expect(await db.query('product_batches'), before);
      expect(await BatchService.isModeOn(), isTrue);
      expect((await ProductService.getProductById('vac'))!.stock, 12);
    });
  }

  test('restoring an old JSON backup (no batches) clears batches and turns the mode off', () async {
    await seedBatches();
    final path = writeJson('pre_batch.json', {
      'products': [
        {'id': 'old', 'name': 'Old Item', 'price': 10, 'stock': 3}
      ],
      'settings': [
        {'key': 'currency', 'value': 'INR'}
      ],
    });
    final result = await BackupManager().restoreBackup(backupPath: path);
    expect(result.success, isTrue, reason: result.message);
    final db = await DatabaseHelper().database;
    expect(await db.query('product_batches'), isEmpty);
    expect(await BatchService.isModeOn(), isFalse);
  });

  // ── Invoice photos in .invoicedb backups ──

  Future<void> addPhotos(String invoiceId, int count) async {
    final src = join(tmp.path, 'src_$invoiceId.jpg');
    File(src).writeAsBytesSync(img.encodeJpg(img.Image(width: 20, height: 10)));
    await InvoiceAttachmentService.sync(invoiceId, [
      for (var i = 0; i < count; i++)
        AttachmentDraft(path: src, isPublic: i.isEven, caption: 'c$i'),
    ]);
  }

  bool isZip(String path) {
    final b = File(path).readAsBytesSync();
    return b.length > 2 && b[0] == 0x50 && b[1] == 0x4B;
  }

  Future<String> backup() async {
    final r = await BackupManager().createBackup(
        companyId: 'default', companyName: 'Test', customPath: join(tmp.path, 'out'));
    expect(r.success, isTrue, reason: r.message);
    return r.filePath!;
  }

  test('no photos: backup stays a bare SQLite file', () async {
    final path = await backup();
    expect(isZip(path), isFalse);
    expect(await BackupManager().verifyBackup(path), isTrue);
  });

  test('photos: zip backup round-trips database rows and files', () async {
    await addPhotos('inv1', 3);
    final before = await InvoiceAttachmentService.listFor('inv1');
    final bytes = {
      for (final a in before)
        a.fileName: File(InvoiceAttachmentService.filePath(a)).readAsBytesSync()
    };
    final path = await backup();
    expect(isZip(path), isTrue);
    expect(await BackupManager().verifyBackup(path), isTrue);

    // Change things after the backup: drop a photo, add another invoice's.
    await InvoiceAttachmentService.sync('inv1', []);
    await addPhotos('inv2', 1);

    final r = await BackupManager().restoreBackup(backupPath: path);
    expect(r.success, isTrue, reason: r.message);

    final after = await InvoiceAttachmentService.listFor('inv1');
    expect(after.map((a) => [a.id, a.isPublic, a.caption]),
        before.map((a) => [a.id, a.isPublic, a.caption]));
    for (final a in after) {
      expect(File(InvoiceAttachmentService.filePath(a)).readAsBytesSync(),
          bytes[a.fileName]);
    }
    expect(await InvoiceAttachmentService.listFor('inv2'), isEmpty);
    expect(Directory(InvoiceAttachmentService.invoiceDir('inv2')).existsSync(),
        isFalse);
    // No leftovers next to the database.
    final dbDir = Directory(dirname(DatabaseHelper.path!));
    expect(
        dbDir.listSync(recursive: true).map((e) => e.path).where(
            (p) => p.contains('.restore_') || p.contains('.pre_restore')),
        isEmpty);
  });

  test('restoring a photo-less backup clears the current photos', () async {
    final path = await backup(); // bare SQLite, no photos
    await addPhotos('inv1', 2);
    final r = await BackupManager().restoreBackup(backupPath: path);
    expect(r.success, isTrue, reason: r.message);
    expect(await InvoiceAttachmentService.listFor('inv1'), isEmpty);
    expect(Directory(InvoiceAttachmentService.companyDir).existsSync(), isFalse);
  });

  test('zip entries outside the backup layout are never written', () async {
    await addPhotos('inv1', 1);
    final good = await backup();
    // Rebuild the zip with an extra "../escape.txt" entry.
    final archive = ZipDecoder().decodeBytes(File(good).readAsBytesSync());
    archive.addFile(ArchiveFile('../escape.txt', 4, [1, 2, 3, 4]));
    archive.addFile(ArchiveFile('attachments/../../escape2.txt', 4, [1, 2, 3, 4]));
    final evil = join(tmp.path, 'evil.invoicedb');
    File(evil).writeAsBytesSync(ZipEncoder().encode(archive));

    final r = await BackupManager().restoreBackup(backupPath: evil);
    expect(r.success, isTrue, reason: r.message);
    final dbDir = dirname(DatabaseHelper.path!);
    expect(File(join(dirname(dbDir), 'escape.txt')).existsSync(), isFalse);
    expect(File(join(dbDir, 'escape.txt')).existsSync(), isFalse);
    expect(File(join(dbDir, 'escape2.txt')).existsSync(), isFalse);
    expect((await InvoiceAttachmentService.listFor('inv1')).length, 1);
  });

  test('active template: backup carries its file, restore on a fresh PC installs it', () async {
    SharedPreferences.setMockInitialValues({});
    final pack = utf8.encode('INVDEV1\n${jsonEncode({
      'manifest': {'templateId': 'gst-tax-invoice', 'name': 'GST Tax Invoice', 'version': 2, 'minEngine': 2},
      'layout': {'engine': 2, 'layout': []},
    })}');
    expect((await TemplatePackStore().install(pack)).status, PackInstallStatus.installed);
    await (await DatabaseHelper().database).insert(
        'settings', {'key': 'active_template_pack', 'value': 'gst-tax-invoice'},
        conflictAlgorithm: ConflictAlgorithm.replace);

    final path = await backup(); // no photos, but a template → zip
    expect(isZip(path), isTrue);
    expect(await BackupManager().verifyBackup(path), isTrue);
    final entry = ZipDecoder()
        .decodeBytes(File(path).readAsBytesSync())
        .findFile('templates/gst-tax-invoice.invoiso');
    expect(entry!.content, pack, reason: 'stored exactly as installed');

    // "New PC": template not installed.
    await TemplatePackStore().remove('gst-tax-invoice');
    final r = await BackupManager().restoreBackup(backupPath: path);
    expect(r.success, isTrue, reason: r.message);
    expect((await TemplatePackStore().find('gst-tax-invoice'))!.version, 2);
    expect(await TemplatePackStore().bytesOf('gst-tax-invoice'), pack);
  });

  test('restore keeps a newer installed template', () async {
    SharedPreferences.setMockInitialValues({});
    List<int> pack(int v) => utf8.encode('INVDEV1\n${jsonEncode({
          'manifest': {'templateId': 'teal-services', 'name': 'Teal', 'version': v, 'free': true},
          'layout': {'engine': 2, 'layout': []},
        })}');
    await TemplatePackStore().install(Uint8List.fromList(pack(1)));
    await (await DatabaseHelper().database).insert(
        'settings', {'key': 'active_template_pack', 'value': 'teal-services'},
        conflictAlgorithm: ConflictAlgorithm.replace);
    final path = await backup();
    await TemplatePackStore().install(Uint8List.fromList(pack(3)));

    final r = await BackupManager().restoreBackup(backupPath: path);
    expect(r.success, isTrue, reason: r.message);
    expect((await TemplatePackStore().find('teal-services'))!.version, 3);
  });

  test('failed backup leaves no file behind and says so', () async {
    await addPhotos('inv1', 2);
    final photo = File(InvoiceAttachmentService.filePath(
        (await InvoiceAttachmentService.listFor('inv1')).last));
    final dir = Directory(join(tmp.path, 'failed_backup'));
    await Process.run('chmod', ['000', photo.path]); // unreadable midway
    final r = await BackupManager()
        .createBackup(companyId: 'c', companyName: 'Co', customPath: dir.path);
    await Process.run('chmod', ['600', photo.path]);
    expect(r.success, isFalse);
    expect(dir.listSync(), isEmpty);
  }, skip: Platform.isWindows);

  test('a zip without a database is refused and current data kept', () async {
    await addPhotos('inv1', 1);
    final bad = join(tmp.path, 'nodb.invoicedb');
    File(bad).writeAsBytesSync(ZipEncoder().encode(
        Archive()..addFile(ArchiveFile('attachments/x/y.jpg', 3, [1, 2, 3]))));
    expect(await BackupManager().verifyBackup(bad), isFalse);
    final r = await BackupManager().restoreBackup(backupPath: bad);
    expect(r.success, isFalse);
    expect((await InvoiceAttachmentService.listFor('inv1')).length, 1);
  });
}

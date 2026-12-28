import 'dart:io';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:invoiso/database/invoice_total_service.dart';
import 'package:invoiso/common/app_config.dart';
import 'package:invoiso/database/company_registry_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_attachment_service.dart';
import 'package:invoiso/services/templates/template_pack_store.dart';
import 'package:archive/archive_io.dart';
import 'package:crypto/crypto.dart';
import 'package:invoiso/utils/fs_utils.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:share_plus/share_plus.dart';
import 'package:uuid/uuid.dart';

import 'package:invoiso/common/common.dart';
import 'package:invoiso/models/backup_info.dart';
import 'package:invoiso/models/backup_results.dart';
import 'package:invoiso/models/user.dart';

class BackupManager {
  static const String _backupExtension = '.invoicedb';
  static const String _jsonExtension = '.json';
  // Inside a zip .invoicedb: the database, plus attachments/<invoice>/<file>
  // and templates/<templateId>.invoiso (the installed template this company
  // prints with, still encrypted).
  static const String _zipDbName = 'invoice.db';
  static const String _zipAttachmentsDir = 'attachments';
  static const String _zipTemplatesDir = 'templates';

  // Tables excluded from JSON exports (contain sensitive data, or are
  // internal bookkeeping that must never be restored from a file:
  // _migration_log is the migration audit trail, android_metadata is
  // sqflite's own table on Android, not app data).
  static const Set<String> _excludedFromJsonExport = {
    'users',
    '_migration_log',
    'android_metadata',
  };

  // Restore order ensures parent tables are inserted before child tables,
  // preventing foreign-key constraint violations.
  static const List<String> _restoreTableOrder = [
    'customers',
    'products',
    'product_metadata',
    'product_batches',
    'company_info',
    'settings',
    'invoices',
    'invoice_items',
    'invoice_payments',
    'invoice_attachments',
    'customer_credits',
    'refunds',
    'suppliers',
    'purchase_bills',
    'purchase_bill_items',
    'supplier_payments',
    'stock_transactions',
    'cash_ledger',
    'cash_ledger_history',
  ];

  // App-data tables the JSON exporter writes that are NOT in
  // [_restoreTableOrder] (they have no FK order to respect, so they are
  // restored after the ordered tables). The exporter writes exactly these
  // plus [_restoreTableOrder] plus the '_metadata' block — never widen this
  // set to "any existing table".
  static const List<String> _extraJsonRestoreTables = [
    'product_metadata',
    'cash_ledger',
    'cash_ledger_history',
    // L9 audit rows: deleting them on restore would erase the deletion
    // history, so payment_deletes restores like any other app-data table.
    'payment_deletes',
  ];

  // The ONLY tables a JSON backup may restore. Every key of a parsed JSON
  // backup is checked against this set before any SQL runs (see
  // [_validateJsonRestoreKeys]); anything else — including 'users',
  // '_migration_log', 'android_metadata' and any other '_'-prefixed key —
  // makes the restore throw and refuse. 'settings' stays in the set: the
  // exporter writes it and the onboarding carve-out depends on restoring it.
  // The '_metadata' block is not a table and is exempted by the check.
  static const Set<String> _allowedJsonRestoreTables = {
    'customers',
    'products',
    'company_info',
    'settings',
    'invoices',
    'invoice_items',
    'invoice_payments',
    'invoice_attachments',
    'customer_credits',
    'refunds',
    'suppliers',
    'purchase_bills',
    'purchase_bill_items',
    'supplier_payments',
    'stock_transactions',
    'product_metadata',
    'cash_ledger',
    'cash_ledger_history',
    'payment_deletes',
  };

  @visibleForTesting
  static Set<String> get allowedJsonRestoreTablesForTest =>
      _allowedJsonRestoreTables;

  // Throws if [backupData] carries any key that is not an allowed restore
  // table (or the '_metadata' block). Runs before any table name from the
  // file is interpolated into SQL, so a crafted backup can never plant a
  // row in 'users' or any other table outside the allowlist.
  static void _validateJsonRestoreKeys(Map<String, dynamic> backupData) {
    for (final key in backupData.keys) {
      if (key == '_metadata') continue;
      if (_allowedJsonRestoreTables.contains(key)) continue;
      if (key == 'users') {
        throw Exception(
          'Refused to restore JSON backup: the "users" table is never '
          'included in a JSON backup, so this file looks tampered with.',
        );
      }
      throw Exception(
        'This backup was created by a newer version of the app '
        '(unknown table "$key"). Update the app to restore it.',
      );
    }
  }

  // Create backup of the entire database
  Future<BackupResult> createBackup({
    required String companyId,
    required String companyName,
    String? customPath,
    BackupType type = BackupType.database,
  }) async {
    try {
      final timestamp = DateTime.now().toIso8601String().replaceAll(':', '-');
      final backupName =
          'invoice_backup_${_sanitizeForFilename(companyName)}_$timestamp';

      String backupPath;

      if (type == BackupType.database) {
        backupPath =
            await _createDatabaseBackup(backupName, customPath, companyId);
      } else {
        backupPath =
            await _createJsonBackup(backupName, customPath, companyId);
      }

      return BackupResult(
        success: true,
        message: 'Backup created successfully',
        filePath: backupPath,
        timestamp: DateTime.now(),
      );
    } catch (e) {
      return BackupResult(
        success: false,
        message: 'Backup failed: ${e.toString()}',
      );
    }
  }

  // Create database file backup — copies the live DB file while it is open.
  // WAL alone does NOT make a bare copy safe: un-checkpointed pages still
  // live in the -wal file. So the open connection is checkpointed
  // (TRUNCATE) immediately before the copy, which folds every committed
  // page into the main file; only then is the file copied (and zipped).
  // A SHA-256 sidecar (<backupName>.sha256) is written next to the backup
  // so verifyBackup() can detect a tampered or truncated copy.
  Future<String> _createDatabaseBackup(
      String backupName,
      String? customPath,
      String companyId,
      ) async {
    final dbPath = DatabaseHelper.path!;
    final backupDir = customPath != null
        ? (await ensureDirectory(customPath)).path
        : await _getBackupDirectory(companyId);
    final backupPath = join(backupDir, '$backupName$_backupExtension');

    // Checkpoint first so the main file is complete on its own — the -wal
    // sidecar is NOT copied with it.
    final db = await DatabaseHelper().database;
    await db.execute('PRAGMA wal_checkpoint(TRUNCATE)');

    final photos = await _attachmentFiles();
    final template = await _activeTemplateFile();
    if (photos.isEmpty && template == null) {
      // No photos or template: a bare SQLite file, exactly as before — older
      // app versions can still restore it.
      await _writeWhole(backupPath, (part) => File(dbPath).copy(part));
      await _writeChecksumSidecar(backupPath, backupName, backupDir);
      return backupPath;
    }

    // With photos: a zip (same .invoicedb extension) holding the database and
    // this company's attachments folder. Told apart from a bare SQLite file
    // by its first bytes (_isZip).
    await _writeWhole(backupPath, (part) async {
      final encoder = ZipFileEncoder();
      encoder.create(part);
      try {
        await encoder.addFile(File(dbPath), _zipDbName);
        final root = InvoiceAttachmentService.companyDir;
        for (final f in photos) {
          await encoder.addFile(
              f, posix.joinAll([_zipAttachmentsDir, ...split(relative(f.path, from: root))]));
        }
        if (template != null) {
          encoder.addArchiveFile(ArchiveFile(
              '$_zipTemplatesDir/${template.$1}.invoiso', template.$2.length, template.$2));
        }
      } catch (_) {
        try {
          await encoder.close(); // or Windows can't delete the file
        } catch (_) {}
        rethrow;
      }
      await encoder.close();
    });
    await _writeChecksumSidecar(backupPath, backupName, backupDir);
    return backupPath;
  }

  // Writes to a .part file, renamed when complete, so a failed backup (disk
  // full, unreadable photo) never leaves a broken file in the list.
  Future<String> _writeWhole(
      String path, Future<void> Function(String part) write) async {
    final part = File('$path.part');
    try {
      await write(part.path);
      await part.rename(path);
    } catch (_) {
      try {
        if (await part.exists()) await part.delete();
      } catch (_) {}
      rethrow;
    }
    return path;
  }

  // Sidecar path for a database backup: <backupName>.sha256 next to the file.
  String _checksumSidecarPath(String backupPath) {
    final dir = dirname(backupPath);
    final stem = basenameWithoutExtension(backupPath);
    return join(dir, '$stem.sha256');
  }

  // SHA-256 of the backup file, written to its sidecar. verifyBackup()
  // recomputes and compares; a missing sidecar means a pre-checksum backup
  // and is accepted (legacy), a present-but-mismatched one is refused.
  Future<void> _writeChecksumSidecar(
      String backupPath, String backupName, String backupDir) async {
    final bytes = await File(backupPath).readAsBytes();
    final digest = sha256.convert(bytes).toString();
    await File(join(backupDir, '$backupName.sha256')).writeAsString(digest);
  }

  // Returns true when the sidecar (if present) matches the file's bytes.
  Future<bool> _checksumSidecarMatches(String backupPath) async {
    final sidecar = File(_checksumSidecarPath(backupPath));
    if (!await sidecar.exists()) return true; // Pre-checksum backup.
    final expected = (await sidecar.readAsString()).trim();
    final actual = sha256.convert(await File(backupPath).readAsBytes()).toString();
    return expected == actual;
  }

  // Every file in the active company's attachments folder.
  Future<List<File>> _attachmentFiles() async {
    final dir = Directory(InvoiceAttachmentService.companyDir);
    if (!await dir.exists()) return [];
    return dir.list(recursive: true).where((e) => e is File).cast<File>().toList();
  }

  // The installed .invoiso template this company prints with (id + file bytes
  // exactly as stored), or null. Licences are never backed up (§17.5 Q3).
  Future<(String, List<int>)?> _activeTemplateFile() async {
    final rows = await (await DatabaseHelper().database).query('settings',
        where: 'key = ?', whereArgs: [SettingKey.activeTemplatePack.key]);
    final id = rows.isEmpty ? null : rows.first['value'] as String?;
    if (id == null || id.isEmpty) return null;
    final bytes = await TemplatePackStore().bytesOf(id);
    return bytes == null ? null : (id, bytes);
  }

  // Installs templates from a restored zip through the normal install rules
  // (missing → installed, older here → updated, newer here → kept). A
  // template problem never fails the restore.
  Future<void> _installBackedUpTemplates(String dir) async {
    final folder = Directory(dir);
    if (!await folder.exists()) return;
    final store = TemplatePackStore();
    await for (final f in folder.list()) {
      if (f is! File || !f.path.endsWith('.invoiso')) continue;
      try {
        await store.install(await f.readAsBytes());
      } catch (_) {}
    }
  }

  // A zip starts with "PK"; a bare SQLite backup with "SQLite format 3".
  Future<bool> _isZip(String path) async {
    final raf = await File(path).open();
    try {
      final header = await raf.read(2);
      return header.length == 2 && header[0] == 0x50 && header[1] == 0x4B;
    } finally {
      await raf.close();
    }
  }

  // Extracts a zip backup into [outDir]: only the database, files under
  // attachments/ and templates/*.invoiso — anything else, or any path
  // escaping [outDir] ("zip slip"), is ignored. Returns the extracted database file.
  Future<File> _extractZip(String zipPath, String outDir,
      {bool databaseOnly = false}) async {
    final input = InputFileStream(zipPath);
    try {
      final archive = ZipDecoder().decodeStream(input);
      for (final entry in archive.files) {
        if (!entry.isFile) continue;
        final name = entry.name;
        if (databaseOnly && name != _zipDbName) continue;
        final isTemplate = name.startsWith('$_zipTemplatesDir/') && name.endsWith('.invoiso');
        if (name != _zipDbName && !name.startsWith('$_zipAttachmentsDir/') && !isTemplate) {
          continue;
        }
        final target = normalize(join(outDir, joinAll(posix.split(name))));
        if (!isWithin(outDir, target)) continue;
        await Directory(dirname(target)).create(recursive: true);
        final out = OutputFileStream(target);
        entry.writeContent(out);
        await out.close();
      }
    } finally {
      await input.close();
    }
    final db = File(join(outDir, _zipDbName));
    if (!await db.exists()) {
      throw const FormatException('Backup archive has no database');
    }
    return db;
  }

  // Create JSON export backup (excludes sensitive tables such as 'users')
  Future<String> _createJsonBackup(
      String backupName,
      String? customPath,
      String companyId,
      ) async {
    final backupDir = customPath != null
        ? (await ensureDirectory(customPath)).path
        : await _getBackupDirectory(companyId);
    final backupPath = join(backupDir, '$backupName$_jsonExtension');

    final backupData = await _exportDataToJson(await DatabaseHelper().database);

    return _writeWhole(backupPath,
        (part) => File(part).writeAsString(jsonEncode(backupData)));
  }

  // Export database data to JSON format (sensitive tables excluded)
  Future<Map<String, dynamic>> _exportDataToJson(Database database) async {
    final backupData = <String, dynamic>{};

    final tables = await database.rawQuery(
        "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'"
    );

    for (final table in tables) {
      final tableName = table['name'] as String;
      if (_excludedFromJsonExport.contains(tableName)) continue;
      final tableData = await database.query(tableName);
      backupData[tableName] = tableData;
    }

    // SHA-256 over the table data only (never over _metadata itself, so
    // the checksum is verifiable from the file alone). verifyBackup()
    // recomputes it the same way; a file without one is a pre-checksum
    // backup and is accepted as legacy.
    final digest =
        sha256.convert(utf8.encode(jsonEncode(backupData))).toString();

    backupData['_metadata'] = {
      'created_at': DateTime.now().toIso8601String(),
      'version': '1.0',
      'app_name': AppConfig.name,
      'backup_type': 'json_export',
      'record_count': backupData.length - 1,
      'sha256': digest,
    };

    return backupData;
  }

  // Restore from backup. Phase-1 service-layer admin check (M2): a
  // non-admin actor is refused with a failed [BackupResult] before any file
  // is read or the live database is touched. The UI gate stays in place as
  // well (defence in depth).
  Future<BackupResult> restoreBackup({
    required String backupPath,
    required User actingUser,
  }) async {
    if (!actingUser.isAdmin()) {
      return BackupResult(
        success: false,
        message: 'Admin only',
      );
    }
    try {
      final backupFile = File(backupPath);
      if (!await backupFile.exists()) {
        return BackupResult(
          success: false,
          message: 'Backup file not found',
        );
      }

      // Verify integrity before touching the live database
      if (!await verifyBackup(backupPath)) {
        // verifyBackup only answers yes/no; recover the specific reason for
        // a JSON file so the refusal still names the problem (e.g. the
        // unknown table) instead of the generic corruption message.
        final reason = backupPath.endsWith(_jsonExtension)
            ? await _jsonRefusalMessage(backupPath)
            : null;
        return BackupResult(
          success: false,
          message: reason ?? 'Backup file is corrupted or invalid',
        );
      }

      final extension = backupPath.split('.').last;

      if (extension == _backupExtension.replaceAll('.', '')) {
        await _restoreFromDatabaseBackup(backupPath);
      } else if (extension == _jsonExtension.replaceAll('.', '')) {
        await _restoreFromJsonBackup(backupPath);
      } else {
        return BackupResult(
          success: false,
          message: 'Unsupported backup format',
        );
      }

      return BackupResult(
        success: true,
        message: 'Backup restored successfully',
        filePath: backupPath,
        timestamp: DateTime.now(),
      );
    } catch (e) {
      return BackupResult(
        success: false,
        message: 'Restore failed: ${e.toString()}',
      );
    }
  }

  // Restore from database backup.
  // Takes a safety copy first, then replaces the file and re-initializes the
  // singleton so all subsequent DB calls get a live connection.
  Future<void> _restoreFromDatabaseBackup(String backupPath) async {
    final dbPath = DatabaseHelper.path!;
    // A zip backup is unpacked next to the database (same disk, so its
    // attachments folder can simply be renamed into place).
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final unpackDir = join(dirname(dbPath), '.restore_$stamp');
    try {
      final isZip = await _isZip(backupPath);
      final sourceDb =
          isZip ? (await _extractZip(backupPath, unpackDir)).path : backupPath;
      await _restoreDatabaseFile(sourceDb,
          attachmentsFrom: isZip ? join(unpackDir, _zipAttachmentsDir) : null);
      if (isZip) await _installBackedUpTemplates(join(unpackDir, _zipTemplatesDir));
    } finally {
      final unpacked = Directory(unpackDir);
      if (await unpacked.exists()) await unpacked.delete(recursive: true);
    }
  }

  // Swaps in [backupPath] as the live database and the photos in
  // [attachmentsFrom] (none for an old / photo-less backup) as this
  // company's attachments folder. Both current copies are kept aside until
  // the new database opens, and put back if anything fails.
  Future<void> _restoreDatabaseFile(String backupPath,
      {String? attachmentsFrom}) async {
    // Reopening a newer file would silently stamp it down to our version
    // (no onDowngrade) and run the app on a schema it doesn't know.
    final backupDb =
        await openDatabase(backupPath, readOnly: true, singleInstance: false);
    final backupVersion = await backupDb.getVersion();
    await backupDb.close();
    if (backupVersion > DatabaseHelper().dbVersion) {
      throw Exception(
        'This backup was created by a newer version of the app '
        '(database v$backupVersion). Update the app to restore it.',
      );
    }

    final dbPath = DatabaseHelper.path!;
    // Timestamped so a copy kept by an earlier failed restore isn't overwritten.
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final safetyPath = '$dbPath.pre_restore_backup_$stamp';

    // Checkpoint first: with WAL enabled the live file alone may be
    // missing committed pages still in the -wal, so a safety copy taken
    // before the checkpoint would be stale.
    final liveDb = await DatabaseHelper().database;
    await liveDb.execute('PRAGMA wal_checkpoint(TRUNCATE)');

    // Safety copy of current database
    await File(dbPath).copy(safetyPath);
    // Current photos belong to the database being replaced: set them aside.
    final photosDir = Directory(InvoiceAttachmentService.companyDir);
    final photosSafety = Directory('${photosDir.path}.pre_restore_$stamp');
    if (await photosDir.exists()) await photosDir.rename(photosSafety.path);

    var keepSafetyCopy = false;
    try {
      // Close singleton and null its reference
      await DatabaseHelper().close();

      // WAL sidecars belong to the OLD file: a stale -wal left beside the
      // replaced file would be replayed onto the restored database on the
      // next open and resurrect replaced rows. Closing the last connection
      // checkpoints and normally removes them, but delete explicitly so a
      // leftover can never resurrect data after a restore.
      for (final suffix in ['-wal', '-shm']) {
        final sidecar = File('$dbPath$suffix');
        if (await sidecar.exists()) await sidecar.delete();
      }

      // Replace the database file on disk
      await File(backupPath).copy(dbPath);
      if (attachmentsFrom != null && await Directory(attachmentsFrom).exists()) {
        await photosDir.parent.create(recursive: true);
        await Directory(attachmentsFrom).rename(photosDir.path);
      }

      // Re-initialize through the singleton — runs migrations if needed
      await DatabaseHelper().reinitialize();
    } catch (e) {
      // Restore safety copy on failure
      try {
        await DatabaseHelper().close();
        await File(safetyPath).copy(dbPath);
        if (await photosDir.exists()) await photosDir.delete(recursive: true);
        if (await photosSafety.exists()) await photosSafety.rename(photosDir.path);
        await DatabaseHelper().reinitialize();
      } catch (rollbackError) {
        // Rollback failed — the safety copy is now the only good copy of the
        // user's data, so keep it and tell the user where it is.
        keepSafetyCopy = true;
        throw Exception(
          'Restore failed ($e) and rollback failed ($rollbackError). '
          'Your previous data is saved at: $safetyPath',
        );
      }
      rethrow;
    } finally {
      // Clean up safety copy only once the live DB is known-good
      if (!keepSafetyCopy) {
        final safetyFile = File(safetyPath);
        if (await safetyFile.exists()) await safetyFile.delete();
        if (await photosSafety.exists()) await photosSafety.delete(recursive: true);
      }
    }
  }

  // Restore from JSON backup
  Future<void> _restoreFromJsonBackup(String backupPath) async {
    final jsonContent = await File(backupPath).readAsString();
    final backupData = jsonDecode(jsonContent) as Map<String, dynamic>;

    // Allowlist first: refuse any key outside the set before a JSON-supplied
    // table name can reach SQL at all.
    _validateJsonRestoreKeys(backupData);

    // Validate metadata version
    const supportedVersion = '1.0';
    final metadata = backupData['_metadata'] as Map<String, dynamic>?;
    if (metadata != null) {
      final backupVersion = metadata['version'] as String?;
      if (backupVersion != null && backupVersion != supportedVersion) {
        throw Exception(
          'Incompatible backup version: $backupVersion. '
          'This backup was created with a newer version of the app.',
        );
      }
    }

    final database = await DatabaseHelper().database;

    // A backup from a newer build can carry tables/columns we don't have —
    // refuse up front instead of failing mid-restore with a raw SQL error.
    // Every key here has already passed the allowlist, so interpolating it
    // is safe; '_metadata' is the exporter's own block, not a table.
    for (final entry in backupData.entries) {
      if (entry.key == '_metadata') continue;
      final cols = (await database.rawQuery('PRAGMA table_info(${entry.key})'))
          .map((c) => c['name'] as String)
          .toSet();
      final unknown = cols.isEmpty
          ? entry.key
          : (entry.value as List<dynamic>)
              .expand((row) => (row as Map<String, dynamic>).keys)
              .where((k) => !cols.contains(k))
              .map((k) => '${entry.key}.$k')
              .firstOrNull;
      if (unknown != null) {
        throw Exception(
          'This backup was created by a newer version of the app '
          '(unknown $unknown). Update the app to restore it.',
        );
      }
    }

    // Same timestamped safety copy of the live DB as _restoreDatabaseFile
    // takes: kept if the restore fails, deleted once it succeeds.
    // Checkpoint first (WAL): otherwise the copy may miss committed pages
    // still in the -wal.
    final dbPath = DatabaseHelper.path!;
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final safetyPath = '$dbPath.pre_restore_backup_$stamp';
    await database.execute('PRAGMA wal_checkpoint(TRUNCATE)');
    await File(dbPath).copy(safetyPath);
    var keepSafetyCopy = false;
    try {
      await database.transaction((txn) async {
        // Onboarding is device setup, not company data — a backup taken before
        // the wizard existed must not send the user through it again.
        final onboarding = await txn.query('settings',
            where: 'key = ?', whereArgs: ['onboarding_completed']);
        // H4: recovery-code hashes live in settings, so a crafted JSON
        // backup could otherwise plant a code for a known admin id and
        // reset that admin's password from the forgot-password screen.
        // The live row is kept (like onboarding) and the file's row is
        // never imported; a database-file backup still carries it.
        final recoveryCodes = await txn.query('settings',
            where: 'key = ?', whereArgs: ['recovery_codes']);

        // Clear existing data in reverse FK order — but ONLY for tables the
        // backup actually carries. Tables absent from the file keep their
        // live data: a partial backup must never wipe a table it says
        // nothing about.
        for (final tableName in [..._restoreTableOrder, ..._extraJsonRestoreTables].reversed) {
          if (!backupData.containsKey(tableName)) continue;
          await txn.delete(tableName);
        }

        // Restore in FK-safe order (parents before children)
        for (final tableName in _restoreTableOrder) {
          if (!backupData.containsKey(tableName)) continue;
          final tableData = backupData[tableName] as List<dynamic>;
          for (final row in tableData) {
            final values = Map<String, dynamic>.from(row as Map<String, dynamic>);
            if (tableName == 'settings' &&
                values['key'] == 'recovery_codes') {
              continue;
            }
            // Pre-v37 backups have no invoice_items.id.
            if (tableName == 'invoice_items' && values['id'] == null) {
              values['id'] = const Uuid().v4();
            }
            await txn.insert(
              tableName,
              values,
              conflictAlgorithm: ConflictAlgorithm.replace,
            );
          }
        }
        // Extra app-data tables (no FK order to respect).
        for (final tableName in _extraJsonRestoreTables) {
          if (!backupData.containsKey(tableName)) continue;
          final tableData = backupData[tableName] as List<dynamic>;
          for (final row in tableData) {
            await txn.insert(
              tableName,
              Map<String, dynamic>.from(row as Map<String, dynamic>),
              conflictAlgorithm: ConflictAlgorithm.replace,
            );
          }
        }
        // A backup from before batch-wise stock carries products but no
        // product_batches: the live batches belong to the products being
        // replaced, so they go too (and the mode setting with them, when
        // settings were restored). A partial backup with no products
        // says nothing about batches and leaves them alone.
        if (backupData.containsKey('products') &&
            !backupData.containsKey('product_batches')) {
          await txn.delete('product_batches');
          await txn.delete('settings',
              where: 'key = ?', whereArgs: ['batch_stock_mode']);
        }
        if (onboarding.isNotEmpty) {
          await txn.insert('settings', onboarding.first,
              conflictAlgorithm: ConflictAlgorithm.replace);
        }
        if (recoveryCodes.isNotEmpty) {
          await txn.insert('settings', recoveryCodes.first,
              conflictAlgorithm: ConflictAlgorithm.replace);
        }
        // Backups from before v67 have no stored totals, and a planted
        // total_amount must never be trusted: recompute inside the
        // restore transaction. A partial backup carrying neither
        // invoices nor items says nothing about totals, so it leaves
        // them alone (M8 partial-restore contract).
        if (backupData.containsKey('invoices') ||
            backupData.containsKey('invoice_items')) {
          await InvoiceTotalService.store(txn);
        }
      });
    } catch (e) {
      // The transaction rolled back, so live data is intact — but keep the
      // safety copy and say where it is, exactly as _restoreDatabaseFile does.
      keepSafetyCopy = true;
      throw Exception(
        'JSON restore failed ($e). '
        'Your previous data is saved at: $safetyPath',
      );
    } finally {
      // Clean up safety copy only once the live DB is known-good
      if (!keepSafetyCopy) {
        final safetyFile = File(safetyPath);
        if (await safetyFile.exists()) await safetyFile.delete();
      }
    }
  }

  // Get list of a company's available backups (its own store, plus — for the
  // default company only — the pre-multi-company flat store and the legacy
  // Documents store, so users upgrading from an earlier build still see the
  // backups they made before companies existed).
  Future<List<BackupInfo>> getBackupList(String companyId) async {
    final backups = <String, BackupInfo>{};

    for (final dirPath in {
      await _getBackupDirectory(companyId),
      if (companyId == defaultCompanyId) ...[
        await _legacyFlatBackupDirectory(),
        await _legacyBackupDirectory(),
      ],
    }) {
      final directory = Directory(dirPath);
      if (!await directory.exists()) continue;

      for (final file in await directory.list().toList()) {
        if (file is! File) continue;
        final fileName = basename(file.path);
        if (!fileName.endsWith(_backupExtension) &&
            !fileName.endsWith(_jsonExtension)) {
          continue;
        }
        if (backups.containsKey(fileName)) continue;
        final stat = await file.stat();
        backups[fileName] = BackupInfo(
          fileName: fileName,
          filePath: file.path,
          size: stat.size,
          createdAt: stat.modified,
          type: fileName.endsWith(_backupExtension)
              ? BackupType.database
              : BackupType.json,
        );
      }
    }

    final list = backups.values.toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return list;
  }

  // Delete backup file (and its checksum sidecar, if it has one).
  Future<bool> deleteBackup(String backupPath) async {
    try {
      final file = File(backupPath);
      if (await file.exists()) {
        await file.delete();
        final sidecar = File(_checksumSidecarPath(backupPath));
        if (await sidecar.exists()) await sidecar.delete();
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // Share backup file
  Future<void> shareBackup(String backupPath) async {
    final file = File(backupPath);
    if (await file.exists()) {
      await SharePlus.instance.share(ShareParams(files: [XFile(backupPath)]));
    }
  }

  // Auto backup (scheduled)
  Future<void> performAutoBackup(
      Database database, String companyId, String companyName) async {
    final backups = await getBackupList(companyId);

    if (backups.isEmpty ||
        DateTime.now().difference(backups.first.createdAt).inDays >= 7) {
      await createBackup(companyId: companyId, companyName: companyName);
      await _cleanupOldBackups(companyId);
    }
  }

  // Filesystem-safe fragment for a backup filename — strips characters
  // invalid on Windows/Android and collapses whitespace so a business name
  // like "Acme / Sons: Ltd." doesn't break path handling on any platform.
  String _sanitizeForFilename(String name) {
    final cleaned = name
        .replaceAll(RegExp(r'[<>:"/\\|?*\x00-\x1F]'), '')
        .trim()
        .replaceAll(RegExp(r'\s+'), '_');
    return cleaned.isEmpty ? 'company' : cleaned;
  }

  // Clean up old backups
  Future<void> _cleanupOldBackups(String companyId) async {
    final backups = await getBackupList(companyId);

    if (backups.length > 5) {
      final oldBackups = backups.skip(5);
      for (final backup in oldBackups) {
        await deleteBackup(backup.filePath);
      }
    }
  }

  // Import backup from external source
  Future<BackupResult> importBackup({required User actingUser}) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['invoicedb', 'json'],
      );

      if (result != null && result.files.isNotEmpty) {
        final filePath = result.files.first.path!;
        return await restoreBackup(
          backupPath: filePath,
          actingUser: actingUser,
        );
      }

      return BackupResult(
        success: false,
        message: 'No file selected',
      );
    } catch (e) {
      return BackupResult(
        success: false,
        message: 'Import failed: ${e.toString()}',
      );
    }
  }

  // Download backup file to Downloads folder
  Future<BackupResult> downloadBackup(String backupPath) async {
    try {
      final file = File(backupPath);
      if (!await file.exists()) {
        return BackupResult(success: false, message: 'Backup file not found');
      }

      final downloadsDir = await _getDownloadsDirectory();
      final fileName = basename(backupPath);
      final newPath = join(downloadsDir.path, fileName);

      await file.copy(newPath);

      return BackupResult(
        success: true,
        message: 'Backup downloaded to Downloads folder',
        filePath: newPath,
        timestamp: DateTime.now(),
      );
    } catch (e) {
      return BackupResult(success: false, message: 'Download failed: ${e.toString()}');
    }
  }

  // For a JSON backup that verifyBackup() rejects, recover the specific
  // reason (unknown table, bad version, unparseable JSON) so restoreBackup()
  // can report it. Returns null when no specific reason can be determined.
  Future<String?> _jsonRefusalMessage(String backupPath) async {
    try {
      final data =
          jsonDecode(await File(backupPath).readAsString()) as Map<String, dynamic>;
      _validateJsonRestoreKeys(data);
      final metadata = data['_metadata'] as Map<String, dynamic>?;
      final backupVersion = metadata?['version'] as String?;
      if (backupVersion != null && backupVersion != '1.0') {
        return 'Incompatible backup version: $backupVersion. '
            'This backup was created with a newer version of the app.';
      }
      return null;
    } on Exception catch (e) {
      return e.toString().replaceFirst('Exception: ', '');
    } catch (_) {
      return null;
    }
  }

  // Verify backup integrity
  Future<bool> verifyBackup(String backupPath) async {
    try {
      final file = File(backupPath);
      if (!await file.exists()) return false;

      final extension = backupPath.split('.').last;

      if (extension == _backupExtension.replaceAll('.', '')) {
        // A present sidecar that doesn't match means tampered/truncated.
        if (!await _checksumSidecarMatches(backupPath)) return false;
        if (await _isZip(backupPath)) {
          final tempDir = await Directory.systemTemp.createTemp('invoiso_verify_');
          try {
            // The restore unpacks the rest before it touches the live data.
            final db = await _extractZip(backupPath, tempDir.path,
                databaseOnly: true);
            final tempDb = await openDatabase(db.path,
                readOnly: true, singleInstance: false);
            await tempDb.close();
          } finally {
            await tempDir.delete(recursive: true);
          }
          return true;
        }
        final tempDb = await openDatabase(backupPath, readOnly: true);
        await tempDb.close();
        return true;
      } else if (extension == _jsonExtension.replaceAll('.', '')) {
        final content = await file.readAsString();
        final data = jsonDecode(content) as Map<String, dynamic>;
        // A file that would be refused at restore must fail verification
        // too: same allowlist check, plus the version check.
        _validateJsonRestoreKeys(data);
        final metadata = data['_metadata'] as Map<String, dynamic>?;
        if (metadata != null) {
          final backupVersion = metadata['version'] as String?;
          if (backupVersion != null && backupVersion != '1.0') return false;
          // Stored checksum (if any) must match the table data.
          final stored = metadata['sha256'] as String?;
          if (stored != null) {
            final tables = Map<String, dynamic>.from(data)..remove('_metadata');
            final actual =
                sha256.convert(utf8.encode(jsonEncode(tables))).toString();
            if (actual != stored) return false;
          }
        }
        return true;
      }

      return false;
    } on FileSystemException {
      rethrow; // e.g. disk full: not a bad backup, say what it is
    } catch (e) {
      return false;
    }
  }

  // App-managed store for a company's rolling automatic backups. Lives
  // beside the database (getApplicationSupportDirectory) — a directory the
  // app already created and can always write to — so it never fails even
  // when the user's Documents folder is missing or redirected (Windows +
  // OneDrive). Grouped under the company's id so switching companies can't
  // mix one company's backups into another's list. Users get a copy
  // elsewhere via the Download / Share actions on each backup.
  Future<String> _getBackupDirectory(String companyId) async {
    final supportDir = await getApplicationSupportDirectory();
    return (await ensureDirectory(join(supportDir.path, 'backups', companyId)))
        .path;
  }

  // Where backups landed before per-company grouping existed; kept only for
  // [getBackupList] on the default company, so upgrading users still see
  // backups they made before companies existed.
  Future<String> _legacyFlatBackupDirectory() async {
    final supportDir = await getApplicationSupportDirectory();
    return join(supportDir.path, 'backups');
  }

  // Where even older builds saved backups; kept only for [getBackupList].
  Future<String> _legacyBackupDirectory() async {
    final docsDir = await getApplicationDocumentsDirectory();
    return join(docsDir.path, 'backups');
  }

  Future<Directory> _getDownloadsDirectory() async {
    if (Platform.isAndroid) {
      final dir = Directory('/storage/emulated/0/Download');
      if (await dir.exists()) return dir;
    }

    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      final path = (await getDownloadsDirectory())?.path ?? '';
      if (path.isNotEmpty) return ensureDirectory(path);
    }

    final docs = await getApplicationDocumentsDirectory();
    return ensureDirectory(docs.path);
  }
}

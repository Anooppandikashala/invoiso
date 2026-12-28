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
  // set to "any existing table". Currently empty: product_metadata,
  // cash_ledger and cash_ledger_history moved into [_restoreTableOrder]
  // upstream (4.5.4), so listing them here too would insert them twice.
  static const List<String> _extraJsonRestoreTables = [];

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
    'product_batches',
        if (onboarding.isNotEmpty) {
          await txn.insert('settings', onboarding.first,
              conflictAlgorithm: ConflictAlgorithm.replace);
        }
        // Backups from before v67 have no stored totals, and a planted
        // total_amount must never be trusted: recompute inside the
        // restore transaction.
        await InvoiceTotalService.store(txn);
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

  // Delete backup file
  Future<bool> deleteBackup(String backupPath) async {
    try {
      final file = File(backupPath);
      if (await file.exists()) {
        await file.delete();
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

// M2 phase 1: the three service-layer admin checks. A non-admin actor is
// refused before any database or file work happens; an admin still succeeds.
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/backup/backup_manager.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/payment_service.dart';
import 'package:invoiso/database/user_service.dart';
import 'package:invoiso/models/user.dart';

final adminUser = User(
    id: 'admin-1', username: 'admin', password: '', userType: 'admin');
final regularUser = User(
    id: 'user-1', username: 'regular', password: '', userType: 'user');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoisoadminUser_checks_test');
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
  setUp(() async => DatabaseHelper().switchToFile('admin_checks_${n++}.db'));

  group('UserService.deleteUserSafely', () {
    test('non-admin is refused and the user survives', () async {
      await UserService.insertUser(User(
          id: 'target-1',
          username: 'target',
          password: 'Target123',
          userType: 'user'));
      expect(
          () => UserService.deleteUserSafely('target-1',
              actingUser: regularUser),
          throwsStateError);
      expect(await UserService.userExists('target-1'), isTrue);
    });

    test('admin still deletes', () async {
      await UserService.insertUser(User(
          id: 'target-2',
          username: 'target2',
          password: 'Target123',
          userType: 'user'));
      expect(
          await UserService.deleteUserSafely('target-2',
              actingUser: adminUser),
          isTrue);
      expect(await UserService.userExists('target-2'), isFalse);
    });
  });

  group('PaymentService.deletePayment', () {
    Future<void> seedPayment(String id) async {
      final db = await DatabaseHelper().database;
      await db.insert('invoice_payments', {
        'id': id,
        'invoice_id': 'inv-1',
        'invoice_number': '00000001',
        'receipt_number': 'R1',
        'amount_paid': 250.0,
        'tax_amount_paid': 0.0,
        'previously_paid': 0.0,
        'balance_after': 0.0,
        'date_paid': '2026-11-29',
      });
    }

    Future<bool> paymentExists(String id) async {
      final db = await DatabaseHelper().database;
      final rows = await db.query('invoice_payments',
          where: 'id = ?', whereArgs: [id]);
      return rows.isNotEmpty;
    }

    test('non-admin is refused and the payment survives', () async {
      await seedPayment('pay-1');
      expect(
          () => PaymentService.deletePayment('pay-1',
              actingUser: regularUser),
          throwsStateError);
      expect(await paymentExists('pay-1'), isTrue);
    });

    test('admin still deletes', () async {
      await seedPayment('pay-2');
      await PaymentService.deletePayment('pay-2', actingUser: adminUser);
      expect(await paymentExists('pay-2'), isFalse);
    });
  });

  group('BackupManager.restoreBackup', () {
    test('non-admin is refused before any file is read', () async {
      final result = await BackupManager().restoreBackup(
        backupPath: join(tmp.path, 'does-not-exist.json'),
        actingUser: regularUser,
      );
      expect(result.success, isFalse);
      expect(result.message, contains('Admin only'));
    });

    test('admin restores a JSON backup', () async {
      final path = join(tmp.path, 'ok.json');
      File(path).writeAsStringSync(jsonEncode({
        'customers': [
          {'id': 'c1', 'name': 'Restored Customer'}
        ],
        '_metadata': {'version': '1.0'},
      }));
      final result = await BackupManager().restoreBackup(
        backupPath: path,
        actingUser: adminUser,
      );
      expect(result.success, isTrue, reason: result.message);
      final db = await DatabaseHelper().database;
      expect(await db.query('customers', where: "id = 'c1'"), hasLength(1));
    });
  });
}

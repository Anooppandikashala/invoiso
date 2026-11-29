// M1 login rate limiting: persisted per-username failures, 5 failures locks
// the account (15 minutes first, 1 hour on repeated lockouts), success
// clears, expiry re-allows. Helper unit tests use a fake clock; widget tests
// drive the real _login through failed attempts.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/user_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_registry_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_attachment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_return_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/screens/auth/change_password_screen.dart';
import 'package:invoiso/screens/auth/login_screen.dart';
import 'package:invoiso/services/backend_services.dart';
import 'package:invoiso/utils/login_lockout.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('LoginLockout helper', () {
    late SharedPreferences prefs;
    late DateTime fakeNow;
    late LoginLockout lockout;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      prefs = await SharedPreferences.getInstance();
      fakeNow = DateTime(2026, 11, 29, 12, 0);
      lockout = LoginLockout(now: () => fakeNow);
    });

    test('fresh user is not locked', () async {
      expect(await lockout.lockedUntil(prefs, 'alice'), isNull);
    });

    test('5 failures lock for 15 minutes', () async {
      for (var i = 0; i < 4; i++) {
        expect(await lockout.recordFailure(prefs, 'alice'), isNull);
      }
      final until = await lockout.recordFailure(prefs, 'alice');
      expect(until, isNotNull);
      expect(until, fakeNow.add(const Duration(minutes: 15)));
      expect(await lockout.lockedUntil(prefs, 'alice'), until);
    });

    test('expiry re-allows, and the next lockout is 1 hour', () async {
      for (var i = 0; i < 5; i++) {
        await lockout.recordFailure(prefs, 'alice');
      }
      expect(await lockout.lockedUntil(prefs, 'alice'), isNotNull);
      fakeNow = fakeNow.add(const Duration(minutes: 16));
      expect(await lockout.lockedUntil(prefs, 'alice'), isNull);
      for (var i = 0; i < 4; i++) {
        expect(await lockout.recordFailure(prefs, 'alice'), isNull);
      }
      final until = await lockout.recordFailure(prefs, 'alice');
      expect(until, fakeNow.add(const Duration(hours: 1)));
    });

    test('success clears failures, lockout and escalation', () async {
      for (var i = 0; i < 5; i++) {
        await lockout.recordFailure(prefs, 'alice');
      }
      expect(await lockout.lockedUntil(prefs, 'alice'), isNotNull);
      await lockout.recordSuccess(prefs, 'alice');
      expect(await lockout.lockedUntil(prefs, 'alice'), isNull);
      expect(prefs.getInt('login_failures_alice'), isNull);
      // After a success the escalation restarts: next lockout is 15 min.
      for (var i = 0; i < 5; i++) {
        await lockout.recordFailure(prefs, 'alice');
      }
      expect(await lockout.lockedUntil(prefs, 'alice'),
          fakeNow.add(const Duration(minutes: 15)));
    });

    test('lockouts are per-username', () async {
      for (var i = 0; i < 5; i++) {
        await lockout.recordFailure(prefs, 'alice');
      }
      expect(await lockout.lockedUntil(prefs, 'alice'), isNotNull);
      expect(await lockout.lockedUntil(prefs, 'bob'), isNull);
    });

    test('formatRemaining reads sensibly', () {
      expect(LoginLockout.formatRemaining(const Duration(minutes: 14)),
          '14 minutes');
      expect(LoginLockout.formatRemaining(const Duration(minutes: 1)),
          '1 minute');
      expect(LoginLockout.formatRemaining(const Duration(minutes: 65)),
          '1 hour 5 minutes');
      expect(LoginLockout.formatRemaining(const Duration(hours: 1)), '1 hour');
    });
  });

  group('LoginScreen rate limiting', () {
    late Directory tmp;

    setUpAll(() async {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
      SharedPreferences.setMockInitialValues({});
      tmp = Directory.systemTemp.createTempSync('invoiso_login_lockout_test');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
              const MethodChannel('plugins.flutter.io/path_provider'),
              (call) async => tmp.path);
      await DatabaseHelper().switchToFile('login_lockout_test.db');
      BackendServices.configure(
        settings: SqliteSettingsRepository(),
        companyInfo: SqliteCompanyInfoRepository(),
        invoices: SqliteInvoiceRepository(),
        payments: SqlitePaymentRepository(),
        installation: SqliteInstallationRepository(),
        attachments: SqliteInvoiceAttachmentRepository(),
        returns: SqliteReturnRepository(),
        companyRegistry: SqliteCompanyRegistryRepository(),
      );
    });

    tearDownAll(() async {
      await DatabaseHelper().close();
      tmp.deleteSync(recursive: true);
    });

    Future<void> settle(WidgetTester tester) async {
      for (var i = 0; i < 30; i++) {
        await tester.runAsync(
            () => Future.delayed(const Duration(milliseconds: 50)));
        await tester.pump();
      }
    }

    // SnackBars live on the fake clock: a shown SnackBar stays up until
    // fake time advances past its 4s display time, and a new showSnackBar
    // while one is up only queues behind it. Drain the queue before each
    // attempt so the attempt's own SnackBar is the one on screen.
    Future<void> dismissSnackbars(WidgetTester tester) async {
      for (var i = 0;
          i < 10 && find.byType(SnackBar).evaluate().isNotEmpty;
          i++) {
        await tester.pump(const Duration(seconds: 5));
        await tester.pump(const Duration(milliseconds: 500));
      }
    }

    Future<void> pumpLogin(WidgetTester tester) async {
      tester.view.physicalSize = const Size(1400, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(ProviderScope(
        overrides: sqliteRepositoryOverrides,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const LoginScreen(),
        ),
      ));
      await settle(tester);
    }

    Future<void> attemptLogin(
        WidgetTester tester, String username, String password) async {
      await dismissSnackbars(tester);
      final fields = find.byType(TextField);
      await tester.enterText(fields.at(0), username);
      await tester.enterText(fields.at(1), password);
      await tester.tap(find.text('Sign in'));
      await settle(tester);
    }

    testWidgets('5 failed attempts lock the account; the 6th is refused',
        (tester) async {
      await pumpLogin(tester);
      // Insert AFTER the first pump (see password_policy_test: a DB open
      // before pumpWidget hangs pumpWidget in this harness).
      await tester.runAsync(() => UserService.insertUser(User(
            id: 'u-lockout',
            username: 'lockme',
            password: 'Lockme123',
            userType: 'user',
            passwordChanged: false,
          )));

      for (var i = 0; i < 4; i++) {
        await attemptLogin(tester, 'lockme', 'wrong-pass');
        expect(find.text('Invalid credentials'), findsOneWidget);
      }
      await attemptLogin(tester, 'lockme', 'wrong-pass');
      expect(find.textContaining('Too many failed attempts'), findsOneWidget);
      expect(find.textContaining('15 minutes'), findsOneWidget);

      // Even the CORRECT password is now refused without reaching the DB.
      await attemptLogin(tester, 'lockme', 'Lockme123');
      expect(find.textContaining('Account locked'), findsOneWidget);
      expect(find.byType(ChangePasswordScreen), findsNothing);
    });

    testWidgets('a success after failures clears the counter',
        (tester) async {
      await pumpLogin(tester);
      await tester.runAsync(() => UserService.insertUser(User(
            id: 'u-clear',
            username: 'clearme',
            password: 'Clearme1',
            userType: 'user',
            passwordChanged: false,
          )));

      for (var i = 0; i < 3; i++) {
        await attemptLogin(tester, 'clearme', 'wrong-pass');
        expect(find.text('Invalid credentials'), findsOneWidget);
      }
      // Correct password still works and routes to the forced change.
      await attemptLogin(tester, 'clearme', 'Clearme1');
      expect(find.byType(ChangePasswordScreen), findsOneWidget);

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('login_failures_clearme'), isNull);
      expect(prefs.getInt('login_locked_until_clearme'), isNull);
    });
  });
}

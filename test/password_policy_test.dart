// M9 password policy: one shared validator, admin-created users forced to
// change their password on first login (passwordChanged == false in the DB,
// login routes to ChangePasswordScreen(forced: true)).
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
import 'package:invoiso/utils/password_utils.dart';

void main() {
  group('PasswordPolicy.validate', () {
    test('rejects a password shorter than 8 characters', () {
      expect(PasswordPolicy.validate('Ab1', username: 'alice'),
          contains('8 characters'));
    });

    test('rejects a password with no digit', () {
      expect(PasswordPolicy.validate('abcdefgh', username: 'alice'),
          contains('digit'));
    });

    test('rejects a password with no letter', () {
      expect(PasswordPolicy.validate('12345678', username: 'alice'),
          contains('letter'));
    });

    test('rejects a password equal to the username', () {
      expect(PasswordPolicy.validate('alice123', username: 'alice123'),
          contains('username'));
      expect(PasswordPolicy.validate('Alice123', username: 'alice123'),
          contains('username'));
    });

    test('accepts a valid password', () {
      expect(PasswordPolicy.validate('Alice123', username: 'bob'), isNull);
      expect(PasswordPolicy.validate('s3cure-pass', username: 'alice'),
          isNull);
    });

    test('rejects an empty password', () {
      expect(PasswordPolicy.validate('', username: 'alice'), isNotNull);
      expect(PasswordPolicy.validate(null, username: 'alice'), isNotNull);
    });
  });

  group('admin-created user forced password change', () {
    TestWidgetsFlutterBinding.ensureInitialized();
    late Directory tmp;

    setUpAll(() async {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
      SharedPreferences.setMockInitialValues({});
      tmp = Directory.systemTemp.createTempSync('invoiso_password_policy_test');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
              const MethodChannel('plugins.flutter.io/path_provider'),
              (call) async => tmp.path);
      await DatabaseHelper().switchToFile('password_policy_test.db');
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

    test('insertUser persists passwordChanged == false for a new user',
        () async {
      final user = User(
        id: 'u-new',
        username: 'newuser',
        password: 'Newuser1',
        userType: 'user',
        passwordChanged: false,
      );
      await UserService.insertUser(user);
      final stored = await UserService.getUserByUsername('newuser');
      expect(stored, isNotNull);
      expect(stored!.passwordChanged, isFalse);
      // The stored credentials still verify.
      final loggedIn = await UserService.getUser('newuser', 'Newuser1');
      expect(loggedIn, isNotNull);
      expect(loggedIn!.passwordChanged, isFalse);
    });

    testWidgets('first login routes to ChangePasswordScreen(forced: true)',
        (tester) async {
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
      // Bounded settle (not pumpAndSettle): login init does real async DB /
      // SharedPreferences work that can keep the fake clock busy.
      for (var i = 0; i < 30; i++) {
        await tester.runAsync(
            () => Future.delayed(const Duration(milliseconds: 50)));
        await tester.pump();
      }

      // Insert AFTER the first pump: opening the database (UserService's
      // lazy first open) before pumpWidget hangs pumpWidget in this harness
      // — the insert must happen once the widget tree is already up.
      await tester.runAsync(() => UserService.insertUser(User(
            id: 'u-first-login',
            username: 'firstlogin',
            password: 'Firstlogin1',
            userType: 'user',
            passwordChanged: false,
          )));

      final fields = find.byType(TextField);
      expect(fields, findsAtLeastNWidgets(2));
      await tester.enterText(fields.at(0), 'firstlogin');
      await tester.enterText(fields.at(1), 'Firstlogin1');
      await tester.tap(find.text('Sign in'));
      for (var i = 0; i < 30; i++) {
        await tester.runAsync(
            () => Future.delayed(const Duration(milliseconds: 50)));
        await tester.pump();
      }

      expect(find.byType(ChangePasswordScreen), findsOneWidget);
      final screen =
          tester.widget<ChangePasswordScreen>(find.byType(ChangePasswordScreen));
      expect(screen.forced, isTrue);
    });
  });
}

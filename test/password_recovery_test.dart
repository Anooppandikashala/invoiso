// PasswordRecoveryPlan.md Phase 1: Forgot username lookup (company email /
// phone / password, never the seed placeholders) and the wrong-try waits.
import 'dart:io';
import 'dart:math';

import 'package:flutter/cupertino.dart' show CupertinoLocalizations;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/common/setting_key.dart';
import 'package:invoiso/database/company_info_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/models/company_info.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/providers/locale_provider.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_registry_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_attachment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_return_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/services/backend_services.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/repositories/sqlite/sqlite_auth_repository.dart';
import 'package:invoiso/screens/auth/forgot_password_screen.dart';
import 'package:invoiso/screens/auth/forgot_username_screen.dart';
import 'package:invoiso/screens/settings/user_management_screen_v2.dart';
import 'package:invoiso/screens/auth/recovery_code_screen.dart';
import 'package:invoiso/services/auth/password_recovery.dart';
import 'package:invoiso/utils/password_utils.dart';

User _user(String id, String username, String password, {bool admin = false}) {
  final salt = PasswordUtils.generateSalt();
  return User(
      id: id,
      username: username,
      password: PasswordUtils.hashWithSalt(password, salt),
      userType: admin ? 'admin' : 'user',
      salt: salt);
}

CompanyInfo _company({String email = 'Owner@Shop.com', String phone = '+91 98470 12345'}) =>
    CompanyInfo(name: 'Shop', address: '', phone: phone, email: email, website: '', gstin: '');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('findUsernames', () {
    final users = [
      _user('1', 'owner', 'ownerPass1', admin: true),
      _user('2', 'cashier', 'cashierPass1'),
    ];
    List<String> find(UsernameProof p, String input, {CompanyInfo? company}) =>
        findUsernames(p, input, company: company ?? _company(), users: users);

    test('company email → admin usernames, case and spaces ignored', () {
      expect(find(UsernameProof.email, '  owner@shop.COM '), ['owner']);
      expect(find(UsernameProof.email, 'other@shop.com'), isEmpty);
    });

    test('company phone → admins, with or without country code', () {
      expect(find(UsernameProof.phone, '9847012345'), ['owner']);
      expect(find(UsernameProof.phone, '+91-98470-12345'), ['owner']);
      expect(find(UsernameProof.phone, '12345'), isEmpty, reason: 'part of the number');
    });

    test('seed placeholders and empty Company Info are never proof', () {
      final seed = _company(email: seedCompanyEmail, phone: seedCompanyPhone);
      expect(find(UsernameProof.email, seedCompanyEmail, company: seed), isEmpty);
      expect(find(UsernameProof.phone, seedCompanyPhone, company: seed), isEmpty);
      expect(find(UsernameProof.phone, '+91 $seedCompanyPhone',
          company: _company(phone: '+91 $seedCompanyPhone')), isEmpty);
      final empty = _company(email: '', phone: '');
      expect(find(UsernameProof.email, '', company: empty), isEmpty);
      expect(find(UsernameProof.phone, '', company: empty), isEmpty);
      expect(findUsernames(UsernameProof.email, 'x@y.z', company: null, users: users), isEmpty);
    });

    test('password → the user it belongs to (staff too)', () {
      expect(find(UsernameProof.password, 'cashierPass1'), ['cashier']);
      expect(find(UsernameProof.password, 'ownerPass1'), ['owner']);
      expect(find(UsernameProof.password, 'wrong'), isEmpty);
    });
  });

  group('RecoveryLockout', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));
    final t0 = DateTime(2026, 12, 17, 10);

    Future<Duration?> failTimes(RecoveryLockout l, int n, DateTime at) async {
      Duration? last;
      for (var i = 0; i < n; i++) {
        last = await l.recordFailure(now: at);
      }
      return last;
    }

    test('5 wrong → 1 min, next 5 → 2 min, next 5 → 30 min, then 30 min', () async {
      final l = RecoveryLockout('c1');
      expect(await failTimes(l, 4, t0), isNull);
      expect(await l.remaining(now: t0), isNull);
      expect(await l.recordFailure(now: t0), const Duration(minutes: 1));
      expect(await l.remaining(now: t0.add(const Duration(seconds: 20))),
          const Duration(seconds: 40));
      final t1 = t0.add(const Duration(minutes: 1));
      expect(await l.remaining(now: t1), isNull);
      expect(await failTimes(l, 5, t1), const Duration(minutes: 2));
      final t2 = t1.add(const Duration(minutes: 2));
      expect(await failTimes(l, 5, t2), const Duration(minutes: 30));
      final t3 = t2.add(const Duration(minutes: 30));
      expect(await failTimes(l, 5, t3), const Duration(minutes: 30));
    });

    test('success resets; companies are counted separately', () async {
      final a = RecoveryLockout('a'), b = RecoveryLockout('b');
      await failTimes(a, 5, t0);
      expect(await a.remaining(now: t0), isNotNull);
      expect(await b.remaining(now: t0), isNull);
      await a.reset();
      expect(await a.remaining(now: t0), isNull);
      expect(await failTimes(a, 4, t0), isNull, reason: 'count starts again');
    });
  });

  group('RecoveryCodes format', () {
    test('16 characters from the no-look-alike alphabet, groups of 4', () {
      for (var i = 0; i < 50; i++) {
        final code = RecoveryCodes.generate();
        expect(code, matches(RegExp(r'^[2-9A-HJKMNP-TV-Z]{4}(-[2-9A-HJKMNP-TV-Z]{4}){3}$')));
      }
      expect(RecoveryCodes.alphabet, isNot(matches(RegExp('[01ILOU]'))));
      expect(RecoveryCodes.generate(), isNot(RecoveryCodes.generate()));
    });

    test('typed code: case, spaces and dashes ignored', () {
      expect(RecoveryCodes.normalize(' k7qm-2xrp 9wdt-hf4c '), 'K7QM2XRP9WDTHF4C');
      expect(RecoveryCodes.format('k7qm2xrp9wdthf4c'), 'K7QM-2XRP-9WDT-HF4C');
    });
  });

  group('with database', () {
    late Directory tmp;

    setUpAll(() async {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
      tmp = Directory.systemTemp.createTempSync('invoiso_forgot_username_test');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
              const MethodChannel('plugins.flutter.io/path_provider'),
              (call) async => tmp.path);
      SharedPreferences.setMockInitialValues({});
      await DatabaseHelper().switchToFile('forgot_username_test.db');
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
      final info = (await CompanyInfoService.getCompanyInfo())!;
      await CompanyInfoService.updateCompanyInfo(CompanyInfo(
          id: info.id, name: 'Shop', address: '', phone: '', email: 'owner@shop.com',
          website: '', gstin: ''));
    });

    tearDownAll(() async {
      await DatabaseHelper().close();
      tmp.deleteSync(recursive: true);
    });

    Future<void> settle(WidgetTester tester) async {
      for (var i = 0; i < 20; i++) {
        await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 30)));
        await tester.pump();
      }
    }

    testWidgets('email finds the admin; Use this username pops it; 5 wrong tries lock',
        (tester) async {
      tester.view.physicalSize = const Size(1200, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      String? popped;
      await tester.pumpWidget(ProviderScope(
        overrides: sqliteRepositoryOverrides,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () async => popped = await Navigator.push<String>(context,
                  MaterialPageRoute(builder: (_) => const ForgotUsernameScreen())),
              child: const Text('open'),
            ),
          ),
        ),
      ));
      await tester.tap(find.text('open'));
      await settle(tester);

      for (var i = 0; i < 5; i++) {
        await tester.enterText(find.byType(TextField), 'nobody@shop.com');
        await tester.tap(find.text('Find Username'));
        await settle(tester);
      }
      expect(find.textContaining('Too many wrong tries. Try again in 0:5'), findsOneWidget);
      expect(tester.widget<ElevatedButton>(find.byType(ElevatedButton)).onPressed, isNull);

      // Wait over (clear the stored lock) → right email finds the seeded admin.
      await tester.runAsync(() async {
        final prefs = await SharedPreferences.getInstance();
        for (final k in prefs.getKeys().where((k) => k.startsWith('recovery_locked_until_'))) {
          await prefs.remove(k);
        }
      });
      await tester.pump(const Duration(seconds: 1));
      await settle(tester);
      await tester.enterText(find.byType(TextField), 'OWNER@shop.com');
      await tester.tap(find.text('Find Username'));
      await settle(tester);
      expect(find.text('admin'), findsOneWidget);
      await tester.tap(find.text('Use this username'));
      await settle(tester);
      expect(popped, 'admin');
    });

    test('recovery code: create → verify; a new code replaces the old; per user', () async {
      final codes = RecoveryCodes(SqliteSettingsRepository());
      expect(await codes.hasCode('user-001'), isFalse);
      expect(await codes.verify('user-001', 'K7QM-2XRP-9WDT-HF4C'), isFalse);

      // M2: create() requires the admin acting for themselves.
      final admin1 = _user('user-001', 'boss', 'bossPass1', admin: true);
      final admin2 = _user('user-002', 'boss2', 'bossPass1', admin: true);
      final staff = _user('user-003', 'clerk', 'clerkPass1');
      expect(() => codes.create('user-001', actingUser: staff),
          throwsStateError);
      expect(() => codes.create('user-001', actingUser: admin2),
          throwsStateError);
      final first = await codes.create('user-001', actingUser: admin1, random: Random(1));
      expect(await codes.hasCode('user-001'), isTrue);
      expect(await codes.verify('user-001', first), isTrue);
      expect(await codes.verify('user-001', first.toLowerCase().replaceAll('-', ' ')), isTrue);
      expect(await codes.verify('user-001', first.substring(0, 18)), isFalse);
      expect(await codes.verify('user-002', first), isFalse, reason: 'other user');

      // Stored as a salted hash only.
      final raw = await SqliteSettingsRepository().getSetting(SettingKey.recoveryCodes);
      expect(raw, isNot(contains(RecoveryCodes.normalize(first))));

      final second = await codes.create('user-001', actingUser: admin1, random: Random(2));
      expect(await codes.verify('user-001', first), isFalse, reason: 'old code replaced');
      expect(await codes.verify('user-001', second), isTrue);

      await codes.create('user-002', actingUser: admin2);
      expect(await codes.verify('user-001', second), isTrue, reason: 'other user kept');

      await SqliteSettingsRepository().setSetting(SettingKey.recoveryCodes, 'not json');
      expect(await codes.verify('user-001', second), isFalse);
      expect(await codes.hasCode('user-001'), isFalse);
    });

    test('prompt (D4): admins without a code; Later waits 7 days', () async {
      final codes = RecoveryCodes(SqliteSettingsRepository());
      final admin = _user('adm-p', 'boss', 'bossPass1', admin: true);
      final staff = _user('stf-p', 'clerk', 'clerkPass1');
      final t0 = DateTime(2026, 12, 17);
      expect(await RecoveryCodePrompt.shouldOffer(admin, codes, 'c1', now: t0), isTrue);
      expect(await RecoveryCodePrompt.shouldOffer(staff, codes, 'c1', now: t0), isFalse);
      await RecoveryCodePrompt.later('c1', admin.id, now: t0);
      expect(await RecoveryCodePrompt.shouldOffer(admin, codes, 'c1',
          now: t0.add(const Duration(days: 6, hours: 23))), isFalse);
      expect(await RecoveryCodePrompt.shouldOffer(admin, codes, 'c2', now: t0), isTrue,
          reason: 'other company asks separately');
      expect(await RecoveryCodePrompt.shouldOffer(admin, codes, 'c1',
          now: t0.add(const Duration(days: 7))), isTrue);
      await codes.create(admin.id, actingUser: admin);
      expect(await RecoveryCodePrompt.shouldOffer(admin, codes, 'c2', now: t0), isFalse,
          reason: 'has a code');
    });

    testWidgets('code screen: shows a working code once; Continue needs the tick', (tester) async {
      tester.view.physicalSize = const Size(1200, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      final admin = _user('adm-s', 'owner2', 'ownerPass2', admin: true);
      var done = false;
      await tester.pumpWidget(ProviderScope(
        overrides: sqliteRepositoryOverrides,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                await showRecoveryCode(context, admin);
                done = true;
              },
              child: const Text('open'),
            ),
          ),
        ),
      ));
      await tester.tap(find.text('open'));
      await settle(tester);

      final shown = tester
          .widget<SelectableText>(find.byWidgetPredicate((w) =>
              w is SelectableText && RegExp(r'^\w{4}(-\w{4}){3}$').hasMatch(w.data ?? '')))
          .data!;
      final ok = await tester.runAsync(
          () => RecoveryCodes(SqliteSettingsRepository()).verify(admin.id, shown));
      expect(ok, isTrue);

      final cont = find.widgetWithText(ElevatedButton, 'Continue');
      expect(tester.widget<ElevatedButton>(cont).onPressed, isNull);
      await tester.tap(find.text('I have saved this code'));
      await tester.pump();
      await tester.tap(cont);
      await settle(tester);
      expect(done, isTrue);
    });

    testWidgets('forgot password: recovery code → new password → new code; old code used up',
        (tester) async {
      tester.view.physicalSize = const Size(1200, 1600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      final auth = SqliteAuthRepository();
      final codes = RecoveryCodes(SqliteSettingsRepository());
      final admin = (await tester.runAsync(() => auth.getUserByUsername('admin')))!;
      final oldCode =
          (await tester.runAsync(() => codes.create(admin.id, actingUser: admin)))!;
      await tester.runAsync(() async {
        final prefs = await SharedPreferences.getInstance();
        for (final k in prefs.getKeys().where((k) => k.startsWith('recovery_'))) {
          await prefs.remove(k);
        }
      });

      await tester.pumpWidget(ProviderScope(
        overrides: sqliteRepositoryOverrides,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const ForgotPasswordScreen())),
              child: const Text('open'),
            ),
          ),
        ),
      ));
      await tester.tap(find.text('open'));
      await settle(tester);

      // Recovery code is the default way; a wrong code is refused.
      await tester.enterText(find.widgetWithText(TextField, 'Username'), 'admin');
      await tester.enterText(find.widgetWithText(TextField, 'Recovery Code'), 'AAAA-BBBB-CCCC-DDDD');
      await tester.tap(find.text('Verify'));
      await settle(tester);
      expect(find.text('Wrong username or recovery code.'), findsOneWidget);

      await tester.enterText(
          find.widgetWithText(TextField, 'Recovery Code'), oldCode.toLowerCase());
      await tester.tap(find.text('Verify'));
      await settle(tester);
      await tester.pump(const Duration(milliseconds: 600));
      await settle(tester);
      await tester.enterText(
          find.widgetWithText(TextField, 'New Password (min 8 characters)'), 'brandNew123');
      await tester.enterText(find.widgetWithText(TextField, 'Confirm New Password'), 'brandNew123');
      await tester.tap(find.text('Set New Password'));
      await settle(tester);

      // New code shown; the old one no longer works, the new one does.
      expect(find.text('Your Recovery Code'), findsOneWidget);
      final shown = tester
          .widget<SelectableText>(find.byWidgetPredicate((w) =>
              w is SelectableText && RegExp(r'^\w{4}(-\w{4}){3}$').hasMatch(w.data ?? '')))
          .data!;
      expect(shown, isNot(oldCode));
      expect(await tester.runAsync(() => codes.verify(admin.id, oldCode)), isFalse);
      expect(await tester.runAsync(() => codes.verify(admin.id, shown)), isTrue);
      expect(await tester.runAsync(() => auth.getUser('admin', 'brandNew123')), isNotNull);

      await tester.tap(find.text('I have saved this code'));
      await tester.pump();
      await tester.tap(find.widgetWithText(ElevatedButton, 'Continue'));
      await settle(tester);
      expect(find.text('open'), findsOneWidget, reason: 'back on login');
    });

    testWidgets('forgot password: staff cannot use a recovery code; 5 wrong tries lock',
        (tester) async {
      tester.view.physicalSize = const Size(1200, 1600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      final staff = _user('stf-fp', 'till', 'tillPass1');
      await tester.runAsync(() async {
        await SqliteAuthRepository().insertUser(staff);
        // M2: create() refuses non-admins, so seed a planted code row
        // directly; staff must still be unable to use it.
        await SqliteSettingsRepository().setSetting(SettingKey.recoveryCodes,
            '{"stf-fp":{"hash":"x","salt":"y","createdAt":"2026-01-01"}}');
      });
      await tester.pumpWidget(ProviderScope(
        overrides: sqliteRepositoryOverrides,
        child: const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: ForgotPasswordScreen()),
      ));
      await settle(tester);
      for (var i = 0; i < 5; i++) {
        await tester.enterText(find.widgetWithText(TextField, 'Username'), 'till');
        await tester.enterText(
            find.widgetWithText(TextField, 'Recovery Code'), 'AAAA-BBBB-CCCC-DDDD');
        await tester.tap(find.text('Verify'));
        await settle(tester);
      }
      expect(find.textContaining('Too many wrong tries. Try again in 0:5'), findsOneWidget);

      // Ask support still shows the Installation ID flow.
      await tester.tap(find.text('Ask support'));
      await settle(tester);
      expect(find.widgetWithText(TextField, 'Response Code'), findsOneWidget);
      expect(find.textContaining('Share the Installation ID'), findsOneWidget);
    });

    testWidgets('Users → Change password accepts the right current password (salted)',
        (tester) async {
      tester.view.physicalSize = const Size(1600, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      final auth = SqliteAuthRepository();
      // insertUser hashes + salts the plain password itself.
      final staff = User(id: 'stf-cp', username: 'shopboy', password: 'oldPass123', userType: 'user');
      await tester.runAsync(() => auth.insertUser(staff));
      await tester.pumpWidget(ProviderScope(
        overrides: sqliteRepositoryOverrides,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          // Staff sees only their own account → a single user to change.
          home: Scaffold(body: UserManagementScreenV2(currentUser: staff)),
        ),
      ));
      await settle(tester);
      await tester.tap(find.ancestor(
          of: find.text('Change Password'),
          matching: find.byWidgetPredicate((w) => w is OutlinedButton)));
      await settle(tester);
      await tester.enterText(find.widgetWithText(TextFormField, 'Current Password'), 'oldPass123');
      await tester.enterText(find.widgetWithText(TextFormField, 'New Password'), 'newPass456');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Confirm New Password'), 'newPass456');
      await tester.tap(find.ancestor(
          of: find.text('Change Password'),
          matching: find.byWidgetPredicate((w) => w is ElevatedButton)));
      await settle(tester);
      expect(find.text('Password changed successfully'), findsOneWidget);
      expect(await tester.runAsync(() => auth.getUser('shopboy', 'newPass456')), isNotNull);
    });

    testWidgets('all 7 languages: recovery screens render on a phone without overflow',
        (tester) async {
      tester.view.physicalSize = const Size(400, 1600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      final admin = _user('adm-l10n', 'owner3', 'ownerPass3', admin: true);
      for (final locale in AppLocalizations.supportedLocales) {
        for (final screen in <Widget>[
          const ForgotUsernameScreen(),
          const ForgotPasswordScreen(),
          RecoveryCodeScreen(user: admin),
        ]) {
          await tester.pumpWidget(ProviderScope(
            key: UniqueKey(),
            overrides: sqliteRepositoryOverrides,
            child: MaterialApp(
              locale: locale,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                FallbackLocalizationsDelegate<MaterialLocalizations>(
                    GlobalMaterialLocalizations.delegate),
                FallbackLocalizationsDelegate<WidgetsLocalizations>(
                    GlobalWidgetsLocalizations.delegate),
                FallbackLocalizationsDelegate<CupertinoLocalizations>(
                    GlobalCupertinoLocalizations.delegate),
              ],
              home: screen,
            ),
          ));
          await settle(tester);
          expect(tester.takeException(), isNull, reason: '$locale ${screen.runtimeType}');
        }
      }
    });

    testWidgets('support code: shows the Installation ID, rejects a bad code, switches back',
        (tester) async {
      await tester.runAsync(() async {
        final prefs = await SharedPreferences.getInstance();
        for (final k in prefs.getKeys().where((k) => k.startsWith('recovery_'))) {
          await prefs.remove(k);
        }
      });
      tester.view.physicalSize = const Size(1200, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(ProviderScope(
        overrides: sqliteRepositoryOverrides,
        child: const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: ForgotUsernameScreen()),
      ));
      await settle(tester);
      final installationId =
          await tester.runAsync(() => BackendServices.installation.getOrCreateInstallationId());

      await tester.tap(find.text("Don't remember any of these? Get a code from support"));
      await settle(tester);
      expect(find.text(installationId!), findsOneWidget);
      expect(find.byType(SegmentedButton<UsernameProof>), findsNothing);
      await tester.enterText(find.widgetWithText(TextField, 'Response Code'), 'bm90LWEtY29kZQ==');
      await tester.tap(find.text('Find Username'));
      await settle(tester);
      expect(find.text('Invalid or expired code.'), findsOneWidget);

      await tester.tap(find.text('Use email, phone or password instead'));
      await settle(tester);
      expect(find.byType(SegmentedButton<UsernameProof>), findsOneWidget);
    });
  });
}

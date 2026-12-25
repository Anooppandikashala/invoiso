// L4 pre-login company gate: creating a company requires a logged-in
// admin (creating minted a new default-credential admin). Pre-login
// company SWITCHING deliberately still works — it is how a user picks
// which company to log into.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/company_profile.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/providers/app_config_provider.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/repositories/company_registry_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_attachment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_return_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/screens/settings/company_management_screen.dart';
import 'package:invoiso/services/backend_services.dart';

class _FakeRegistry implements CompanyRegistryRepository {
  final companies = [
    CompanyProfile(id: 'a', name: 'Alpha', dbFileName: '', createdAt: DateTime(2026)),
    CompanyProfile(id: 'b', name: 'Beta', dbFileName: '', createdAt: DateTime(2026)),
  ];
  String active = 'a';

  @override
  Future<List<CompanyProfile>> listCompanies() async => companies;
  @override
  Future<String?> getActiveCompanyId() async => active;
  @override
  Future<void> switchToCompany(String id) async => active = id;
  @override
  Future<CompanyProfile> createCompany(String name) async =>
      throw Exception('create must not be reached in this test');
  @override
  Future<void> renameCompany(String id, String name) async {}
  @override
  Future<void> deleteCompany(String id) async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;
  late _FakeRegistry registry;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_prelogin_gate_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('window_manager'), (call) async => null);
  });

  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });

  var dbCounter = 0;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await DatabaseHelper().switchToFile('prelogin_gate_${dbCounter++}.db');
    registry = _FakeRegistry();
    BackendServices.configure(
      settings: SqliteSettingsRepository(),
      companyInfo: SqliteCompanyInfoRepository(),
      invoices: SqliteInvoiceRepository(),
      payments: SqlitePaymentRepository(),
      installation: SqliteInstallationRepository(),
      attachments: SqliteInvoiceAttachmentRepository(),
      returns: SqliteReturnRepository(),
      companyRegistry: registry,
    );
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 50)));
      await tester.pump();
    }
  }

  Future<void> pumpScreen(WidgetTester tester, {User? currentUser}) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final base = ProviderContainer().read(appEditionConfigProvider);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        ...sqliteRepositoryOverrides,
        appEditionConfigProvider.overrideWithValue(AppEditionConfig(
          name: base.name,
          version: base.version,
          developer: base.developer,
          supportEmail: base.supportEmail,
          website: base.website,
          license: base.license,
          description: base.description,
          additionalNote: base.additionalNote,
          thankYouNote: base.thankYouNote,
          enableUpdateCheck: false,
          isCloud: false,
        )),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: CompanyManagementScreen(currentUser: currentUser),
      ),
    ));
    await settle(tester);
  }

  User admin() =>
      User(id: 'u1', username: 'admin', password: '', userType: 'admin');
  User nonAdmin() =>
      User(id: 'u2', username: 'staff', password: '', userType: 'user');

  testWidgets('pre-login: no create-company control is shown', (tester) async {
    await pumpScreen(tester);
    expect(find.text('Alpha'), findsOneWidget);
    expect(find.text('Beta'), findsOneWidget);
    expect(find.text('+ New Company'), findsNothing);
  });

  testWidgets('pre-login: switching companies still works', (tester) async {
    await pumpScreen(tester);
    await tester.tap(find.text('Beta'));
    await settle(tester);
    expect(registry.active, 'b');
    expect(find.text('Beta'), findsOneWidget);
  });

  testWidgets('logged-in admin can create', (tester) async {
    await pumpScreen(tester, currentUser: admin());
    expect(find.text('+ New Company'), findsOneWidget);
  });

  testWidgets('logged-in non-admin cannot create', (tester) async {
    await pumpScreen(tester, currentUser: nonAdmin());
    expect(find.text('+ New Company'), findsNothing);
  });
}

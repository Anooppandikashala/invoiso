// L3 analytics opt-out: the heartbeat is off by default (privacy-first),
// sends nothing while off, and resumes once the toggle is on. The toggle
// in Settings → Accessibility persists the same setting key.
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/common/app_config.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/repositories/installation_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_registry_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_attachment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_return_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/screens/settings/accessibility_screen.dart';
import 'package:invoiso/services/analytics/cloudflare_analytics_service.dart';
import 'package:invoiso/services/backend_services.dart';

class _FakeInstallationRepository implements InstallationRepository {
  @override
  Future<String> getOrCreateInstallationId() async =>
      'test-installation-id';
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;
  final repo = SqliteSettingsRepository();

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_analytics_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
    await DatabaseHelper().switchToFile('analytics_test.db');
    BackendServices.configure(
      settings: SqliteSettingsRepository(),
      companyInfo: SqliteCompanyInfoRepository(),
      invoices: SqliteInvoiceRepository(),
      payments: SqlitePaymentRepository(),
      installation: _FakeInstallationRepository(),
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
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 30)));
      await tester.pump();
    }
  }

  group('CloudflareAnalyticsService opt-out', () {
    test('heartbeat is off by default', () {
      // First test in the file: nothing has enabled it yet.
      expect(CloudflareAnalyticsService.analyticsEnabled, isFalse);
    });

    test('toggle off makes no HTTP call', () async {
      CloudflareAnalyticsService.setAnalyticsEnabled(false);
      var calls = 0;
      final client = MockClient((request) async {
        calls++;
        return http.Response('{}', 200);
      });
      await CloudflareAnalyticsService.sendHeartbeat(client: client);
      expect(calls, 0);
    });

    test('toggle on restores the heartbeat with only anonymous fields',
        () async {
      CloudflareAnalyticsService.setAnalyticsEnabled(true);
      final requests = <http.Request>[];
      final client = MockClient((request) async {
        requests.add(request);
        return http.Response('{}', 200);
      });
      await CloudflareAnalyticsService.sendHeartbeat(client: client);
      expect(requests, hasLength(1));
      expect(requests.single.method, 'POST');
      final body = jsonDecode(requests.single.body) as Map<String, dynamic>;
      expect(body.keys.toSet(),
          {'installationId', 'platform', 'appVersion'});
      expect(body['installationId'], 'test-installation-id');
      expect(body['platform'], isNotEmpty);
      expect(body['appVersion'], AppConfig.version);
      // Back to off so later tests start from the default state.
      CloudflareAnalyticsService.setAnalyticsEnabled(false);
    });

    test('disabling again stops the heartbeat', () async {
      CloudflareAnalyticsService.setAnalyticsEnabled(false);
      var calls = 0;
      final client = MockClient((request) async {
        calls++;
        return http.Response('{}', 200);
      });
      await CloudflareAnalyticsService.sendHeartbeat(client: client);
      expect(calls, 0);
    });
  });

  group('Accessibility toggle', () {
    testWidgets('toggle persists the setting and flips the live flag',
        (tester) async {
      await tester.runAsync(
          () => repo.setSetting(SettingKey.analyticsEnabled, 'false'));
      CloudflareAnalyticsService.setAnalyticsEnabled(false);
      tester.view.physicalSize = const Size(1400, 1600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(ProviderScope(
        overrides: sqliteRepositoryOverrides,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const AccessibilityScreen(),
        ),
      ));
      await settle(tester);

      final tile = find.widgetWithText(
          SwitchListTile, 'Anonymous usage heartbeat');
      expect(tile, findsOneWidget);
      expect(tester.widget<SwitchListTile>(tile).value, isFalse);

      await tester.tap(tile);
      await settle(tester);
      expect(tester.widget<SwitchListTile>(tile).value, isTrue);
      expect(
          await tester
              .runAsync(() => repo.getSetting(SettingKey.analyticsEnabled)),
          'true');
      expect(CloudflareAnalyticsService.analyticsEnabled, isTrue);

      await tester.tap(tile);
      await settle(tester);
      expect(tester.widget<SwitchListTile>(tile).value, isFalse);
      expect(
          await tester
              .runAsync(() => repo.getSetting(SettingKey.analyticsEnabled)),
          'false');
      expect(CloudflareAnalyticsService.analyticsEnabled, isFalse);
    });
  });
}

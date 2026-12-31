// Support options (#163): each option opens its link, and a browser that
// doesn't open leaves the user with a link they can copy.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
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
import 'package:invoiso/screens/dashboard_screen.dart';
import 'package:invoiso/screens/settings/app_info_screen.dart';
import 'package:invoiso/services/backend_services.dart';
import 'package:invoiso/widgets/support_options.dart';
// ignore: depend_on_referenced_packages
import 'package:url_launcher_platform_interface/link.dart';
// ignore: depend_on_referenced_packages
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';

const links = {
  'Buy me a coffee': 'https://buymeacoffee.com/anoopp',
  'Sponsor on GitHub': 'https://github.com/sponsors/anooppandikashala',
  'Contribute via UPI': 'https://pay.invoiso.co.in/support',
};

class FakeLauncher extends UrlLauncherPlatform {
  final opened = <String>[];
  Future<bool> Function() result = () async => true;

  @override
  LinkDelegate? get linkDelegate => null;

  @override
  Future<bool> launchUrl(String url, LaunchOptions options) {
    expect(options.mode, PreferredLaunchMode.externalApplication);
    opened.add(url);
    return result();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeLauncher launcher;
  late Directory tmp;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_support_options_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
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
    // A real font: the test font is too wide to check for overflow.
    final font = File('assets/fonts/Inter-Regular.ttf');
    await (FontLoader('Real')
          ..addFont(font.readAsBytes().then(ByteData.sublistView)))
        .load();
  });
  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });
  setUp(() => UrlLauncherPlatform.instance = launcher = FakeLauncher());

  Future<void> pump(WidgetTester tester, Widget home,
      {Size size = const Size(1366, 900),
      Brightness brightness = Brightness.light,
      Locale locale = const Locale('en')}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        theme: ThemeData(fontFamily: 'Real', brightness: brightness),
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: home,
      ),
    ));
  }

  Widget opener() => Scaffold(
      body: Builder(
          builder: (context) => TextButton(
              onPressed: () => showSupportDialog(context),
              child: const Text('open'))));

  Widget appInfo() => AppInfoScreen(
      updateInfo: null,
      isCheckingUpdate: false,
      updateCheckFailed: false,
      onCheckForUpdates: () {});

  testWidgets('box: each option opens its own link', (tester) async {
    await pump(tester, opener());
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    for (final label in links.keys) {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }
    expect(launcher.opened, links.values);
  });

  testWidgets('Software Info: each option opens its own link', (tester) async {
    await pump(tester, appInfo());
    for (final label in links.keys) {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }
    expect(launcher.opened, links.values);
  });

  for (final (name, result) in [
    ('returns false', () async => false),
    ('throws', () async => throw PlatformException(code: 'ACTIVITY_NOT_FOUND')),
  ]) {
    testWidgets('browser $name: the link can be copied', (tester) async {
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String;
        }
        return null;
      });
      addTearDown(() => tester.binding.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, null));
      launcher.result = result;
      await pump(tester, opener());
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Contribute via UPI'));
      await tester.pumpAndSettle();
      expect(find.text(links['Contribute via UPI']!), findsOneWidget);
      await tester.tap(find.text('Copy'));
      await tester.pumpAndSettle();
      expect(copied, links['Contribute via UPI']);
      expect(find.text('Copied: $copied'), findsOneWidget);
    });
  }

  for (final locale in AppLocalizations.supportedLocales) {
    testWidgets('fits a small window (${locale.languageCode}, dark)',
        (tester) async {
      await pump(tester, opener(),
          size: const Size(360, 420),
          brightness: Brightness.dark,
          locale: locale);
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.textContaining('UPI').last);
      expect(tester.takeException(), isNull);
    });
  }

  final admin =
      User(id: 'u1', username: 'admin', password: '', userType: 'admin');

  // Lets real database reads finish between frames.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 15; i++) {
      await tester
          .runAsync(() => Future.delayed(const Duration(milliseconds: 40)));
      await tester.pump(const Duration(milliseconds: 40));
    }
  }

  testWidgets('cup icon opens the box, sidebar open and collapsed',
      (tester) async {
    await pump(tester, DashboardScreen(admin));
    await settle(tester);
    for (final collapse in [true, false]) {
      await tester.tap(find.byIcon(Icons.coffee_outlined));
      await settle(tester);
      expect(find.text('Contribute via UPI'), findsOneWidget);
      expect(launcher.opened, isEmpty); // no longer goes straight to a link
      await tester.tap(find.text('Close'));
      await settle(tester);
      if (!collapse) continue;
      await tester.tap(find.byTooltip('Collapse sidebar'));
      await settle(tester);
      expect(find.byTooltip('Collapse sidebar'), findsNothing);
    }
    await tester.pumpWidget(const SizedBox()); // stops the dashboard's timers
  });

  testWidgets('dashboard banner at 50 invoices opens the box', (tester) async {
    await tester.runAsync(() async {
      for (var i = 0; i < 50; i++) {
        await InvoiceService.insertInvoice(Invoice(
            id: 'inv$i',
            invoiceNumber: '$i',
            customer: Customer(
                id: 'c', name: 'C', email: '', phone: '', address: '', gstin: ''),
            items: [
              InvoiceItem(
                  product: Product(
                      id: 'p',
                      name: 'P',
                      description: '',
                      price: 10,
                      stock: 0,
                      hsncode: '',
                      tax_rate: 0),
                  quantity: 1)
            ],
            date: DateTime.now(),
            type: 'Invoice'));
      }
    });
    await pump(
        tester,
        Scaffold(
            body: DashboardHome(
                onEditInvoice: (_) {},
                onCloneInvoice: (_, __) {},
                user: admin)));
    await settle(tester);
    await tester.tap(find.text('Contribute'));
    await settle(tester);
    expect(find.text('Contribute via UPI'), findsOneWidget);
    expect(launcher.opened, isEmpty);
  });
}

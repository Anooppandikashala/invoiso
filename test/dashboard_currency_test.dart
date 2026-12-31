// Dashboard totals are kept per currency, never added together (Issues.md #46).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/payment_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/screens/dashboard_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;
  var dbNo = 0;

  setUpAll(() {
    SharedPreferences.setMockInitialValues({});
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_dashboard_currency_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
  });
  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });

  Future<void> add(String id, String customerId, String name, String code, String symbol,
      double total, double paid) async {
    final inv = Invoice(
        id: id,
        invoiceNumber: id,
        customer: Customer(
            id: customerId, name: name, email: '', phone: '', address: '', gstin: ''),
        items: [
          InvoiceItem(
              product: Product(id: 'p', name: 'P', description: '', price: total,
                  stock: 0, hsncode: '', tax_rate: 0),
              quantity: 1)
        ],
        date: DateTime.now(),
        dueDate: DateTime.now().add(const Duration(days: 2)),
        type: 'Invoice',
        currencyCode: code,
        currencySymbol: symbol);
    await InvoiceService.insertInvoice(inv);
    if (paid > 0) {
      await PaymentService.addPayment(
          invoice: inv, amountPaid: paid, datePaid: DateTime.now());
    }
  }

  // Rupees, two "$" currencies; two different customers called "Same Name".
  Future<void> seed({bool several = true}) async {
    await DatabaseHelper().switchToFile('currency_${dbNo++}.db');
    await add('00000001', 'c1', 'Same Name', 'INR', '₹', 50000, 20000);
    await add('00000002', 'c2', 'Same Name', 'INR', '₹', 700, 700);
    if (!several) return;
    await add('00000003', 'c1', 'Same Name', 'USD', r'$', 1200, 900);
    await add('00000004', 'c3', 'Export Buyer', 'AUD', r'$', 80, 0);
  }

  test('totals, months and top customers are per currency', () async {
    await seed();
    final f = await InvoiceService.getDashboardFinancials();
    expect(f.count, 4);
    expect({for (final t in f.totals) t.code: (t.symbol, t.revenue, t.outstanding)}, {
      'INR': ('₹', 20700.0, 30000.0),
      'USD': (r'$', 900.0, 300.0),
      'AUD': (r'$', 0.0, 80.0),
    });
    expect({for (final m in await InvoiceService.getMonthlyRevenue())
        m['currency_code']: m['revenue']}, {'INR': 20700.0, 'USD': 900.0});
    final top = await InvoiceService.getTopCustomers(limit: 1);
    expect({for (final c in top) c['currency_code']: c['total_paid']},
        {'INR': 20000.0, 'USD': 900.0, 'AUD': 0.0});
    // Same name, different customer: not merged.
    expect((await InvoiceService.getTopCustomers())
        .where((c) => c['currency_code'] == 'INR').map((c) => c['total_paid']), [20000, 700]);
  });

  Future<void> open(WidgetTester tester, String layout) async {
    // A real font: the test font is too wide to check for overflow.
    final font = File('assets/fonts/Inter-Regular.ttf');
    await tester.runAsync(() async {
      await (FontLoader('Real')..addFont(font.readAsBytes().then(ByteData.sublistView))).load();
      await SqliteSettingsRepository().setSetting(SettingKey.dashboardLayout, layout);
      for (final k in [SettingKey.layoutBannerDismissed, SettingKey.themeBannerDismissed,
          SettingKey.shortcutsBannerDismissed, SettingKey.purchaseBillsBannerDismissed]) {
        await SqliteSettingsRepository().setSetting(k, '1');
      }
    });
    tester.view.physicalSize = const Size(1366, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        theme: ThemeData(fontFamily: 'Real'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
            body: DashboardHome(
                onEditInvoice: (_) {},
                onCloneInvoice: (_, __) {},
                user: User(id: 'u1', username: 'admin', password: '', userType: 'admin'))),
      ),
    ));
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 40)));
      await tester.pump(const Duration(milliseconds: 40));
    }
  }

  for (final layout in ['default', 'classic', 'simple', 'bento']) {
    testWidgets('$layout: one line per currency; codes when symbols are the same',
        (tester) async {
      await tester.runAsync(seed);
      await open(tester, layout);
      final inr = layout == 'default' ? '₹ 20700.00' : '₹ 20.7K';
      expect(find.text(inr), findsWidgets);
      expect(find.text('USD 900.00'), findsOneWidget);
      expect(find.text('AUD 80.00'), findsOneWidget);
      if (layout == 'default') return;

      // Charts and Top Customers: one currency at a time.
      final picker = find.byType(DropdownButton<String>).first;
      await tester.ensureVisible(picker);
      await tester.tap(picker);
      await tester.pumpAndSettle();
      await tester.tap(find.text('USD').last);
      await tester.pumpAndSettle();
      expect(find.text('USD 900.00'), findsWidgets);
      expect(tester.widget<DropdownButton<String>>(picker).value, 'USD');
    });

    testWidgets('$layout: a single currency looks as before', (tester) async {
      await tester.runAsync(() => seed(several: false));
      await open(tester, layout);
      expect(find.byType(DropdownButton<String>), findsNothing);
      final amount = find.text(layout == 'default' ? '₹ 20700.00' : '₹ 20.7K').first;
      expect(tester.widget<Text>(amount).style!.fontSize, 16);
    });
  }
}

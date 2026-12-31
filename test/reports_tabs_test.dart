// Reports sub-tabs (TaxTabRedesignPlan.md): Tax — HSN summary loaded on first
// view, paging, B2B/B2C filter, HSN search; Receivables — aging loaded on first
// view of an aging sub-tab.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/company_info_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/payment_service.dart';
import 'package:invoiso/providers/purchase_bills_settings_provider.dart';
import 'package:invoiso/models/purchase_bill_item.dart';
import 'package:invoiso/models/purchase_bill.dart';
import 'package:invoiso/database/purchase_bill_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/company_info.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_registry_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_attachment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_return_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/screens/reports_screen.dart';
import 'package:invoiso/services/backend_services.dart';
import 'package:invoiso/widgets/copyable_text.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_reports_tax_tab_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
    await DatabaseHelper().switchToFile('reports_tax_tab_test.db');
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
    for (var i = 0; i < 40; i++) {
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 40)));
      await tester.pump();
    }
  }

  Product p(String hsn) => Product(
      id: 'p$hsn', name: 'Item $hsn', description: '', price: 100, stock: 0,
      hsncode: hsn, tax_rate: 18, unlimitedStock: true);

  testWidgets('Tax sub-tabs: HSN loads on demand, pages, filters, searches',
      (tester) async {
    await tester.runAsync(() async {
      // 30 HSN codes on a B2B invoice + one on a B2C invoice, dated today.
      await InvoiceService.insertInvoice(Invoice(
        id: 'i1', invoiceNumber: '00000001',
        customer: Customer(id: 'c1', name: 'Reg', email: '', phone: '',
            address: '', gstin: '33PQRST6789L1ZQ'),
        items: [for (var h = 1001; h <= 1030; h++) InvoiceItem(product: p('$h'), quantity: 1)],
        date: DateTime.now(), type: 'Invoice', taxMode: TaxMode.perItem));
      await InvoiceService.insertInvoice(Invoice(
        id: 'i2', invoiceNumber: '00000002',
        customer: Customer(id: 'c2', name: 'Walk-in', email: '', phone: '',
            address: '', gstin: ''),
        items: [InvoiceItem(product: p('9999'), quantity: 1)],
        date: DateTime.now(), type: 'Invoice', taxMode: TaxMode.perItem));
    });

    // The test font draws every glyph as a wide box, so long nav labels
    // overflow here only — ignore layout overflow, check behaviour.
    final onError = FlutterError.onError;
    FlutterError.onError = (d) {
      if (!d.exceptionAsString().contains('overflowed')) onError?.call(d);
    };
    addTearDown(() => FlutterError.onError = onError);
    tester.view.physicalSize = const Size(1600, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: ReportsScreen()),
      ),
    ));
    await settle(tester);
    await tester.tap(find.text('Tax').first);
    await settle(tester);

    // By rate first; the HSN table isn't built (or loaded) yet.
    expect(find.text('HSN summary'), findsOneWidget); // the sub-tab
    expect(find.text('1001'), findsNothing);

    await tester.tap(find.text('HSN summary'));
    await settle(tester);
    expect(find.text('1001'), findsOneWidget);
    expect(find.text('1025'), findsOneWidget);
    expect(find.text('1026'), findsNothing); // page 1 of 25 rows

    await tester.tap(find.widgetWithText(ChoiceChip, 'B2C'));
    await settle(tester);
    expect(find.text('9999'), findsOneWidget);
    expect(find.text('1001'), findsNothing);

    await tester.tap(find.widgetWithText(ChoiceChip, 'All'));
    await tester.enterText(find.byType(TextField), '1030');
    await settle(tester);
    expect(find.text('1030'), findsNWidgets(2)); // search box + the row
    expect(find.text('1029'), findsNothing);
    expect(find.text('1001'), findsNothing);
  });

  testWidgets('Receivables sub-tabs: aging lists load on first view',
      (tester) async {
    await tester.runAsync(() => InvoiceService.insertInvoice(Invoice(
        id: 'r1', invoiceNumber: '00000101',
        customer: Customer(id: 'c9', name: 'Overdue Co', email: '', phone: '',
            address: '', gstin: ''),
        items: [InvoiceItem(product: p('5555'), quantity: 1)],
        date: DateTime.now(), type: 'Invoice', taxMode: TaxMode.perItem)));
    final onError = FlutterError.onError;
    FlutterError.onError = (d) {
      if (!d.exceptionAsString().contains('overflowed')) onError?.call(d);
    };
    addTearDown(() => FlutterError.onError = onError);
    tester.view.physicalSize = const Size(1600, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: ReportsScreen()),
      ),
    ));
    await settle(tester);
    await tester.tap(find.text('Receivables').first);
    await settle(tester);

    expect(find.text('Payment Status Breakdown'), findsOneWidget);
    expect(find.text('Purchases'), findsNothing); // purchase bills off by default
    expect(find.text('Overdue Co'), findsNothing); // aged list not built yet

    await tester.tap(find.text('Aged invoices'));
    await settle(tester);
    expect(find.text('Payment Status Breakdown'), findsNothing);
    expect(find.text('Overdue Co'), findsOneWidget);

    await tester.tap(find.text('Aging summary'));
    await settle(tester);
    expect(find.text('A/R Aging Summary'), findsOneWidget);
  });

  testWidgets('Written Off tab: write-off listed with reason and totals',
      (tester) async {
    final now = DateTime.now();
    await tester.runAsync(() async {
      await InvoiceService.insertInvoice(Invoice(
          id: 'wo1', invoiceNumber: '00000301',
          customer: Customer(id: 'c30', name: 'Gone Traders', email: '',
              phone: '', address: '', gstin: ''),
          items: [InvoiceItem(product: p('8888'), quantity: 1)],
          date: now, type: 'Invoice', taxMode: TaxMode.perItem));
      var inv = (await InvoiceService.getInvoiceById('wo1'))!;
      await PaymentService.addPayment(
          invoice: inv, amountPaid: 18, datePaid: now, paymentMethod: 'Cash');
      inv = (await InvoiceService.getInvoiceById('wo1'))!;
      await PaymentService.writeOff(
          invoice: inv, date: now, reason: 'Shop closed');
    });
    addTearDown(() => tester.runAsync(() async {
          final db = await DatabaseHelper().database;
          for (final t in ['invoice_payments', 'invoice_items']) {
            await db.delete(t, where: 'invoice_id = ?', whereArgs: ['wo1']);
          }
          await db.delete('invoices', where: 'id = ?', whereArgs: ['wo1']);
        }));
    final onError = FlutterError.onError;
    FlutterError.onError = (d) {
      if (!d.exceptionAsString().contains('overflowed')) onError?.call(d);
    };
    addTearDown(() => FlutterError.onError = onError);
    tester.view.physicalSize = const Size(1600, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: ReportsScreen()),
      ),
    ));
    await settle(tester);
    await tester.tap(find.text('Written Off').first);
    await settle(tester);

    // ₹118 bill (100 + 18% tax), ₹18 paid, ₹100 written off.
    expect(find.text('#00000301'), findsOneWidget);
    expect(find.text('Gone Traders'), findsOneWidget);
    expect(find.text('Shop closed'), findsOneWidget);
    expect(find.textContaining('100.00'), findsNWidgets(3)); // KPI, row, total
  });

  testWidgets('Collections tab: today shows a payment on an older bill',
      (tester) async {
    final now = DateTime.now();
    final yesterday = DateTime(now.year, now.month, now.day - 1);
    await tester.runAsync(() async {
      await InvoiceService.insertInvoice(Invoice(
          id: 'col1', invoiceNumber: '00000201',
          customer: Customer(id: 'c20', name: 'Collect Co', email: '',
              phone: '', address: '', gstin: ''),
          items: [InvoiceItem(product: p('7777'), quantity: 15)], // 1500 + tax
          date: yesterday, type: 'Invoice', taxMode: TaxMode.perItem));
      var inv = (await InvoiceService.getInvoiceById('col1'))!;
      await PaymentService.addPayment(
          invoice: inv, amountPaid: 1000, datePaid: yesterday,
          paymentMethod: 'Cash');
      inv = (await InvoiceService.getInvoiceById('col1'))!;
      await PaymentService.addPayment(
          invoice: inv, amountPaid: 500, datePaid: now, paymentMethod: 'UPI');
    });
    // Shared DB file: leave nothing behind for the GSTR / period tests.
    addTearDown(() => tester.runAsync(() async {
          final db = await DatabaseHelper().database;
          for (final t in ['invoice_payments', 'invoice_items']) {
            await db.delete(t, where: 'invoice_id = ?', whereArgs: ['col1']);
          }
          await db.delete('invoices', where: 'id = ?', whereArgs: ['col1']);
        }));
    final onError = FlutterError.onError;
    FlutterError.onError = (d) {
      if (!d.exceptionAsString().contains('overflowed')) onError?.call(d);
    };
    addTearDown(() => FlutterError.onError = onError);
    tester.view.physicalSize = const Size(1600, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: ReportsScreen()),
      ),
    ));
    await settle(tester);
    await tester.tap(find.text('Collections').first);
    await settle(tester);

    // Today (default): only the ₹500 received today, from yesterday's bill.
    expect(find.text('Money received by day'), findsOneWidget);
    expect(find.textContaining('UPI: '), findsOneWidget);
    expect(find.textContaining('Cash: '), findsNothing);
    expect(find.textContaining(RegExp(r'^UPI \S')), findsOneWidget); // day line
    expect(find.text('#00000201 · Collect Co'), findsNothing); // collapsed

    await tester.tap(find.byIcon(Icons.expand_more));
    await settle(tester);
    expect(find.text('#00000201 · Collect Co'), findsOneWidget);
    expect(find.textContaining('Bill '), findsOneWidget);

    // Last 30 days: yesterday's ₹1,000 cash shows too.
    await tester.tap(find.text('Last 30 days').last);
    await settle(tester);
    expect(find.textContaining('Cash: '), findsOneWidget);
    expect(find.byIcon(Icons.expand_more), findsNWidgets(2));

    // Custom Range: back to Today, then pick a range → both days again.
    await tester.tap(find.text('Today').last);
    await settle(tester);
    expect(find.textContaining('Cash: '), findsNothing);
    await tester.tap(find.text('Custom Range').last);
    await settle(tester);
    await tester.tap(find.text('Apply')); // default: last 30 days
    await settle(tester);
    expect(find.textContaining('Cash: '), findsOneWidget);
    expect(find.byIcon(Icons.expand_more), findsNWidgets(2));

    // Clear → back to the default (Today).
    await tester.tap(find.byTooltip('Clear'));
    await settle(tester);
    expect(find.textContaining('Cash: '), findsNothing);
    expect(find.byTooltip('Clear'), findsNothing);
  });

  testWidgets('GSTR-1 sub-tab: last month preview and export gate', (tester) async {
    await tester.runAsync(() async {
      final db = await DatabaseHelper().database;
      await db.delete('company_info');
      await CompanyInfoService.insertCompanyInfo(CompanyInfo(
          name: 'Co', address: '', phone: '', email: '', website: '',
          gstin: '33ABCDE1234F1Z5'));
      final now = DateTime.now();
      await InvoiceService.insertInvoice(Invoice(
        id: 'g1', invoiceNumber: '00000201',
        customer: Customer(id: 'cg', name: 'Reg Co', email: '', phone: '',
            address: '', gstin: '29ABCDE1234F1Z5'),
        items: [InvoiceItem(product: p('8471'), quantity: 1)],
        date: DateTime(now.year, now.month - 1, 10),
        type: 'Invoice', taxMode: TaxMode.perItem,
        isInterState: true, placeOfSupply: '29'));
    });
    final onError = FlutterError.onError;
    FlutterError.onError = (d) {
      if (!d.exceptionAsString().contains('overflowed')) onError?.call(d);
    };
    addTearDown(() => FlutterError.onError = onError);
    tester.view.physicalSize = const Size(1600, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: ReportsScreen()),
      ),
    ));
    await settle(tester);
    await tester.tap(find.text('Tax').first);
    await settle(tester);
    expect(find.text('PERIOD'), findsOneWidget); // side panel, By rate
    await tester.tap(find.text('GSTR-1'));
    await settle(tester);

    // Panel period / currency don't apply to GSTR-1 → hidden, note instead.
    expect(find.text('PERIOD'), findsNothing);
    expect(find.textContaining('use their own return period'), findsOneWidget);
    expect(find.text('B2B (4A)'), findsOneWidget);
    final b2bRow = find.ancestor(of: find.text('B2B (4A)'), matching: find.byType(Row)).first;
    expect(find.descendant(of: b2bRow, matching: find.text('1')), findsOneWidget);
    final export = tester.widget<FilledButton>(
        find.ancestor(of: find.text('Export Excel'), matching: find.byWidgetPredicate((w) => w is FilledButton)));
    expect(export.onPressed, isNotNull); // valid company GSTIN
  });

  testWidgets('Purchases tab (purchase bills on): register with ITC flag',
      (tester) async {
    await tester.runAsync(() async {
      final db = await DatabaseHelper().database;
      await db.delete('company_info');
      await CompanyInfoService.insertCompanyInfo(CompanyInfo(
          name: 'Co', address: '', phone: '', email: '', website: '',
          gstin: '33ABCDE1234F1Z5'));
      await PurchaseBillService.insertPurchaseBill(PurchaseBill(
        id: 'pb1', billNumber: 'SUP-77', supplierName: 'Kumar Traders',
        billDate: DateTime.now(), supplierGstin: '29ABCDE1234F1Z5',
        items: [PurchaseBillItem(
            productName: 'Cable', quantity: 2, costPerUnit: 100, taxRate: 18)],
      ));
    });
    final onError = FlutterError.onError;
    FlutterError.onError = (d) {
      if (!d.exceptionAsString().contains('overflowed')) onError?.call(d);
    };
    addTearDown(() => FlutterError.onError = onError);
    tester.view.physicalSize = const Size(1600, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        ...sqliteRepositoryOverrides,
        enablePurchaseBillsAndSuppliersProvider.overrideWith((ref) => true),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: ReportsScreen()),
      ),
    ));
    await settle(tester);
    await tester.tap(find.text('Purchases'));
    await settle(tester);

    expect(find.text('Purchase register'), findsNWidgets(2)); // sub-tab + card
    expect(find.text('SUP-77'), findsOneWidget);
    expect(find.text('Kumar Traders'), findsOneWidget);
    final row = find.ancestor(of: find.text('SUP-77'), matching: find.byType(Row)).first;
    expect(find.descendant(of: row, matching: find.text('Y')), findsOneWidget); // ITC
    expect(find.text('PERIOD'), findsOneWidget); // uses the side-panel period
    expect(find.text('CURRENCY'), findsNothing); // purchases have no currency
  });

  testWidgets('GSTR-3B sub-tab: sales from GSTR-1 + purchase ITC, set-off',
      (tester) async {
    await tester.runAsync(() async {
      final db = await DatabaseHelper().database;
      await db.delete('company_info');
      await CompanyInfoService.insertCompanyInfo(CompanyInfo(
          name: 'Co', address: '', phone: '', email: '', website: '',
          gstin: '33ABCDE1234F1Z5'));
      final now = DateTime.now();
      final lastMonth = DateTime(now.year, now.month - 1, 10);
      await InvoiceService.insertInvoice(Invoice(
        id: 'g3', invoiceNumber: '00000301',
        customer: Customer(id: 'cg3', name: 'Reg Co', email: '', phone: '',
            address: '', gstin: '29ABCDE1234F1Z5'),
        items: [InvoiceItem(product: p('8471'), quantity: 1)],
        date: lastMonth,
        type: 'Invoice', taxMode: TaxMode.perItem,
        isInterState: true, placeOfSupply: '29'));
      await PurchaseBillService.insertPurchaseBill(PurchaseBill(
        id: 'pb3', billNumber: 'SUP-3', supplierName: 'S', billDate: lastMonth,
        supplierGstin: '29PQRST6789L1ZQ',
        items: [PurchaseBillItem(
            productName: 'X', quantity: 1, costPerUnit: 1, taxRate: 18)],
      ));
    });
    final onError = FlutterError.onError;
    FlutterError.onError = (d) {
      if (!d.exceptionAsString().contains('overflowed')) onError?.call(d);
    };
    addTearDown(() => FlutterError.onError = onError);
    tester.view.physicalSize = const Size(1600, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        ...sqliteRepositoryOverrides,
        enablePurchaseBillsAndSuppliersProvider.overrideWith((ref) => true),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: ReportsScreen()),
      ),
    ));
    await settle(tester);
    await tester.tap(find.text('Tax').first);
    await settle(tester);
    await tester.tap(find.text('GSTR-3B'));
    await settle(tester);

    expect(find.text('PERIOD'), findsNothing); // own return period
    expect(find.text('GSTR-3B summary'), findsOneWidget);
    expect(find.text('6.1 Payment of tax'), findsOneWidget);
    // Purchase ITC (IGST 0.18) is used against the sale's IGST.
    final igst = find.ancestor(of: find.text('IGST').last, matching: find.byType(Row)).first;
    expect(find.descendant(of: igst, matching: find.textContaining('0.18')),
        findsOneWidget); // paid via ITC
  });

  testWidgets('Purchases → Payables: aging by supplier, period hidden',
      (tester) async {
    await tester.runAsync(() async {
      await PurchaseBillService.insertPurchaseBill(PurchaseBill(
        id: 'pay1', billNumber: 'DUE-9', supplierName: 'Late Supplies',
        billDate: DateTime.now().subtract(const Duration(days: 60)),
        dueDate: DateTime.now().subtract(const Duration(days: 45)),
        items: [PurchaseBillItem(
            productName: 'Box', quantity: 1, costPerUnit: 500, taxRate: 0)],
      ));
    });
    final onError = FlutterError.onError;
    FlutterError.onError = (d) {
      if (!d.exceptionAsString().contains('overflowed')) onError?.call(d);
    };
    addTearDown(() => FlutterError.onError = onError);
    tester.view.physicalSize = const Size(1600, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        ...sqliteRepositoryOverrides,
        enablePurchaseBillsAndSuppliersProvider.overrideWith((ref) => true),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: ReportsScreen()),
      ),
    ));
    await settle(tester);
    await tester.tap(find.text('Purchases'));
    await settle(tester);
    expect(find.text('PERIOD'), findsOneWidget); // register uses the period
    await tester.tap(find.text('Payables'));
    await settle(tester);

    expect(find.text('PERIOD'), findsNothing); // aging is as of today
    expect(find.text('Payables aging by supplier (as of today)'), findsOneWidget);
    expect(find.text('DUE-9'), findsOneWidget);
    final row = find.ancestor(of: find.widgetWithText(CopyableText, 'DUE-9'),
        matching: find.byType(Row)).first;
    expect(find.descendant(of: row, matching: find.text('31–60 days')), findsOneWidget);
  });

  testWidgets('Purchases → Supplier statement: pick supplier, running balance',
      (tester) async {
    await tester.runAsync(() async {
      await PurchaseBillService.insertPurchaseBill(PurchaseBill(
        id: 'ss1', billNumber: 'ST-1', supplierName: 'Statement Traders',
        billDate: DateTime.now(),
        items: [PurchaseBillItem(
            productName: 'Box', quantity: 1, costPerUnit: 700, taxRate: 0)],
      ));
    });
    final onError = FlutterError.onError;
    FlutterError.onError = (d) {
      if (!d.exceptionAsString().contains('overflowed')) onError?.call(d);
    };
    addTearDown(() => FlutterError.onError = onError);
    tester.view.physicalSize = const Size(1600, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        ...sqliteRepositoryOverrides,
        enablePurchaseBillsAndSuppliersProvider.overrideWith((ref) => true),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: ReportsScreen()),
      ),
    ));
    await settle(tester);
    await tester.tap(find.text('Purchases'));
    await settle(tester);
    await tester.tap(find.text('Supplier statement'));
    await settle(tester);
    expect(find.text('PERIOD'), findsOneWidget); // statement uses the period
    await tester.tap(find.byType(DropdownMenu<String>));
    await settle(tester);
    await tester.tap(find.text('Statement Traders (1)').last);
    await settle(tester);
    // Customer and supplier statements share the table: numbers are copyable.
    expect(find.text('DOCUMENT NUMBER'), findsOneWidget);
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') copied = call.arguments['text'];
      return null;
    });
    addTearDown(() => tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null));
    tester
        .widget<InkWell>(find
            .descendant(
                of: find.widgetWithText(CopyableText, 'ST-1'),
                matching: find.byType(InkWell))
            .first)
        .onTap!();
    await tester.pump();
    expect(copied, 'ST-1');

    expect(find.text('Billed'), findsOneWidget);
    expect(find.text('ST-1'), findsOneWidget);
    final row = find.ancestor(of: find.widgetWithText(CopyableText, 'ST-1'),
        matching: find.byType(Row)).first;
    expect(find.descendant(of: row, matching: find.textContaining('700')),
        findsNWidgets(2)); // credit + balance
  });

  testWidgets('GSTR-3B with purchase bills off: note, no ITC', (tester) async {
    final onError = FlutterError.onError;
    FlutterError.onError = (d) {
      if (!d.exceptionAsString().contains('overflowed')) onError?.call(d);
    };
    addTearDown(() => FlutterError.onError = onError);
    tester.view.physicalSize = const Size(1600, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: ReportsScreen()),
      ),
    ));
    await settle(tester);
    await tester.tap(find.text('Tax').first);
    await settle(tester);
    await tester.tap(find.text('GSTR-3B'));
    await settle(tester);
    expect(find.textContaining('Purchase Bills are turned off'), findsOneWidget);
    // Last month's purchase bill from the earlier GSTR-3B test is ignored.
    final itc = find.ancestor(of: find.text('C Net ITC available'), matching: find.byType(Row)).first;
    expect(find.descendant(of: itc, matching: find.textContaining('0.18')), findsNothing);
  });

  testWidgets('short window: side panel scrolls to the period list', (tester) async {
    final onError = FlutterError.onError;
    FlutterError.onError = (d) {
      if (!d.exceptionAsString().contains('overflowed')) onError?.call(d);
    };
    addTearDown(() => FlutterError.onError = onError);
    tester.view.physicalSize = const Size(1280, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: ReportsScreen()),
      ),
    ));
    await settle(tester);

    // Revenue tab: the last period choice can be scrolled into view and tapped.
    Future<void> expectPeriodReachable() async {
      final custom = find.text('Custom…');
      await tester.ensureVisible(custom);
      await tester.pump();
      final rect = tester.getRect(custom);
      expect(rect.bottom, lessThanOrEqualTo(600));
      final hit = tester.hitTestOnBinding(rect.center);
      expect(hit.path.any((e) => e.target == tester.renderObject(custom)), isTrue);
    }

    await expectPeriodReachable();
    // Customers tab (customer statements use the same period).
    await tester.ensureVisible(find.text('Customers').first);
    await tester.tap(find.text('Customers').first);
    await settle(tester);
    expect(find.text('Statements'), findsWidgets);
    await expectPeriodReachable();
  });
}

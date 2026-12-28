// Cost & Markup (MarkupPlan.md) phase 2, invoice form: line cost + markup in the
// add / edit / custom item dialogs, batch costs, credit notes, staff.
// Same harness as invoice_batch_form_test.dart.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/database/customer_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/database/report_service.dart';
import 'package:invoiso/database/return_service.dart';
import 'package:invoiso/database/settings_service.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/providers/batch_stock_settings_provider.dart';
import 'package:invoiso/providers/markup_settings_provider.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_attachment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_registry_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_return_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/services/backend_services.dart';
import 'package:invoiso/screens/create_invoice_screen_v2.dart';
import 'package:invoiso/widgets/markup_field.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_markup_form_test');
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
  });

  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });

  final product = Product(
      id: 'vac', name: 'PPR Vaccine', description: '', price: 230, purchasePrice: 100, stock: 0,
      hsncode: '', tax_rate: 0);
  final customer = Customer(
      id: 'c1', name: 'Test Customer', email: '', phone: '', address: '', gstin: '');
  var dbNo = 0;
  late String soon, later;

  // Fresh DB per test: SOON (3 in stock, rate 250, cost 120) and LATER
  // (10 in stock, product's rate 230, cost 110); the product's cost is 100.
  Future<void> seed(WidgetTester tester) async {
    await tester.runAsync(() async {
      await DatabaseHelper().switchToFile('batch_form_${dbNo++}.db');
      await ProductService.insertProduct(product);
      await CustomerService.insertCustomer(customer);
      await BatchService.enableMode();
      final a = await BatchService.upsertByNumber(
          productId: 'vac', batchNumber: 'SOON', expiryDate: '2027-06-30', salePrice: 250, purchaseCost: 120);
      final b = await BatchService.upsertByNumber(
          productId: 'vac', batchNumber: 'LATER', expiryDate: '2028-03-31', purchaseCost: 110);
      await BatchService.addStock(a.id, 3);
      await BatchService.addStock(b.id, 10);
      soon = a.id;
      later = b.id;
    });
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 50)));
      await tester.pump();
    }
  }

  Future<void> waitFor(WidgetTester tester, Finder finder) async {
    for (var i = 0; i < 100 && finder.evaluate().isEmpty; i++) {
      await settle(tester);
    }
  }

  // Wait on the form's success snackbar, not by polling the DB: a read from
  // the test can deadlock with the form's save transaction mid-flight.
  Future<void> saved(WidgetTester tester) async {
    await tester.pump();
    await waitFor(tester,
        find.descendant(of: find.byType(SnackBar), matching: find.byIcon(Icons.check_circle)));
    await settle(tester);
  }

  Future<void> pumpForm(WidgetTester tester, CreateInvoiceScreenV2 form,
      {bool batches = true, bool markup = true}) async {
    tester.view.physicalSize = const Size(1800, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        ...sqliteRepositoryOverrides,
        batchStockModeProvider.overrideWith((ref) => batches),
        markupEnabledProvider.overrideWith((ref) => markup),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: form),
      ),
    ));
    await settle(tester);
  }

  Future<List<InvoiceItem>> savedLines(String excludeId) async =>
      (await InvoiceService.getAllInvoices())
          .where((i) => i.id != excludeId && i.type == 'Invoice' && !i.isDraft)
          .expand((i) => i.items)
          .toList();


  Invoice source(String id, List<InvoiceItem> items, {String type = 'Invoice', bool draft = false}) =>
      Invoice(id: id, customer: customer, items: items, date: DateTime.now(),
          type: type, isDraft: draft);

  final search = find.widgetWithText(TextField, 'Search & add a product or service (Ctrl+F)');
  Future<void> openPicker(WidgetTester tester) async {
    await tester.tap(search);
    await tester.enterText(search, 'PPR');
    await waitFor(tester, find.textContaining('PPR Vaccine'));
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await waitFor(tester, find.text('SOON'));
  }

  Finder input(String label) => find.widgetWithText(TextField, label);
  String text(WidgetTester t, String label) =>
      t.widget<TextField>(input(label)).controller!.text;
  Future<double> costOf(String id) async =>
      (await ProductService.getProductById(id))!.purchasePrice;

  testWidgets('add: batch cost and markup; typed markup sets the price; reports use the cost',
      (tester) async {
    await seed(tester);
    await pumpForm(tester, CreateInvoiceScreenV2(
        key: UniqueKey(), cloneFrom: source('s0', [], type: 'Quotation'), cloneType: 'Invoice'));
    await openPicker(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await waitFor(tester, find.text('Available Stock: 3'));
    expect(text(tester, 'Cost (excl. tax)'), '120.0');
    expect(text(tester, 'Markup %'), '108.33');
    await tester.enterText(input('Cost (excl. tax)'), '150');
    expect(text(tester, 'Unit Price (override)'), '250.0');
    await tester.enterText(input('Markup %'), '20');
    expect(text(tester, 'Unit Price (override)'), '180.00');
    await tester.enterText(input('Quantity'), '2');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add'));
    await settle(tester);

    // Reopened from the line: same cost and markup.
    await tester.tap(find.byTooltip('Edit item'));
    await waitFor(tester, find.text('Edit Item'));
    expect(text(tester, 'Cost (excl. tax)'), '150.0');
    expect(text(tester, 'Markup %'), '20');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Update'));
    await settle(tester);

    await tester.tap(find.byIcon(Icons.save_outlined));
    await saved(tester);
    final line = (await tester.runAsync(() => savedLines('s0')))!.single;
    expect([line.effectivePrice, line.product.purchasePrice], [180, 150]);
    expect(await tester.runAsync(() => costOf('vac')), 100); // product untouched
    final now = DateTime.now();
    final day = (await tester.runAsync(() => ReportService.getDailyRevenueTrend(
            DateTime(now.year, now.month, now.day), DateTime(now.year, now.month, now.day, 23, 59, 59),
            currencyCode: 'INR')))!;
    expect(day.fold<double>(0, (s, d) => s + d.cogs), 300);
    await tester.pump(const Duration(seconds: 10)); // snackbar timers
  });

  testWidgets('split across batches: each part takes its own batch cost', (tester) async {
    await seed(tester);
    await pumpForm(tester, CreateInvoiceScreenV2(
        key: UniqueKey(), cloneFrom: source('s0', [], type: 'Quotation'), cloneType: 'Invoice'));
    await openPicker(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await waitFor(tester, find.text('Available Stock: 3'));
    await tester.enterText(input('Quantity'), '5');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add'));
    await waitFor(tester, find.text('Split across batches'));
    await tester.tap(find.text('Split across batches'));
    await settle(tester);
    await tester.tap(find.byIcon(Icons.save_outlined));
    await saved(tester);
    final lines = (await tester.runAsync(() => savedLines('s0')))!;
    expect(lines.map((i) => [i.batchId, i.quantity, i.effectivePrice, i.product.purchasePrice]), [
      [soon, 3.0, 250.0, 120.0],
      [later, 2.0, 230.0, 110.0],
    ]);
    await tester.pump(const Duration(seconds: 10)); // snackbar timers
  });

  // A line with no batch gets one at save. Returns its saved cost.
  Future<double> clonedCost(WidgetTester tester, double cost, {bool markup = true}) async {
    await seed(tester);
    final src = source('src',
        [InvoiceItem(product: product.withPurchasePrice(cost), quantity: 2)], type: 'Quotation');
    await tester.runAsync(() => InvoiceService.insertInvoice(src));
    final loaded = (await tester.runAsync(() => InvoiceService.getInvoiceById('src')))!;
    await pumpForm(tester, CreateInvoiceScreenV2(
        key: UniqueKey(), cloneFrom: loaded, cloneType: 'Invoice'), markup: markup);
    await tester.tap(find.byIcon(Icons.save_outlined));
    await saved(tester);
    final line = (await tester.runAsync(() => savedLines('src')))!.single;
    expect(line.batchId, soon);
    await tester.pump(const Duration(seconds: 10)); // snackbar timers
    return line.product.purchasePrice;
  }

  testWidgets('batch given at save: its cost replaces the product cost', (tester) async =>
      expect(await clonedCost(tester, 100), 120));
  testWidgets('batch given at save: a typed cost stays', (tester) async =>
      expect(await clonedCost(tester, 90), 90));
  testWidgets('switch off: the cost stays the product cost', (tester) async =>
      expect(await clonedCost(tester, 100, markup: false), 100));

  Future<void> openEdit(WidgetTester tester, {bool markup = true, User? user, String type = 'Invoice'}) async {
    await seed(tester);
    await tester.runAsync(() => InvoiceService.insertInvoice(source('i1',
        [InvoiceItem(product: product.withPurchasePrice(80), quantity: 2, batchId: later)], type: type)));
    final inv = (await tester.runAsync(() => InvoiceService.getInvoiceById('i1')))!;
    await pumpForm(tester, CreateInvoiceScreenV2(key: UniqueKey(), invoiceToEdit: inv, user: user),
        markup: markup);
    await tester.tap(find.byTooltip('Edit item'));
    await waitFor(tester, find.text('Edit Item'));
  }

  testWidgets('Change batch brings the new batch cost and rate', (tester) async {
    await openEdit(tester);
    expect(text(tester, 'Cost (excl. tax)'), '80.0');
    await tester.tap(find.text('Change batch'));
    final row = find.descendant(of: find.byType(ListTile), matching: find.text('SOON'));
    await waitFor(tester, row);
    await tester.tap(row);
    await settle(tester);
    expect(text(tester, 'Cost (excl. tax)'), '120.0');
    expect(text(tester, 'Unit Price (override)'), '250.0');
    expect(text(tester, 'Markup %'), '108.33');
  });

  testWidgets('switch off: no cost fields', (tester) async {
    await openEdit(tester, markup: false);
    expect(find.byType(LineCostMarkup), findsNothing);
  });

  testWidgets('credit note: no cost fields', (tester) async {
    await openEdit(tester, type: 'Credit Note');
    expect(find.byType(LineCostMarkup), findsNothing);
  });

  testWidgets('staff without cost access: hidden, and their edit keeps the line cost', (tester) async {
    await tester.runAsync(() async {
      await DatabaseHelper().switchToFile('batch_form_$dbNo.db'); // the one seed() opens
      await SettingsService.setProductColumnsConfig(
          const ProductColumnsConfig(purchasePriceAdminOnly: true));
    });
    await openEdit(tester, user: User(id: 'u2', username: 'staff', password: '', userType: 'user'));
    expect(find.byType(LineCostMarkup), findsNothing);
    await tester.enterText(input('Unit Price (override)'), '200');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Update'));
    await settle(tester);
    await tester.tap(find.byIcon(Icons.update));
    await saved(tester);
    final line = (await tester.runAsync(() => InvoiceService.getInvoiceById('i1')))!.items.single;
    expect([line.effectivePrice, line.product.purchasePrice], [200, 80]);
    await tester.pump(const Duration(seconds: 10)); // snackbar timers
  });

  // Edit dialog of a line: cost 100, price 147.50 incl. tax, product at 18 %.
  Future<void> openInclusive(WidgetTester tester, TaxMode mode) async {
    await seed(tester);
    final p = Product(id: 'inc', name: 'Incl', description: '', price: 147.5, purchasePrice: 100,
        stock: 5, hsncode: '', tax_rate: 18, priceIncludesTax: true);
    final src = Invoice(id: 'q', customer: customer, date: DateTime.now(), type: 'Quotation',
        taxMode: mode, taxRate: 0.05, items: [InvoiceItem(product: p, quantity: 1)]);
    await pumpForm(tester, CreateInvoiceScreenV2(
        key: UniqueKey(), cloneFrom: src, cloneType: 'Invoice'), batches: false);
    await tester.tap(find.byTooltip('Edit item'));
    await waitFor(tester, find.text('Edit Item'));
  }

  testWidgets('price including tax, per-item tax: markup is before tax', (tester) async {
    await openInclusive(tester, TaxMode.perItem);
    expect(text(tester, 'Markup %'), '25');
    await tester.enterText(input('Markup %'), '50');
    expect(text(tester, 'Unit Price (override)'), '177.00');
  });

  testWidgets('price including tax, one rate for the invoice: that rate is used', (tester) async {
    await openInclusive(tester, TaxMode.global);
    expect(text(tester, 'Markup %'), '40.48'); // 147.50 / 1.05 over 100
    await tester.enterText(input('Markup %'), '20');
    expect(text(tester, 'Unit Price (override)'), '126.00');
  });

  // Quotation q1 (typed cost 90 on LATER) opened as [type].
  Future<void> convert(WidgetTester tester, String type) async {
    await seed(tester);
    await tester.runAsync(() => InvoiceService.insertInvoice(source('q1',
        [InvoiceItem(product: product.withPurchasePrice(90), quantity: 2, batchId: later)],
        type: type == 'Credit Note' ? 'Invoice' : 'Quotation')));
    final src = (await tester.runAsync(() => InvoiceService.getInvoiceById('q1')))!;
    await pumpForm(tester, CreateInvoiceScreenV2(key: UniqueKey(), cloneFrom: src, cloneType: type,
        convertFromQuotationId: type == 'Credit Note' ? null : 'q1'));
  }

  testWidgets('quotation → invoice keeps the typed cost; Cancel discards a cleared one', (tester) async {
    await convert(tester, 'Invoice');
    await tester.tap(find.byTooltip('Edit item'));
    await waitFor(tester, find.text('Edit Item'));
    expect(text(tester, 'Cost (excl. tax)'), '90.0');
    await tester.enterText(input('Cost (excl. tax)'), '');
    expect(text(tester, 'Markup %'), '');
    expect(text(tester, 'Unit Price (override)'), '230.0');
    await tester.tap(find.widgetWithText(TextButton, 'Cancel')); // cancelled: nothing changes
    await settle(tester);
    await tester.tap(find.byIcon(Icons.save_outlined));
    await saved(tester);
    final line = (await tester.runAsync(() => savedLines('q1')))!.single;
    expect([line.effectivePrice, line.product.purchasePrice], [230, 90]);
    await tester.pump(const Duration(seconds: 10)); // snackbar timers
  });

  testWidgets('credit note keeps the cost the line was sold at', (tester) async {
    await convert(tester, 'Credit Note');
    await tester.tap(find.byIcon(Icons.save_outlined));
    await saved(tester);
    final note = (await tester.runAsync(() => ReturnService.getNotesForInvoice('q1')))!.single;
    expect(note.items.single.product.purchasePrice, 90);
    await tester.pump(const Duration(seconds: 10)); // snackbar timers
  });

  testWidgets('custom item: cost is saved, and goes to the product list', (tester) async {
    await seed(tester);
    await pumpForm(tester, CreateInvoiceScreenV2(
        key: UniqueKey(), cloneFrom: source('s0', [], type: 'Quotation'), cloneType: 'Invoice'));
    await tester.tap(find.text('Custom item (Ctrl+M)'));
    await waitFor(tester, find.text('Custom Item'));
    await tester.enterText(input('Item Name'), 'Labour');
    await tester.enterText(input('Cost (excl. tax)'), '40');
    await tester.enterText(input('Markup %'), '50');
    expect(text(tester, 'Unit Price'), '60.00');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add'));
    await settle(tester);
    await tester.tap(find.byTooltip('Save to product list'));
    await settle(tester);
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(seconds: 1)); // its snackbar goes first
    }
    await settle(tester);
    await tester.tap(find.byIcon(Icons.save_outlined));
    await saved(tester);
    final line = (await tester.runAsync(() => savedLines('s0')))!.single;
    expect([line.effectivePrice, line.product.purchasePrice], [60, 40]);
    final p = (await tester.runAsync(ProductService.getAllProducts))!
        .singleWhere((p) => p.name == 'Labour');
    expect([p.price, p.purchasePrice], [60, 40]);
    await tester.pump(const Duration(seconds: 10)); // snackbar timers
  });
}

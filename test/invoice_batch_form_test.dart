// Batch-wise stock (BatchStockPlan.md) P4, invoice form: picker (Enter =
// earliest expiry, batch sale rate), short batch → split, a plain clone
// re-picks, a conversion keeps its batch, a finalised draft splits FEFO.
// Same ffi sqflite harness as invoice_save_stock_check_test.dart.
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
import 'package:invoiso/database/return_service.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/providers/batch_stock_settings_provider.dart';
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

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_batch_form_test');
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
      id: 'vac', name: 'PPR Vaccine', description: '', price: 230, stock: 0,
      hsncode: '', tax_rate: 0);
  final customer = Customer(
      id: 'c1', name: 'Test Customer', email: '', phone: '', address: '', gstin: '');
  var dbNo = 0;
  late String soon, later;

  // Fresh DB per test: SOON (exp 2027-06, 3 in stock, rate 250) and
  // LATER (exp 2028-03, 10 in stock).
  Future<void> seed(WidgetTester tester) async {
    await tester.runAsync(() async {
      await DatabaseHelper().switchToFile('batch_form_${dbNo++}.db');
      await ProductService.insertProduct(product);
      await CustomerService.insertCustomer(customer);
      await BatchService.enableMode();
      final a = await BatchService.upsertByNumber(
          productId: 'vac', batchNumber: 'SOON', expiryDate: '2027-06-30', salePrice: 250);
      final b = await BatchService.upsertByNumber(
          productId: 'vac', batchNumber: 'LATER', expiryDate: '2028-03-31');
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

  Future<void> pumpForm(WidgetTester tester, CreateInvoiceScreenV2 form) async {
    tester.view.physicalSize = const Size(1800, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        ...sqliteRepositoryOverrides,
        batchStockModeProvider.overrideWith((ref) => true),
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

  Future<int> stockOf(String id) async => (await BatchService.getById(id))!.stock;

  Invoice source(String id, List<InvoiceItem> items, {String type = 'Invoice', bool draft = false}) =>
      Invoice(id: id, customer: customer, items: items, date: DateTime.now(),
          type: type, isDraft: draft);

  testWidgets('plain clone re-picks the earliest-expiry batch', (tester) async {
    await seed(tester);
    final src = source('src', [InvoiceItem(product: product, quantity: 2, batchId: later)],
        type: 'Quotation');
    await tester.runAsync(() => InvoiceService.insertInvoice(src));
    await pumpForm(tester, CreateInvoiceScreenV2(key: UniqueKey(), cloneFrom: src, cloneType: 'Invoice'));
    await tester.tap(find.byIcon(Icons.save_outlined));
    await saved(tester);
    final lines = (await tester.runAsync(() => savedLines('src')))!;
    expect(lines.single.batchId, soon);
    expect(lines.single.metadata!.batchNumber, 'SOON');
    expect(await tester.runAsync(() => stockOf(soon)), 1);
  });

  testWidgets('quotation → invoice keeps the quoted batch', (tester) async {
    await seed(tester);
    final src = source('q1', [InvoiceItem(product: product, quantity: 2, batchId: later)],
        type: 'Quotation');
    await tester.runAsync(() => InvoiceService.insertInvoice(src));
    await pumpForm(tester, CreateInvoiceScreenV2(
        key: UniqueKey(), cloneFrom: src, cloneType: 'Invoice', convertFromQuotationId: 'q1'));
    await tester.tap(find.byIcon(Icons.save_outlined));
    await saved(tester);
    final lines = (await tester.runAsync(() => savedLines('q1')))!;
    expect(lines.single.batchId, later);
    expect(await tester.runAsync(() => stockOf(later)), 8);
    expect(await tester.runAsync(() => stockOf(soon)), 3);
  });

  testWidgets('finalising a draft splits a line SOON 3 + LATER 2', (tester) async {
    await seed(tester);
    final draft = source('d1', [InvoiceItem(product: product, quantity: 5)], draft: true);
    await tester.runAsync(() => InvoiceService.insertInvoice(draft));
    final loaded = (await tester.runAsync(() => InvoiceService.getInvoiceById('d1')))!;
    await pumpForm(tester, CreateInvoiceScreenV2(key: UniqueKey(), invoiceToEdit: loaded));
    await tester.tap(find.byIcon(Icons.task_alt));
    await saved(tester);
    final inv = (await tester.runAsync(() => InvoiceService.getInvoiceById('d1')))!;
    expect(inv.items.map((i) => [i.batchId, i.quantity]), [
      [soon, 3.0],
      [later, 2.0],
    ]);
    expect(await tester.runAsync(() => stockOf(soon)), 0);
    expect(await tester.runAsync(() => stockOf(later)), 8);
  });

  final search = find.widgetWithText(TextField, 'Search & add a product or service (Ctrl+F)');
  Future<void> openPicker(WidgetTester tester) async {
    await tester.tap(search);
    await tester.enterText(search, 'PPR');
    await waitFor(tester, find.textContaining('PPR Vaccine'));
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await waitFor(tester, find.text('SOON'));
  }

  testWidgets('picker: arrow down + Enter takes the focused batch', (tester) async {
    await seed(tester);
    await pumpForm(tester, CreateInvoiceScreenV2(
        key: UniqueKey(), cloneFrom: source('s0', [], type: 'Quotation'), cloneType: 'Invoice'));
    await openPicker(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await waitFor(tester, find.text('Available Stock: 10'));
    expect(find.widgetWithText(TextField, '230.0'), findsOneWidget);
    await tester.pump(const Duration(seconds: 10)); // pending timers
  });

  testWidgets('save warns per batch: quoted LATER × 12 > 10', (tester) async {
    await seed(tester);
    final src = source('q1', [InvoiceItem(product: product, quantity: 12, batchId: later)],
        type: 'Quotation');
    await tester.runAsync(() => InvoiceService.insertInvoice(src));
    await pumpForm(tester, CreateInvoiceScreenV2(
        key: UniqueKey(), cloneFrom: src, cloneType: 'Invoice', convertFromQuotationId: 'q1'));
    await tester.tap(find.byIcon(Icons.save_outlined));
    await tester.pump();
    await waitFor(tester, find.text('Save anyway'));
    expect(find.textContaining('PPR Vaccine (LATER): in stock 10, on invoice 12 (short by 2)'),
        findsOneWidget);
    await tester.tap(find.text('Save anyway'));
    await saved(tester);
    expect(await tester.runAsync(() => stockOf(later)), -2);
    await tester.pump(const Duration(seconds: 10)); // snackbar timers
  });

  testWidgets('search → Enter picks SOON at its rate; 5 > 3 → Split, each part at its batch rate', (tester) async {
    await seed(tester);
    // Converting a quotation that already has LATER × 1 (fills the customer
    // too): the split's LATER part is still added (no "already added").
    final src = source('s0', [InvoiceItem(product: product, quantity: 1, batchId: later)],
        type: 'Quotation');
    await tester.runAsync(() => InvoiceService.insertInvoice(src));
    await pumpForm(tester, CreateInvoiceScreenV2(
        key: UniqueKey(), cloneFrom: src, cloneType: 'Invoice', convertFromQuotationId: 's0'));

    await openPicker(tester);
    expect(find.text('LATER'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await waitFor(tester, find.text('Available Stock: 3'));
    expect(find.widgetWithText(TextField, '250.0'), findsOneWidget);
    await tester.enterText(find.widgetWithText(TextField, 'Quantity'), '5');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add'));
    await waitFor(tester, find.text('Split across batches'));
    await tester.tap(find.text('Split across batches'));
    await settle(tester);

    await tester.tap(find.byIcon(Icons.save_outlined));
    await saved(tester);
    final lines = (await tester.runAsync(() => savedLines('s0')))!;
    expect(lines.map((i) => [i.batchId, i.quantity, i.effectivePrice]), [
      [later, 1.0, 230.0],
      [soon, 3.0, 250.0],
      [later, 2.0, 230.0],
    ]);
    expect(await tester.runAsync(() => stockOf(soon)), 0);
    expect(await tester.runAsync(() => stockOf(later)), 7);
    await tester.pump(const Duration(seconds: 10)); // snackbar timers
  });

  testWidgets('credit note prefill is per batch: SOON already returned → SOON 1 + LATER 2', (tester) async {
    await seed(tester);
    final inv = (await tester.runAsync(() async {
      await InvoiceService.insertInvoice(source('i1', [
        InvoiceItem(product: product, quantity: 3, batchId: soon),
        InvoiceItem(product: product, quantity: 2, batchId: later),
      ]));
      await ReturnService.createCreditNote(creditNote: Invoice(
          id: 'cn0', customer: customer, date: DateTime.now(), type: 'Credit Note',
          originalInvoiceId: 'i1', creditSettlement: CreditSettlement.customerCredit,
          items: [InvoiceItem(product: product, quantity: 2, batchId: soon)]));
      return InvoiceService.getInvoiceById('i1');
    }))!;
    await pumpForm(tester, CreateInvoiceScreenV2(
        key: UniqueKey(), cloneFrom: inv, cloneType: 'Credit Note'));
    await tester.tap(find.byIcon(Icons.save_outlined));
    await saved(tester);
    final cn = (await tester.runAsync(() => ReturnService.getNotesForInvoice('i1')))!
        .singleWhere((n) => n.id != 'cn0');
    expect(cn.items.map((i) => [i.batchId, i.quantity]), [
      [soon, 1.0],
      [later, 2.0],
    ]);
    // 3 − 3 sold + 2 + 1 returned; 10 − 2 + 2.
    expect(await tester.runAsync(() => stockOf(soon)), 3);
    expect(await tester.runAsync(() => stockOf(later)), 10);
    await tester.pump(const Duration(seconds: 10)); // snackbar timers
  });

  // Invoice i1: SOON 3 + LATER 2 at a typed price of 200; cn0 returned SOON 2.
  Future<Invoice> soldAndPartlyReturned(WidgetTester tester) async =>
      (await tester.runAsync(() async {
        await InvoiceService.insertInvoice(source('i1', [
          InvoiceItem(product: product, quantity: 3, batchId: soon, unitPrice: 200),
          InvoiceItem(product: product, quantity: 2, batchId: later, unitPrice: 200),
        ]));
        await ReturnService.createCreditNote(creditNote: Invoice(
            id: 'cn0', customer: customer, date: DateTime.now(), type: 'Credit Note',
            originalInvoiceId: 'i1', creditSettlement: CreditSettlement.customerCredit,
            items: [InvoiceItem(product: product, quantity: 2, batchId: soon)]));
        return InvoiceService.getInvoiceById('i1');
      }))!;

  testWidgets('reopened draft credit note: SOON 3 refused (only 1 left of that batch)', (tester) async {
    await seed(tester);
    await soldAndPartlyReturned(tester);
    final draft = (await tester.runAsync(() async {
      await InvoiceService.insertInvoice(Invoice(
          id: 'cn1', customer: customer, date: DateTime.now(), type: 'Credit Note',
          originalInvoiceId: 'i1', isDraft: true,
          creditSettlement: CreditSettlement.customerCredit,
          items: [InvoiceItem(product: product, quantity: 3, batchId: soon, unitPrice: 200)]));
      return InvoiceService.getInvoiceById('cn1');
    }))!;
    await pumpForm(tester, CreateInvoiceScreenV2(key: UniqueKey(), invoiceToEdit: draft));
    await tester.tap(find.byIcon(Icons.task_alt));
    await tester.pump();
    await waitFor(tester, find.text('PPR Vaccine: cannot return more than 1.'));
    expect(find.text('PPR Vaccine: cannot return more than 1.'), findsOneWidget);
    expect((await tester.runAsync(() => InvoiceService.getInvoiceById('cn1')))!.isDraft, isTrue);
    expect(await tester.runAsync(() => stockOf(soon)), 2);
    await tester.pump(const Duration(seconds: 10)); // snackbar timers
  });

  testWidgets('credit note Change batch: only the invoice\'s batches; price kept', (tester) async {
    await seed(tester);
    await tester.runAsync(() => BatchService.upsertByNumber(productId: 'vac', batchNumber: 'OTHER'));
    final inv = await soldAndPartlyReturned(tester);
    await pumpForm(tester, CreateInvoiceScreenV2(
        key: UniqueKey(), cloneFrom: inv, cloneType: 'Credit Note'));
    await waitFor(tester, find.byTooltip('Edit item'));
    await tester.tap(find.byTooltip('Edit item').first);
    await waitFor(tester, find.text('Change batch'));
    await tester.tap(find.text('Change batch'));
    final row = find.descendant(of: find.byType(ListTile), matching: find.text('LATER'));
    await waitFor(tester, row);
    expect(find.text('OTHER'), findsNothing);
    await tester.tap(row);
    await settle(tester);
    expect(find.widgetWithText(TextField, '200.0'), findsOneWidget);
    await tester.pump(const Duration(seconds: 10)); // pending timers
  });

  testWidgets('standalone credit note: New batch for a product with none, return goes there', (tester) async {
    await seed(tester);
    await tester.runAsync(() => ProductService.insertProduct(Product(
        id: 'amx', name: 'Amoxy Bolus', description: '', price: 50, stock: 0,
        hsncode: '', tax_rate: 0)));
    await pumpForm(tester, CreateInvoiceScreenV2(
        key: UniqueKey(), cloneFrom: source('s0', [], type: 'Credit Note')));
    await tester.tap(search);
    await tester.enterText(search, 'Amoxy');
    await waitFor(tester, find.textContaining('Amoxy Bolus'));
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await waitFor(tester, find.text('New batch'));
    await tester.tap(find.text('New batch'));
    await waitFor(tester, find.widgetWithText(TextFormField, 'Batch Number'));
    await tester.enterText(find.widgetWithText(TextFormField, 'Batch Number'), 'RET-1');
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await waitFor(tester, find.widgetWithText(ElevatedButton, 'Add'));
    await tester.enterText(find.widgetWithText(TextField, 'Quantity'), '2');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add'));
    await settle(tester);
    expect(find.text('RET-1'), findsOneWidget); // line row shows the batch
    await tester.tap(find.byIcon(Icons.save_outlined));
    await saved(tester);
    final batch = (await tester.runAsync(() => BatchService.findByNumber('amx', 'RET-1')))!;
    expect(batch.stock, 2);
    await tester.pump(const Duration(seconds: 10)); // snackbar timers
  });
}

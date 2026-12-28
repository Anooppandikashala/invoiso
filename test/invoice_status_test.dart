// Quotation lifecycle + invoice decline, exercised through the real
// InvoiceService/ProductService against an ffi sqflite file in a temp dir
// (path_provider's channel is mocked to point there).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/payment_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/utils/formatters.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/invoice_list_filter.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_attachment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_registry_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_return_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/services/backend_services.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/screens/invoice_management_screen_v2.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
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
    tmp = Directory.systemTemp.createTempSync('invoiso_status_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
  });

  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });

  // Fresh DB file per test so stock/status never leak between cases.
  var dbCounter = 0;
  setUp(() async {
    await DatabaseHelper().switchToFile('status_test_${dbCounter++}.db');
  });

  final customer = Customer(
    id: 'c1',
    name: 'Test Customer',
    email: '',
    phone: '',
    address: '',
    gstin: '',
  );

  Future<Product> addProduct({int stock = 10, bool unlimited = false}) async {
    final p = Product(
      id: 'p1',
      name: 'Widget',
      description: '',
      price: 100,
      stock: stock,
      hsncode: '',
      tax_rate: 0,
      unlimitedStock: unlimited,
    );
    await ProductService.insertProduct(p);
    return p;
  }

  Invoice doc(String id, String type, Product p, {double qty = 3}) => Invoice(
        id: id,
        customer: customer,
        items: [InvoiceItem(product: p, quantity: qty)],
        date: DateTime(2026, 1, 1),
        dueDate: DateTime(2026, 1, 15),
        type: type,
      );

  // One active + one declined unpaid invoice (300.00 each, past due).
  Future<void> seedActiveAndDeclined() async {
    final p = await addProduct();
    await InvoiceService.insertInvoice(doc('i1', 'Invoice', p));
    await InvoiceService.insertInvoice(doc('i2', 'Invoice', p));
    await InvoiceService.declineInvoice('i2');
  }

  Future<int> stockOf(String id) async =>
      (await ProductService.getProductById(id))!.stock;

  test('quotation insert and edit do not touch stock', () async {
    final p = await addProduct();
    final q = doc('q1', 'Quotation', p);
    await InvoiceService.insertInvoice(q);
    expect(await stockOf('p1'), 10);

    q.items = [InvoiceItem(product: p, quantity: 5)];
    await InvoiceService.updateInvoice(q);
    expect(await stockOf('p1'), 10);
  });

  test('invoice insert deducts stock', () async {
    final p = await addProduct();
    await InvoiceService.insertInvoice(doc('i1', 'Invoice', p));
    expect(await stockOf('p1'), 7);
  });

  test('declineInvoice restores stock once and drops it from dashboard',
      () async {
    final p = await addProduct();
    await InvoiceService.insertInvoice(doc('i1', 'Invoice', p));
    expect(await stockOf('p1'), 7);

    await InvoiceService.declineInvoice('i1');
    expect(await stockOf('p1'), 10);
    expect((await InvoiceService.getInvoiceById('i1'))!.status, 'declined');

    // One-way: declining again must not restore stock a second time.
    await InvoiceService.declineInvoice('i1');
    expect(await stockOf('p1'), 10);

    final fin =
        await InvoiceService.getDashboardFinancials(currencyCode: 'INR');
    expect(fin.count, 0);
    expect(fin.outstanding, 0.0);
  });

  test('declining a receipt returns its stock; restock: false keeps it out',
      () async {
    final p = await addProduct();
    await InvoiceService.insertInvoice(doc('r1', 'Receipt', p));
    await InvoiceService.insertInvoice(doc('r2', 'Receipt', p));
    expect(await stockOf('p1'), 4);

    await InvoiceService.declineInvoice('r1');
    expect(await stockOf('p1'), 7);
    expect((await InvoiceService.getInvoiceById('r1'))!.status, 'declined');

    // Goods never came back: void the sale, leave stock as is.
    await InvoiceService.declineInvoice('r2', restock: false);
    expect(await stockOf('p1'), 7);
    expect((await InvoiceService.getInvoiceById('r2'))!.status, 'declined');
  });

  test('a declined invoice or receipt cannot be edited', () async {
    final p = await addProduct();
    await InvoiceService.insertInvoice(doc('r1', 'Receipt', p));
    await InvoiceService.declineInvoice('r1');
    await expectLater(
        InvoiceService.updateInvoice(doc('r1', 'Receipt', p, qty: 5)),
        throwsA(isA<StateError>()));
    expect(await stockOf('p1'), 10);
  });

  test('declineInvoice refuses an invoice with payments', () async {
    final p = await addProduct();
    await InvoiceService.insertInvoice(doc('i1', 'Invoice', p));
    await PaymentService.addPayment(
      invoice: (await InvoiceService.getInvoiceById('i1'))!,
      amountPaid: 300,
      datePaid: DateTime.now(),
    );
    await InvoiceService.declineInvoice('i1');
    expect((await InvoiceService.getInvoiceById('i1'))!.status, isNull);
    expect(await stockOf('p1'), 7);
  });

  test('editing an invoice moves stock by the qty difference', () async {
    final p = await addProduct(stock: 20);
    await InvoiceService.insertInvoice(doc('i1', 'Invoice', p, qty: 10));
    expect((await ProductService.getProductById('p1'))!.stock, 10);

    // 10 → 5: the 5 not sold any more go back.
    await InvoiceService.updateInvoice(doc('i1', 'Invoice', p, qty: 5));
    expect((await ProductService.getProductById('p1'))!.stock, 15);

    // 5 → 12: 7 more taken.
    await InvoiceService.updateInvoice(doc('i1', 'Invoice', p, qty: 12));
    expect((await ProductService.getProductById('p1'))!.stock, 8);
  });

  test('draft: no stock until finalized; finalize deducts once', () async {
    final p = await addProduct(stock: 10);
    await InvoiceService.insertInvoice(doc('d1', 'Invoice', p)..isDraft = true);
    expect((await ProductService.getProductById('p1'))!.stock, 10);

    // Re-saving the draft still leaves stock alone.
    await InvoiceService.updateInvoice(doc('d1', 'Invoice', p, qty: 4)..isDraft = true);
    expect((await ProductService.getProductById('p1'))!.stock, 10);

    // Finalize: number assigned, stock taken for the final qty only.
    await InvoiceService.updateInvoice(doc('d1', 'Invoice', p, qty: 4)
      ..invoiceNumber = '00000001');
    expect((await ProductService.getProductById('p1'))!.stock, 6);
    expect((await InvoiceService.getInvoiceById('d1'))!.isDraft, isFalse);
  });

  test('draft: no decline, no payments, not in due / open lists', () async {
    final p = await addProduct(stock: 10);
    final draft = doc('d1', 'Invoice', p)..isDraft = true;
    await InvoiceService.insertInvoice(draft);

    await InvoiceService.declineInvoice('d1');
    expect((await InvoiceService.getInvoiceById('d1'))!.status, isNot('declined'));
    expect((await ProductService.getProductById('p1'))!.stock, 10);

    final loaded = (await InvoiceService.getInvoiceById('d1'))!;
    await expectLater(
        PaymentService.addPayment(
            invoice: loaded, amountPaid: 100, datePaid: DateTime(2026, 1, 2)),
        throwsA(isA<StateError>()));
    expect(
        await PaymentService.addPaymentBatch(
            invoices: [loaded], datePaid: DateTime(2026, 1, 2)),
        0);

    expect((await InvoiceService.getDashboardFinancials(currencyCode: 'INR')).overdue, isEmpty);
    expect(await InvoiceService.getOpenInvoicesForCustomer('c1'), isEmpty);
    expect((await InvoiceService.getDashboardFinancials(currencyCode: 'INR'))
        .count, 0);
  });

  test('export skips drafts', () async {
    final p = await addProduct(stock: 10);
    await InvoiceService.insertInvoice(doc('i1', 'Invoice', p));
    await InvoiceService.insertInvoice(doc('d1', 'Invoice', p)..isDraft = true);

    expect((await InvoiceService.getInvoicesForExport()).map((i) => i.id),
        ['i1']);
    expect(await InvoiceService.countInvoicesForExport(), 1);
  });

  test('declineInvoice ignores quotations', () async {
    final p = await addProduct();
    await InvoiceService.insertInvoice(doc('q1', 'Quotation', p));
    await InvoiceService.declineInvoice('q1');
    expect(await stockOf('p1'), 10);
    expect((await InvoiceService.getInvoiceById('q1'))!.status, isNull);
  });

  test('quotation -> invoice conversion links both and deducts stock once',
      () async {
    final p = await addProduct();
    await InvoiceService.insertInvoice(doc('q1', 'Quotation', p));

    // insertInvoice alone stamps the quotation (same transaction).
    final inv = doc('i1', 'Invoice', p)..convertedFromInvoiceId = 'q1';
    await InvoiceService.insertInvoice(inv);

    final q = (await InvoiceService.getInvoiceById('q1'))!;
    expect(q.status, 'converted');
    expect(q.isConverted, isTrue);
    expect(q.convertedToInvoiceId, 'i1');
    expect((await InvoiceService.getInvoiceById('i1'))!.convertedFromInvoiceId,
        'q1');
    expect(await stockOf('p1'), 7);
  });

  // Quotation q1 converted into invoice i1.
  Future<void> seedConverted() async {
    final p = await addProduct();
    await InvoiceService.insertInvoice(doc('q1', 'Quotation', p));
    await InvoiceService.insertInvoice(
        doc('i1', 'Invoice', p)..convertedFromInvoiceId = 'q1');
  }

  Future<Invoice> quote() async =>
      (await InvoiceService.getInvoiceById('q1'))!;

  test('declining the converted invoice reverts quotation to accepted',
      () async {
    await seedConverted();
    await InvoiceService.declineInvoice('i1');
    expect((await quote()).status, 'accepted');
    expect((await quote()).convertedToInvoiceId, isNull);
  });

  test('trashing the converted invoice reverts quotation; restore re-links',
      () async {
    await seedConverted();
    await InvoiceService.softDeleteInvoice('i1');
    expect((await quote()).status, 'accepted');
    expect((await quote()).convertedToInvoiceId, isNull);

    await InvoiceService.restoreInvoice('i1');
    expect((await quote()).status, 'converted');
    expect((await quote()).convertedToInvoiceId, 'i1');
  });

  test('restore does not re-link a quotation converted again meanwhile',
      () async {
    await seedConverted();
    final p = (await ProductService.getProductById('p1'))!;
    await InvoiceService.softDeleteInvoice('i1');
    await InvoiceService.insertInvoice(
        doc('i2', 'Invoice', p)..convertedFromInvoiceId = 'q1');

    await InvoiceService.restoreInvoice('i1');
    expect((await quote()).convertedToInvoiceId, 'i2');
  });

  test('restoring a declined invoice does not re-link', () async {
    await seedConverted();
    await InvoiceService.declineInvoice('i1');
    await InvoiceService.softDeleteInvoice('i1');
    await InvoiceService.restoreInvoice('i1');
    expect((await quote()).status, 'accepted');
    expect((await quote()).convertedToInvoiceId, isNull);
  });

  test('permanently deleting the converted invoice reverts quotation',
      () async {
    await seedConverted();
    await InvoiceService.permanentDeleteInvoice('i1');
    expect((await quote()).status, 'accepted');
    expect((await quote()).convertedToInvoiceId, isNull);
  });

  test('previous balance due skips declined invoices', () async {
    await seedActiveAndDeclined();
    final due = await InvoiceService.getPreviousBalanceDueForCustomer(
      customerId: 'c1',
      currencyCode: 'INR',
      asOfDate: DateTime(2026, 2, 1),
    );
    expect(due, closeTo(300.0, 0.001));
  });

  test('payments on declined invoices are not revenue', () async {
    await seedActiveAndDeclined();
    for (final id in ['i1', 'i2']) {
      await PaymentService.addPayment(
        invoice: (await InvoiceService.getInvoiceById(id))!,
        amountPaid: 100,
        datePaid: DateTime.now(),
      );
    }

    expect(
        (await InvoiceService.getDashboardFinancials(currencyCode: 'INR'))
            .revenue,
        100.0);
    final monthly =
        await InvoiceService.getMonthlyRevenue(currencyCode: 'INR');
    expect(monthly.fold<double>(0, (s, m) => s + (m['revenue'] as double)),
        100.0);
    final top =
        (await InvoiceService.getTopCustomers(currencyCode: 'INR')).single;
    expect(top['total_paid'], 100.0);
    expect(top['invoice_count'], 1);
  });

  test('top products skip declined invoices', () async {
    await seedActiveAndDeclined();
    final top = await InvoiceService.getTopProducts(currencyCode: 'INR');
    expect(top.single['total_qty'], 3.0);
  });

  test('generateNextId skips UUID ids and compares numerically', () async {
    final p = await addProduct();
    await InvoiceService.insertInvoice(doc('99999999', 'Invoice', p, qty: 1));
    await InvoiceService.insertInvoice(
        doc('100000000', 'Invoice', p, qty: 1));
    // UUID ids came from an unreleased return page; must not drive the sequence.
    await InvoiceService.insertInvoice(doc(
        'aa284e4b-da00-4abf-8cf3-28b7e01348a7', 'Invoice', p, qty: 1));

    expect(await InvoiceService.generateNextId(), '100000001');
  });

  test('search matches invoice_number, not just id', () async {
    final p = await addProduct();
    // M4: the number passed here is the UI's display-only preview — the
    // authoritative number is assigned inside the insert transaction, so
    // the search uses the number actually stored.
    await InvoiceService.insertInvoice(Invoice(
      id: 'i1',
      invoiceNumber: '00000042',
      customer: customer,
      items: [InvoiceItem(product: p, quantity: 1)],
      date: DateTime(2026, 1, 1),
      dueDate: DateTime(2026, 1, 15),
      type: 'Invoice',
    ));
    final assigned =
        (await InvoiceService.getInvoiceById('i1'))!.invoiceNumber!;
    expect(assigned, isNot('00000042'));
    Future<List<String>> ids(String q) async =>
        (await InvoiceService.getInvoicesPaginated(
                searchQuery: q, filterType: 'Invoice', customerId: 'c1'))
            .map((i) => i.id)
            .toList();

    expect(await ids(assigned), ['i1']);
    expect(
        await InvoiceService.getInvoiceCount(
            searchQuery: assigned, filterType: 'Invoice'),
        1);
    expect(await ids('99999999'), isEmpty);
  });

  test('unpaid / overdue list filters skip declined; "all" keeps them',
      () async {
    await seedActiveAndDeclined();
    Future<List<String>> ids(InvoiceListFilter f) async =>
        (await InvoiceService.getInvoicesPaginated(
                filterType: 'Invoice', filter: f))
            .map((i) => i.id)
            .toList();

    expect(await ids(const InvoiceListFilter(paymentStatus: 'unpaid')),
        ['i1']);
    expect(await ids(const InvoiceListFilter(dueDate: 'overdue')), ['i1']);
    expect(
        await InvoiceService.getInvoiceCount(
            filterType: 'Invoice',
            filter: const InvoiceListFilter(paymentStatus: 'unpaid')),
        1);
    expect((await ids(const InvoiceListFilter())).toSet(), {'i1', 'i2'});
  });

  test('unpaid / overdue list filters skip drafts; "all" keeps them',
      () async {
    final p = await addProduct();
    await InvoiceService.insertInvoice(doc('i1', 'Invoice', p));
    await InvoiceService.insertInvoice(doc('d1', 'Invoice', p)..isDraft = true);
    Future<List<String>> ids(InvoiceListFilter f) async =>
        (await InvoiceService.getInvoicesPaginated(
                filterType: 'Invoice', filter: f))
            .map((i) => i.id)
            .toList();

    expect(await ids(const InvoiceListFilter(paymentStatus: 'unpaid')),
        ['i1']);
    expect(await ids(const InvoiceListFilter(dueDate: 'overdue')), ['i1']);
    expect((await ids(const InvoiceListFilter())).toSet(), {'i1', 'd1'});
  });

  test('"Declined" chip shows only declined; "Hide declined" drops them',
      () async {
    await seedActiveAndDeclined();
    Future<List<String>> ids(InvoiceListFilter f) async =>
        (await InvoiceService.getInvoicesPaginated(
                filterType: 'Invoice', filter: f))
            .map((i) => i.id)
            .toList();

    const declinedOnly = InvoiceListFilter(paymentStatus: 'declined');
    expect(await ids(declinedOnly), ['i2']);
    expect(
        await InvoiceService.getInvoiceCount(
            filterType: 'Invoice', filter: declinedOnly),
        1);
    expect(await ids(const InvoiceListFilter(hideDeclined: true)), ['i1']);
    // Chip combined with a balance filter still returns the declined invoice.
    expect(
        await ids(const InvoiceListFilter(
            paymentStatus: 'declined', hidePaid: true)),
        ['i2']);
    // Chip wins over the hide switch.
    expect(
        await ids(const InvoiceListFilter(
            paymentStatus: 'declined', hideDeclined: true)),
        ['i2']);
  });

  // DB work is real I/O — let it finish outside the fake clock.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(
          () => Future.delayed(const Duration(milliseconds: 50)));
      await tester.pump();
    }
  }

  // Invoice list screen (wide layout); seeds the active + declined pair
  // unless [seed] is given.
  Future<void> pumpInvoiceList(WidgetTester tester,
      {Future<void> Function()? seed, String filterType = 'Invoice'}) async {
    await tester.runAsync(seed ?? seedActiveAndDeclined);
    tester.view.physicalSize = const Size(1800, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: InvoiceManagementScreenV2(
            filterType: filterType,
            onEditInvoice: (_) {},
            onCloneInvoice: (_, __) {},
            user: User(
                id: 'u1', username: 'admin', password: '', userType: 'admin'),
          ),
        ),
      ),
    ));
    await settle(tester);
  }

  testWidgets('bulk Mark Paid skips declined invoices', (tester) async {
    await pumpInvoiceList(tester);
    await tester.tap(find.byType(Checkbox).first); // select all on page
    await tester.pump();
    await tester.tap(find.text('Mark Paid'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ElevatedButton, 'Mark as Paid'));
    await tester.pump();
    await settle(tester);

    await tester.runAsync(() async {
      expect(await PaymentService.getPaymentsForInvoice('i1'), hasLength(1));
      expect(await PaymentService.getPaymentsForInvoice('i2'), isEmpty);
    });
  });

  // Header checkbox + one per row.
  int rowCount() => find.byType(Checkbox).evaluate().length - 1;

  Future<void> applyFilter(WidgetTester tester,
      {String? chip, bool hideDeclined = false}) async {
    await tester.tap(find.text('Filter'));
    await tester.pumpAndSettle();
    if (chip != null) {
      await tester.tap(find.widgetWithText(ChoiceChip, chip));
    }
    if (hideDeclined) {
      await tester.tap(find.text('Hide declined invoices'));
    }
    await tester.pump();
    await tester.tap(find.text('Apply'));
    await tester.pump(); // starts the dialog's close animation
    await tester.pump(const Duration(milliseconds: 500));
    await settle(tester);
  }

  testWidgets('filter dialog: Declined chip shows only declined',
      (tester) async {
    await pumpInvoiceList(tester);
    expect(rowCount(), 2);
    await applyFilter(tester, chip: 'Declined');
    expect(rowCount(), 1);
    expect(find.text('Declined'), findsOneWidget); // the row's status pill
  });

  testWidgets('filter dialog: Hide declined switch drops declined',
      (tester) async {
    await pumpInvoiceList(tester);
    await applyFilter(tester, hideDeclined: true);
    expect(rowCount(), 1);
    expect(find.text('Declined'), findsNothing);
  });

  // One unpaid-then-fully-paid invoice i1.
  Future<void> seedPaidInvoice() async {
    final p = await addProduct();
    await InvoiceService.insertInvoice(doc('i1', 'Invoice', p));
    await PaymentService.addPayment(
      invoice: (await InvoiceService.getInvoiceById('i1'))!,
      amountPaid: 300,
      datePaid: DateTime.now(),
    );
  }

  testWidgets('decline is blocked on an invoice with payments',
      (tester) async {
    await pumpInvoiceList(tester, seed: seedPaidInvoice);
    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel / Void'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.textContaining('has payments recorded'), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing); // no confirm dialog
    await tester.runAsync(() async {
      expect((await InvoiceService.getInvoiceById('i1'))!.status, isNull);
    });
  });

  testWidgets('Cancel / Void a receipt without returning stock',
      (tester) async {
    await pumpInvoiceList(tester, filterType: 'Receipt', seed: () async {
      final p = await addProduct();
      await InvoiceService.insertInvoice(doc('r1', 'Receipt', p));
    });
    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel / Void'));
    await tester.pump();
    await settle(tester); // notes lookup is real I/O
    expect(find.text('Return all items to stock'), findsOneWidget);
    await tester.tap(find.text('Return all items to stock')); // untick
    await tester.pump();
    await tester.tap(find.widgetWithText(ElevatedButton, 'Cancel / Void'));
    await tester.pump();
    await settle(tester);

    await tester.runAsync(() async {
      expect((await InvoiceService.getInvoiceById('r1'))!.status, 'declined');
      expect(await stockOf('p1'), 7);
    });
    expect(find.text('Declined'), findsOneWidget); // receipt row pill
  });

  testWidgets('invoice list shows amounts in the Number format', (tester) async {
    AmountFormat.style = AmountSeparator.indian;
    addTearDown(() => AmountFormat.style = AmountSeparator.none);
    await pumpInvoiceList(tester, seed: () async {
      // Display seed only (a 12,345-unit total for the number format) —
      // unlimited stock so the M5 floor doesn't refuse a formatting fixture.
      final p = await addProduct(unlimited: true);
      await InvoiceService.insertInvoice(Invoice(
        id: 'big',
        customer: customer,
        items: [InvoiceItem(product: p, quantity: 12345, unitPrice: 100)],
        date: DateTime(2026, 1, 1),
        type: 'Invoice',
      ));
    });
    // 12345 × 100 = 12,34,500.00 (total and outstanding).
    expect(find.textContaining('12,34,500.00'), findsWidgets);
    expect(find.textContaining('1234500.00'), findsNothing);
  });

  testWidgets('declined invoice with payments opens read-only history',
      (tester) async {
    // Declined while it had payments (data from before the block existed).
    await pumpInvoiceList(tester, seed: () async {
      await seedPaidInvoice();
      await InvoiceService.setInvoiceStatus('i1', 'declined');
    });
    await tester.tap(find.byTooltip('Payment History'));
    await tester.pump();
    await settle(tester);

    expect(find.text('Payment History'), findsWidgets);
    expect(find.text('Record Payment'), findsNothing);
    expect(find.byIcon(Icons.delete_outline), findsNothing);
    expect(
        find.descendant(
            of: find.byType(Dialog), matching: find.byIcon(Icons.download_outlined)),
        findsOneWidget); // receipt download still available
  });
}

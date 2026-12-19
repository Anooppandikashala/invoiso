// Collections report + Revenue "Collected" (PaymentCollectionBadDebtPlan.md
// A1): money received counts on the day it's received, whatever the bill's
// date. Real in-memory sqflite_common_ffi DB, like return_service_test.
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/payment_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/database/report_service.dart';
import 'package:invoiso/database/return_service.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_registry_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_attachment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_return_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/services/backend_services.dart';

final _customer = Customer(
  id: 'c1',
  name: 'Ramesh Stores',
  email: '',
  phone: '',
  address: '',
  gstin: '',
);

late Product _product;

/// Saves a bill worth [price] dated [date] and returns it loaded.
Future<Invoice> _bill(
  String id,
  DateTime date, {
  double price = 1500,
  String type = 'Invoice',
  String currency = 'INR',
}) async {
  await InvoiceService.insertInvoice(Invoice(
    id: id,
    invoiceNumber: id,
    customer: _customer,
    items: [InvoiceItem(product: _product, quantity: price)], // price 1 × qty
    date: date,
    type: type,
    taxMode: TaxMode.perItem,
    currencyCode: currency,
  ));
  return (await InvoiceService.getInvoiceById(id))!;
}

Future<void> _pay(Invoice inv, double amount, DateTime date,
        {String method = 'Cash'}) =>
    PaymentService.addPayment(
        invoice: inv, amountPaid: amount, datePaid: date, paymentMethod: method);

void main() {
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
  });

  late Database db;

  setUp(() async {
    db = await databaseFactory.openDatabase(
      inMemoryDatabasePath,
      options: OpenDatabaseOptions(
        version: DatabaseHelper().dbVersion,
        onCreate: (d, v) => DatabaseHelper().createDbForTest(d, v),
      ),
    );
    DatabaseHelper.setTestDatabase(db);
    _product = Product(
      id: 'p1',
      name: 'Widget',
      description: '',
      price: 1,
      stock: 0,
      hsncode: '',
      tax_rate: 0,
      unlimitedStock: true,
    );
    await ProductService.insertProduct(_product);
  });

  tearDown(() async {
    DatabaseHelper.setTestDatabase(null);
    await db.close();
  });

  final yesterday = DateTime(2026, 12, 6);
  final today = DateTime(2026, 12, 7);

  test('payment counts on the day received, not the bill day (email case)',
      () async {
    final inv = await _bill('i1', yesterday); // 1500
    await _pay(inv, 1000, yesterday);
    await _pay((await InvoiceService.getInvoiceById('i1'))!, 500, today,
        method: 'UPI');

    final t = await ReportService.getCollections(today, today, currencyCode: 'INR');
    expect(t.received, 500);
    expect(t.payments.single.method, 'UPI');
    expect(t.payments.single.isEarlierBill, isTrue);
    expect(t.days.single.date, '2026-12-07');

    final y = await ReportService.getCollections(yesterday, yesterday, currencyCode: 'INR');
    expect(y.received, 1000);
    expect(y.payments.single.isEarlierBill, isFalse);

    // KPI for "today" has no bill dated today but still shows the ₹500.
    expect((await ReportService.getRevenueSummary(today, today, currencyCode: 'INR')).collected,
        500);
    expect(
        (await ReportService.getRevenueSummary(yesterday, yesterday, currencyCode: 'INR')).collected,
        1000);
  });

  test('payment on the first day of the range is counted', () async {
    final inv = await _bill('i1', DateTime(2026, 11, 20));
    await _pay(inv, 700, DateTime(2026, 12, 1));

    final dec = DateTime(2026, 12, 1);
    final decEnd = DateTime(2026, 12, 31);
    expect((await ReportService.getCollections(dec, decEnd, currencyCode: 'INR')).received, 700);
    final trend = await ReportService.getMonthlyRevenueTrend(dec, decEnd, currencyCode: 'INR');
    expect(trend.single.month, '2026-12');
    expect(trend.single.collected, 700);
  });

  test('credit-note settlement is not cash and is not taken off other cash',
      () async {
    // Old bug: Nov bill settled by a Dec credit note was subtracted from
    // December's Collected while its cash wasn't counted there → 0.
    final inv = await _bill('i1', DateTime(2026, 11, 28), price: 1000);
    await _pay(inv, 400, DateTime(2026, 12, 3));
    final loaded = (await InvoiceService.getInvoiceById('i1'))!;
    await ReturnService.createCreditNote(
      creditNote: Invoice(
        id: 'cn1',
        invoiceNumber: 'CN-1',
        customer: _customer,
        items: [
          InvoiceItem(
              product: loaded.items.first.product,
              quantity: 600, // 600 of the 1000
              restocked: false),
        ],
        date: DateTime(2026, 12, 2),
        type: 'Credit Note',
        taxMode: TaxMode.perItem,
        originalInvoiceId: 'i1',
        originalInvoiceNumber: 'i1',
        originalInvoiceDate: loaded.date,
        returnReason: 'Damaged',
        creditSettlement: CreditSettlement.reduceInvoice,
      ),
      originalInvoice: loaded,
    );

    final from = DateTime(2026, 12, 1), to = DateTime(2026, 12, 7);
    final c = await ReportService.getCollections(from, to, currencyCode: 'INR');
    expect(c.received, 400);
    expect(c.payments.any((p) => p.method == 'Credit Note'), isFalse);
    expect((await ReportService.getRevenueSummary(from, to, currencyCode: 'INR')).collected, 400);
  });

  test('customer-credit settlement in a later month is not counted as cash',
      () async {
    // Old bug: a Dec bill settled by customer credit in Jan showed as Dec cash.
    final inv = await _bill('i1', DateTime(2026, 12, 5), price: 800);
    await _pay(inv, 800, DateTime(2027, 1, 3), method: 'Customer Credit');

    final dec = await ReportService.getRevenueSummary(
        DateTime(2026, 12, 1), DateTime(2026, 12, 31),
        currencyCode: 'INR');
    expect(dec.collected, 0);
    expect(dec.billed, 800);
    final jan = await ReportService.getCollections(
        DateTime(2027, 1, 1), DateTime(2027, 1, 31),
        currencyCode: 'INR');
    expect(jan.payments, isEmpty);
  });

  test('refund reduces net on the day it is paid out', () async {
    final inv = await _bill('i1', yesterday, price: 1000);
    await _pay(inv, 1000, yesterday);
    final loaded = (await InvoiceService.getInvoiceById('i1'))!;
    await ReturnService.createCreditNote(
      creditNote: Invoice(
        id: 'cn1',
        invoiceNumber: 'CN-1',
        customer: _customer,
        items: [
          InvoiceItem(
              product: loaded.items.first.product,
              quantity: 200,
              restocked: false),
        ],
        date: today,
        type: 'Credit Note',
        taxMode: TaxMode.perItem,
        originalInvoiceId: 'i1',
        originalInvoiceNumber: 'i1',
        originalInvoiceDate: loaded.date,
        returnReason: 'Damaged',
        creditSettlement: CreditSettlement.refund,
      ),
      originalInvoice: loaded,
      immediateRefund: (amount: 200, method: 'Cash', date: today, notes: null),
    );

    final c = await ReportService.getCollections(yesterday, today, currencyCode: 'INR');
    expect(c.received, 1000);
    expect(c.refunds, 200);
    expect(c.net, 800);
    final byDay = {for (final d in c.days) d.date: d};
    expect(byDay['2026-12-06']!.net, 1000);
    expect(byDay['2026-12-07']!.received, 0);
    expect(byDay['2026-12-07']!.net, -200);
  });

  test('deleted and declined bills are left out; debit notes count',
      () async {
    final a = await _bill('i1', yesterday, price: 100);
    final b = await _bill('i2', yesterday, price: 200);
    final c = await _bill('i3', yesterday, price: 300);
    final dn = await _bill('d1', yesterday, price: 50, type: 'Debit Note');
    await _pay(a, 100, today);
    await _pay(b, 200, today);
    await _pay(c, 300, today);
    await _pay(dn, 50, today);
    await db.update('invoices', {'deleted_at': '2026-12-07T10:00:00.000'},
        where: 'id = ?', whereArgs: ['i2']);
    await db.update('invoices', {'status': 'declined'},
        where: 'id = ?', whereArgs: ['i3']);

    final col = await ReportService.getCollections(today, today, currencyCode: 'INR');
    expect(col.received, 150);
    expect(col.payments.map((p) => p.invoiceId).toSet(), {'i1', 'd1'});
  });

  test('currency filter keeps only that currency', () async {
    final inr = await _bill('i1', yesterday, price: 100);
    final usd = await _bill('i2', yesterday, price: 40, currency: 'USD');
    await _pay(inr, 100, today);
    await _pay(usd, 40, today);

    expect(
        (await ReportService.getCollections(today, today, currencyCode: 'USD'))
            .received,
        40);
    expect(
        (await ReportService.getCollections(today, today, currencyCode: 'INR'))
            .received,
        100);
  });

  test('KPI collected = monthly trend = Collections net for a month',
      () async {
    final nov = await _bill('i1', DateTime(2026, 11, 10), price: 1000);
    await _pay(nov, 300, DateTime(2026, 11, 10));
    await _pay((await InvoiceService.getInvoiceById('i1'))!, 700,
        DateTime(2026, 12, 1),
        method: 'Bank Transfer');
    final dec = await _bill('i2', DateTime(2026, 12, 15), price: 500);
    await _pay(dec, 200, DateTime(2026, 12, 31));
    await _pay((await InvoiceService.getInvoiceById('i2'))!, 100,
        DateTime(2026, 12, 20),
        method: 'Customer Credit');

    final from = DateTime(2026, 12, 1), to = DateTime(2026, 12, 31);
    final c = await ReportService.getCollections(from, to, currencyCode: 'INR');
    final kpi = await ReportService.getRevenueSummary(from, to, currencyCode: 'INR');
    final trend = await ReportService.getMonthlyRevenueTrend(from, to, currencyCode: 'INR');
    expect(c.net, 900);
    expect(kpi.collected, c.net);
    expect(trend.single.collected, c.net);
    expect(c.byMethod, {'Bank Transfer': 700, 'Cash': 200});
  });

  test('each day splits received by method, Card included', () async {
    final a = await _bill('i1', yesterday, price: 1000);
    await _pay(a, 400, yesterday);
    await _pay((await InvoiceService.getInvoiceById('i1'))!, 300, yesterday,
        method: 'Card');
    await _pay((await InvoiceService.getInvoiceById('i1'))!, 200, today,
        method: 'UPI');
    await _pay((await InvoiceService.getInvoiceById('i1'))!, 100, today,
        method: 'Card');

    final byDay = {
      for (final d in (await ReportService.getCollections(yesterday, today, currencyCode: 'INR')).days)
        d.date: d.byMethod
    };
    expect(byDay['2026-12-06'], {'Cash': 400, 'Card': 300});
    expect(byDay['2026-12-07'], {'UPI': 200, 'Card': 100});
  });
}

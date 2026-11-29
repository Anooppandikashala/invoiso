// M10: reports are strictly per-currency. Every money aggregation in
// ReportService takes a required currencyCode and filters on it, so a
// report can never add INR and USD together as raw numbers. These tests
// seed mixed INR + USD invoices and assert each scoped total contains
// only its own currency's rows — and that the two scoped totals are
// reported separately, never combined by the service.
//
// Exercises ReportService against a real in-memory sqflite_common_ffi DB
// (via DatabaseHelper.setTestDatabase) — no device, no path_provider.
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/database/report_service.dart';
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

Customer _cust(String id, String name) => Customer(
      id: id,
      name: name,
      email: '',
      phone: '',
      address: '',
      gstin: '',
    );

Product _prod(String id, double price) => Product(
      id: id,
      name: 'Widget $id',
      description: '',
      price: price,
      stock: 50,
      hsncode: '',
      tax_rate: 0,
      unlimitedStock: false,
    );

Future<void> _seedInvoice({
  required String id,
  required String number,
  required Customer customer,
  required Product product,
  required double qty,
  required String currencyCode,
  required String currencySymbol,
}) async {
  await ProductService.insertProduct(product);
  final inv = Invoice(
    id: id,
    invoiceNumber: number,
    customer: customer,
    items: [InvoiceItem(product: product, quantity: qty)],
    date: DateTime(2026, 3, 1),
    type: 'Invoice',
    taxMode: TaxMode.perItem,
    currencyCode: currencyCode,
    currencySymbol: currencySymbol,
  );
  await InvoiceService.insertInvoice(inv);
}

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
    // INR invoice: 10 x 100 = 1000. USD invoice: 1 x 100 = 100.
    // A mixed total would read 1100 in either currency — the bug M10 fixes.
    await _seedInvoice(
      id: 'i-inr',
      number: '00000001',
      customer: _cust('c1', 'Ramesh Stores'),
      product: _prod('p1', 100),
      qty: 10,
      currencyCode: 'INR',
      currencySymbol: '₹',
    );
    await _seedInvoice(
      id: 'i-usd',
      number: '00000002',
      customer: _cust('c2', 'Acme Corp'),
      product: _prod('p2', 100),
      qty: 1,
      currencyCode: 'USD',
      currencySymbol: '\$',
    );
  });

  tearDown(() async {
    DatabaseHelper.setTestDatabase(null);
    await db.close();
  });

  final from = DateTime(2026, 1, 1);
  final to = DateTime(2026, 12, 31);

  test('revenue summary is scoped per currency, never mixed', () async {
    final inr = await ReportService.getRevenueSummary(from, to,
        currencyCode: 'INR');
    final usd = await ReportService.getRevenueSummary(from, to,
        currencyCode: 'USD');
    expect(inr.billed, closeTo(1000, 0.001));
    expect(inr.outstanding, closeTo(1000, 0.001));
    expect(usd.billed, closeTo(100, 0.001));
    expect(usd.outstanding, closeTo(100, 0.001));
    // The service never produces the mixed 1100 total: each scoped total
    // is its own currency only, so the caller must add them knowingly.
    expect(inr.billed + usd.billed, closeTo(1100, 0.001));
    expect(inr.billed, isNot(closeTo(1100, 0.001)));
  });

  test('aged receivables and outstanding-by-customer are per currency',
      () async {
    final inrAged = await ReportService.getAgedReceivables(
        currencyCode: 'INR');
    expect(inrAged, hasLength(1));
    expect(inrAged.first.customerName, 'Ramesh Stores');
    expect(inrAged.first.outstanding, closeTo(1000, 0.001));

    final usdAged = await ReportService.getAgedReceivables(
        currencyCode: 'USD');
    expect(usdAged, hasLength(1));
    expect(usdAged.first.customerName, 'Acme Corp');

    final inrOut = await ReportService.getOutstandingByCustomer(
        currencyCode: 'INR');
    // Keyed by customer id.
    expect(inrOut.keys, ['c1']);
    expect(inrOut['c1'], closeTo(1000, 0.001));

    final usdOut = await ReportService.getOutstandingByCustomer(
        currencyCode: 'USD');
    expect(usdOut.keys, ['c2']);
    expect(usdOut['c2'], closeTo(100, 0.001));
  });

  test('top customers and monthly trend are per currency', () async {
    final inrTop = await ReportService.getTopCustomers(from, to,
        currencyCode: 'INR');
    expect(inrTop.map((c) => c.name), ['Ramesh Stores']);
    expect(inrTop.first.billed, closeTo(1000, 0.001));

    final usdTop = await ReportService.getTopCustomers(from, to,
        currencyCode: 'USD');
    expect(usdTop.map((c) => c.name), ['Acme Corp']);
    expect(usdTop.first.billed, closeTo(100, 0.001));

    final inrTrend = await ReportService.getMonthlyRevenueTrend(from, to,
        currencyCode: 'INR');
    // MonthlyPoint.month is 'yyyy-MM'.
    final marchInr =
        inrTrend.firstWhere((p) => p.month == '2026-03');
    expect(marchInr.billed, closeTo(1000, 0.001));

    final usdTrend = await ReportService.getMonthlyRevenueTrend(from, to,
        currencyCode: 'USD');
    final marchUsd =
        usdTrend.firstWhere((p) => p.month == '2026-03');
    expect(marchUsd.billed, closeTo(100, 0.001));
  });

  test('invoice status list is per currency', () async {
    final inr = await ReportService.getInvoiceStatusList(
      from,
      to,
      currencyCode: 'INR',
    );
    expect(inr, hasLength(1));
    expect(inr.first.id, 'i-inr');

    final usd = await ReportService.getInvoiceStatusList(
      from,
      to,
      currencyCode: 'USD',
    );
    expect(usd, hasLength(1));
    expect(usd.first.id, 'i-usd');
  });

  test('customer statements are per currency', () async {
    final inr = await ReportService.getCustomerStatements(
      'c1',
      from,
      to,
      currencyCode: 'INR',
    );
    expect(inr, hasLength(1));
    expect(inr.first.currencyCode, 'INR');
    expect(inr.first.closingBalance, closeTo(1000, 0.001));

    final usd = await ReportService.getCustomerStatements(
      'c2',
      from,
      to,
      currencyCode: 'USD',
    );
    expect(usd, hasLength(1));
    expect(usd.first.currencyCode, 'USD');
    expect(usd.first.closingBalance, closeTo(100, 0.001));

    // The USD customer has no INR statement and vice versa.
    final empty = await ReportService.getCustomerStatements(
      'c2',
      from,
      to,
      currencyCode: 'INR',
    );
    expect(empty, isEmpty);
  });
}

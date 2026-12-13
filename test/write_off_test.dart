// Bad-debt write-off (PaymentCollectionBadDebtPlan.md B1): a "Bad Debt"
// payment row closes the balance but is never counted as money received.
// Real in-memory sqflite_common_ffi DB, like collections_report_test.
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/payment_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/database/report_service.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_registry_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_attachment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_return_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/services/backend_services.dart';
import 'package:invoiso/utils/app_date.dart';

final _admin = User(id: 'admin-1', username: 'admin', password: '', userType: 'admin');

final _customer = Customer(
  id: 'c1',
  name: 'Ramesh Stores',
  email: '',
  phone: '',
  address: '',
  gstin: '',
);

final _product = Product(
  id: 'p1',
  name: 'Widget',
  description: '',
  price: 1,
  stock: 0,
  hsncode: '',
  tax_rate: 0,
  unlimitedStock: true,
);

Future<Invoice> _load(String id) async =>
    (await InvoiceService.getInvoiceById(id))!;

/// ₹[total] bill dated [date] (price 1 × qty).
Future<Invoice> _bill(String id, DateTime date,
    {double total = 300, bool draft = false}) async {
  await InvoiceService.insertInvoice(Invoice(
    id: id,
    invoiceNumber: id,
    customer: _customer,
    items: [InvoiceItem(product: _product, quantity: total)],
    date: date,
    type: 'Invoice',
    taxMode: TaxMode.perItem,
    isDraft: draft,
  ));
  return _load(id);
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
    await ProductService.insertProduct(_product);
  });

  tearDown(() async {
    DatabaseHelper.setTestDatabase(null);
    await db.close();
  });

  final now = DateTime.now();
  final billDay = DateTime(now.year, now.month, now.day)
      .subtract(const Duration(days: 3));
  final today = DateTime(now.year, now.month, now.day);
  final from = billDay.subtract(const Duration(days: 1));

  /// The email case: ₹300 bill, ₹200 paid, ₹100 written off today.
  Future<Invoice> seedWrittenOff() async {
    await PaymentService.addPayment(
        invoice: await _bill('i1', billDay),
        amountPaid: 200,
        datePaid: billDay,
        paymentMethod: 'Cash');
    await PaymentService.writeOff(
        invoice: await _load('i1'),
        date: today,
        reason: 'Customer moved away',
        actingUser: _admin);
    return _load('i1');
  }

  test('write-off closes the balance; paid stays the money received',
      () async {
    final inv = await seedWrittenOff();
    expect(inv.amountPaid, 200);
    expect(inv.writtenOff, 100);
    expect(inv.isWrittenOff, isTrue);
    expect(inv.outstandingBalance, 0);
    expect(inv.paymentStatus, PaymentStatus.paid);
    final row = inv.payments.singleWhere((p) => p.isWriteOff);
    expect(row.paymentMethod, badDebtPaymentMethod);
    expect(row.notes, 'Customer moved away');
  });

  test('write-off is not money received in any collected figure', () async {
    await seedWrittenOff();

    final c = await ReportService.getCollections(from, today, currencyCode: 'INR');
    expect(c.received, 200);
    expect(c.payments.any((p) => p.method == badDebtPaymentMethod), isFalse);

    final kpi = await ReportService.getRevenueSummary(from, today, currencyCode: 'INR');
    expect(kpi.collected, 200);
    expect(kpi.billed, 300);
    expect(kpi.outstanding, 0);

    final trend = await ReportService.getMonthlyRevenueTrend(from, today, currencyCode: 'INR');
    expect(trend.fold<double>(0, (a, p) => a + p.collected), 200);

    final top = await ReportService.getTopCustomers(from, today, currencyCode: 'INR');
    expect(top.single.collected, 200);
    expect(top.single.outstanding, 0);

    final status = await ReportService.getInvoiceStatusList(from, today, currencyCode: 'INR');
    expect(status.single.paid, 200);
    expect(status.single.outstanding, 0);

    final dash = await InvoiceService.getDashboardFinancials(currencyCode: 'INR');
    expect(dash.revenue, 200);
    expect(dash.outstanding, 0);
    final monthly = await InvoiceService.getMonthlyRevenue(currencyCode: 'INR');
    expect(monthly.fold<double>(0, (a, m) => a + (m['revenue'] as double)),
        200);
    final dashTop = await InvoiceService.getTopCustomers(currencyCode: 'INR');
    expect(dashTop.single['total_paid'], 200);
  });

  test('written-off invoice leaves receivables', () async {
    await seedWrittenOff();
    expect(await ReportService.getAgedReceivables(currencyCode: 'INR'), isEmpty);
    expect(await ReportService.getOutstandingByCustomer(currencyCode: 'INR'), isEmpty);
    final breakdown = await ReportService.getPaymentStatusBreakdown(from, today, currencyCode: 'INR');
    expect(breakdown.paid, 1);
    expect(breakdown.partial, 0);
  });

  test('customer statement shows a Written off line; closing balance 0',
      () async {
    await seedWrittenOff();
    final key = (await ReportService.getStatementCustomers(currencyCode: 'INR')).single.key;
    final s = (await ReportService.getCustomerStatements(key, from, today, currencyCode: 'INR'))
        .single;
    expect(s.paid, 200);
    expect(s.closingBalance, 0);
    final line = s.lines.singleWhere((l) => l.type == 'Written off');
    expect(line.credit, 100);
    expect(line.description, contains('Customer moved away'));
  });

  test('cancel write-off restores the balance; payment then allowed',
      () async {
    final inv = await seedWrittenOff();
    await PaymentService.deletePayment(
        inv.payments.singleWhere((p) => p.isWriteOff).id,
        actingUser: _admin);
    var back = await _load('i1');
    expect(back.outstandingBalance, 100);
    expect(back.isWrittenOff, isFalse);
    await PaymentService.addPayment(
        invoice: back, amountPaid: 100, datePaid: today, paymentMethod: 'UPI');
    back = await _load('i1');
    expect(back.amountPaid, 300);
    expect(back.outstandingBalance, 0);
  });

  test('Written Off report: by write-off date, with bill total and paid',
      () async {
    await seedWrittenOff(); // ₹300 bill (3 days ago), ₹200 paid, ₹100 today
    final w = await ReportService.getWriteOffs(today, today, currencyCode: 'INR');
    expect(w.single.invoiceId, 'i1');
    expect(w.single.date, AppDate.dateKey(today));
    expect(w.single.invoiceDate, AppDate.dateKey(billDay));
    expect(w.single.total, 300);
    expect(w.single.paid, 200);
    expect(w.single.writtenOff, 100);
    expect(w.single.reason, 'Customer moved away');
    // Bill date in range but write-off not → not listed.
    expect(await ReportService.getWriteOffs(billDay, billDay, currencyCode: 'INR'), isEmpty);
    expect(await ReportService.getWriteOffs(today, today, currencyCode: 'USD'),
        isEmpty);
  });

  test('Written Off report: cancelled and deleted write-offs drop out',
      () async {
    final inv = await seedWrittenOff();
    await _bill('i2', billDay, total: 50);
    await PaymentService.writeOff(
        invoice: await _load('i2'), date: today, actingUser: _admin);
    expect((await ReportService.getWriteOffs(from, today, currencyCode: 'INR')).length, 2);

    await PaymentService.deletePayment(
        inv.payments.singleWhere((p) => p.isWriteOff).id,
        actingUser: _admin);
    await db.update('invoices', {'deleted_at': '2026-12-07T10:00:00.000'},
        where: 'id = ?', whereArgs: ['i2']);
    expect(await ReportService.getWriteOffs(from, today, currencyCode: 'INR'), isEmpty);
  });

  test('previous balance due on a new bill leaves written-off amounts out',
      () async {
    await seedWrittenOff(); // ₹100 of i1 written off
    Future<double> prev() => InvoiceService.getPreviousBalanceDueForCustomer(
        customerId: 'c1', currencyCode: 'INR', asOfDate: today);
    expect(await prev(), 0);
    await _bill('i2', billDay, total: 40); // a real unpaid bill still counts
    expect(await prev(), 40);
  });

  test('refused on a fully paid, declined or draft invoice', () async {
    final paid = await _bill('i1', billDay);
    await PaymentService.addPayment(
        invoice: paid, amountPaid: 300, datePaid: billDay);
    await expectLater(
        () async => PaymentService.writeOff(
            invoice: await _load('i1'), date: today, actingUser: _admin),
        throwsStateError);

    await _bill('i2', billDay);
    await db.update('invoices', {'status': 'declined'},
        where: 'id = ?', whereArgs: ['i2']);
    await expectLater(
        () async => PaymentService.writeOff(
            invoice: await _load('i2'), date: today, actingUser: _admin),
        throwsStateError);

    final draft = await _bill('i3', billDay, draft: true);
    await expectLater(() => PaymentService.writeOff(
            invoice: draft, date: today, actingUser: _admin),
        throwsStateError);
  });
}

// M10 follow-up (dashboard scope): the dashboard aggregations must be
// strictly per-currency, like the reports after M10. Mixed INR + USD
// dashboard data must never produce a combined total; per-currency
// figures must be exact.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/payment_service.dart';
import 'package:invoiso/database/product_service.dart';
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
    tmp = Directory.systemTemp.createTempSync('invoiso_dashboard_currency');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
  });

  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });

  var dbCounter = 0;
  setUp(() async {
    await DatabaseHelper().switchToFile('dashboard_currency_${dbCounter++}.db');
  });

  Customer customer(String id, String name) => Customer(
        id: id,
        name: name,
        email: '',
        phone: '',
        address: '',
        gstin: '',
      );

  // INR invoice: 3 x Widget @ 100 = 300, pays 100 -> outstanding 200.
  // USD invoice: 2 x Gadget @ 50 = 100, pays 40 -> outstanding 60.
  // A mixed-currency sum would read revenue 140 / outstanding 260.
  Future<void> seedMixed() async {
    final widget = Product(
        id: 'p1', name: 'Widget', description: '', price: 100,
        stock: 100, hsncode: '', tax_rate: 0);
    final gadget = Product(
        id: 'p2', name: 'Gadget', description: '', price: 50,
        stock: 100, hsncode: '', tax_rate: 0);
    await ProductService.insertProduct(widget);
    await ProductService.insertProduct(gadget);

    await InvoiceService.insertInvoice(Invoice(
      id: 'i-inr',
      customer: customer('c1', 'Priya'),
      items: [InvoiceItem(product: widget, quantity: 3)],
      date: DateTime(2026, 1, 1),
      dueDate: DateTime(2026, 1, 15),
      type: 'Invoice',
      currencyCode: 'INR',
      currencySymbol: '₹',
    ));
    await InvoiceService.insertInvoice(Invoice(
      id: 'i-usd',
      customer: customer('c2', 'Sam'),
      items: [InvoiceItem(product: gadget, quantity: 2)],
      date: DateTime(2026, 1, 1),
      dueDate: DateTime(2026, 1, 15),
      type: 'Invoice',
      currencyCode: 'USD',
      currencySymbol: '\$',
    ));
    await PaymentService.addPayment(
      invoice: (await InvoiceService.getInvoiceById('i-inr'))!,
      amountPaid: 100,
      datePaid: DateTime.now(),
    );
    await PaymentService.addPayment(
      invoice: (await InvoiceService.getInvoiceById('i-usd'))!,
      amountPaid: 40,
      datePaid: DateTime.now(),
    );
  }

  double monthlyTotal(List<Map<String, dynamic>> rows) =>
      rows.fold<double>(0, (s, m) => s + (m['revenue'] as double));

  test('financials are per-currency, never a combined total', () async {
    await seedMixed();
    final inr = await InvoiceService.getDashboardFinancials(currencyCode: 'INR');
    expect(inr.revenue, 100.0);
    expect(inr.outstanding, 200.0);
    final usd = await InvoiceService.getDashboardFinancials(currencyCode: 'USD');
    expect(usd.revenue, 40.0);
    expect(usd.outstanding, 60.0);
    // No combined total exists anywhere: 100 != 140 and 40 != 140.
    expect(inr.revenue + usd.revenue, 140.0);
  });

  test('invoice count is a count, not money — it spans currencies', () async {
    await seedMixed();
    final inr = await InvoiceService.getDashboardFinancials(currencyCode: 'INR');
    expect(inr.count, 2);
  });

  test('monthly revenue is per-currency', () async {
    await seedMixed();
    expect(
        monthlyTotal(
            await InvoiceService.getMonthlyRevenue(currencyCode: 'INR')),
        100.0);
    expect(
        monthlyTotal(
            await InvoiceService.getMonthlyRevenue(currencyCode: 'USD')),
        40.0);
  });

  test('top customers are per-currency', () async {
    await seedMixed();
    final inrTop =
        (await InvoiceService.getTopCustomers(currencyCode: 'INR')).single;
    expect(inrTop['customer_name'], 'Priya');
    expect(inrTop['total_paid'], 100.0);
    final usdTop =
        (await InvoiceService.getTopCustomers(currencyCode: 'USD')).single;
    expect(usdTop['customer_name'], 'Sam');
    expect(usdTop['total_paid'], 40.0);
  });

  test('top products are per-currency', () async {
    await seedMixed();
    final inrTop =
        (await InvoiceService.getTopProducts(currencyCode: 'INR')).single;
    expect(inrTop['product_name'], 'Widget');
    expect(inrTop['total_qty'], 3.0);
    final usdTop =
        (await InvoiceService.getTopProducts(currencyCode: 'USD')).single;
    expect(usdTop['product_name'], 'Gadget');
    expect(usdTop['total_qty'], 2.0);
  });

  test('legacy rows with NULL currency count toward every currency', () async {
    await seedMixed();
    final db = await DatabaseHelper().database;
    await db.rawUpdate(
        'UPDATE invoices SET currency_code = NULL WHERE id = ?', ['i-inr']);
    // The NULL-currency INR invoice (paid 100, outstanding 200) now counts
    // in the USD scope too, while the INR scope is unchanged.
    final inr = await InvoiceService.getDashboardFinancials(currencyCode: 'INR');
    expect(inr.revenue, 100.0);
    expect(inr.outstanding, 200.0);
    final usd = await InvoiceService.getDashboardFinancials(currencyCode: 'USD');
    expect(usd.revenue, 140.0);
    expect(usd.outstanding, 260.0);
  });
}

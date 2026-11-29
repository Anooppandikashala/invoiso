// L10: service-layer payment validation. Real PaymentService against an
// ffi sqflite file in a temp dir (same harness as invoice_status_test).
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

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_payval_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
  });

  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });

  // Fresh DB file per test so payments never leak between cases.
  var dbCounter = 0;
  setUp(() async {
    await DatabaseHelper().switchToFile('payval_test_${dbCounter++}.db');
  });

  final customer = Customer(
    id: 'c1',
    name: 'Test Customer',
    email: '',
    phone: '',
    address: '',
    gstin: '',
  );

  // Total 300 (3 × 100, no tax): outstanding starts at 300.
  Future<Invoice> seedInvoice(String id) async {
    final p = Product(
      id: 'p-$id',
      name: 'Widget',
      description: '',
      price: 100,
      stock: 100,
      hsncode: '',
      tax_rate: 0,
    );
    await ProductService.insertProduct(p);
    final inv = Invoice(
      id: id,
      customer: customer,
      items: [InvoiceItem(product: p, quantity: 3)],
      date: DateTime(2026, 1, 1),
      type: 'Invoice',
    );
    await InvoiceService.insertInvoice(inv);
    return (await InvoiceService.getInvoiceById(id))!;
  }

  Future<void> pay(Invoice inv, double amount) =>
      PaymentService.addPayment(
        invoice: inv,
        amountPaid: amount,
        datePaid: DateTime(2026, 1, 2),
      );

  test('addPayment with 0 or a negative amount throws and records nothing',
      () async {
    final inv = await seedInvoice('v1');
    for (final bad in [0.0, -50.0]) {
      await expectLater(pay(inv, bad), throwsStateError);
    }
    expect(await PaymentService.getTotalPaidForInvoice('v1'), 0);
    expect(await PaymentService.getPaymentsForInvoice('v1'), isEmpty);
  });

  test('addPayment above the outstanding balance throws', () async {
    final inv = await seedInvoice('v2');
    await pay(inv, 200);
    // 200 paid, 100 outstanding: 100.01 is over, 100 exactly is fine.
    await expectLater(pay(inv, 100.01), throwsStateError);
    await expectLater(pay(inv, 100000), throwsStateError);
    expect(await PaymentService.getTotalPaidForInvoice('v2'), 200);
    await pay(inv, 100);
    expect(await PaymentService.getTotalPaidForInvoice('v2'), 300);
  });

  test('a valid payment still succeeds', () async {
    final inv = await seedInvoice('v3');
    final saved = await PaymentService.addPayment(
      invoice: inv,
      amountPaid: 120,
      datePaid: DateTime(2026, 1, 2),
      paymentMethod: 'Cash',
    );
    expect(saved.amountPaid, 120);
    expect(saved.previouslyPaid, 0);
    expect(saved.balanceAfter, 180);
    expect(await PaymentService.getTotalPaidForInvoice('v3'), 120);
  });

  test('addPaymentBatch refuses an over-outstanding invoice', () async {
    final inv = await seedInvoice('v4');
    await pay(inv, 250); // 50 outstanding on the DB truth.
    // The model's outstanding is stale (it still says 300: the loaded
    // invoice predates the payment) — the batch must check the DB, not it.
    final stale = inv;
    await expectLater(
      PaymentService.addPaymentBatch(
        invoices: [stale],
        datePaid: DateTime(2026, 1, 3),
      ),
      throwsStateError,
    );
    expect(await PaymentService.getTotalPaidForInvoice('v4'), 250);

    // A fresh load pays the remaining 50 exactly.
    final fresh = (await InvoiceService.getInvoiceById('v4'))!;
    expect(
        await PaymentService.addPaymentBatch(
          invoices: [fresh],
          datePaid: DateTime(2026, 1, 3),
        ),
        1);
    expect(await PaymentService.getTotalPaidForInvoice('v4'), 300);
  });

  test('applyPaymentAcrossInvoices: negative and over-outstanding throw',
      () async {
    final a = await seedInvoice('v5a');
    final b = await seedInvoice('v5b');
    await expectLater(
      PaymentService.applyPaymentAcrossInvoices(
        allocations: [(invoice: a, amount: -10)],
        datePaid: DateTime(2026, 1, 2),
      ),
      throwsStateError,
    );
    await expectLater(
      PaymentService.applyPaymentAcrossInvoices(
        allocations: [(invoice: a, amount: 301)],
        datePaid: DateTime(2026, 1, 2),
      ),
      throwsStateError,
    );
    expect(await PaymentService.getTotalPaidForInvoice('v5a'), 0);

    // A valid split across both invoices persists, one row each.
    final saved = await PaymentService.applyPaymentAcrossInvoices(
      allocations: [(invoice: a, amount: 100), (invoice: b, amount: 300)],
      datePaid: DateTime(2026, 1, 2),
    );
    expect(saved, hasLength(2));
    expect(await PaymentService.getTotalPaidForInvoice('v5a'), 100);
    expect(await PaymentService.getTotalPaidForInvoice('v5b'), 300);
  });

  test('applyPaymentAcrossInvoices: a zero allocation stays a no-op skip',
      () async {
    final a = await seedInvoice('v6');
    final saved = await PaymentService.applyPaymentAcrossInvoices(
      allocations: [(invoice: a, amount: 0)],
      datePaid: DateTime(2026, 1, 2),
    );
    expect(saved, isEmpty);
    expect(await PaymentService.getTotalPaidForInvoice('v6'), 0);
  });
}

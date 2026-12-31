// Exercises ReturnService against a real in-memory sqflite_common_ffi DB
// (via DatabaseHelper.setTestDatabase) — no device, no path_provider.
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/payment_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/database/report_service.dart';
import 'package:invoiso/database/return_service.dart';
import 'package:invoiso/models/additional_cost.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/refund.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_attachment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_registry_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_return_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/services/backend_services.dart';
import 'package:invoiso/services/pdf/pdf_service.dart';
import 'package:invoiso/services/pdf/pdf_widgets.dart';

Customer _cust({String id = 'c1', String name = 'Ramesh Stores'}) => Customer(
      id: id,
      name: name,
      email: '',
      phone: '',
      address: '',
      gstin: '',
    );

Product _prod({
  String id = 'p1',
  double price = 100,
  int stock = 50,
  int taxRate = 0,
  bool unlimited = false,
}) =>
    Product(
      id: id,
      name: 'Widget $id',
      description: '',
      price: price,
      stock: stock,
      hsncode: '',
      tax_rate: taxRate.toDouble(),
      unlimitedStock: unlimited,
    );

InvoiceItem _item(Product p, double qty, {bool restocked = true}) =>
    InvoiceItem(product: p, quantity: qty, restocked: restocked);

Invoice _invoice({
  required String id,
  required String number,
  required Customer customer,
  required List<InvoiceItem> items,
  String type = 'Invoice',
  DateTime? date,
}) =>
    Invoice(
      id: id,
      invoiceNumber: number,
      customer: customer,
      items: items,
      date: date ?? DateTime(2026, 3, 1),
      type: type,
      taxMode: TaxMode.perItem,
    );

Invoice _creditNote({
  required String id,
  required Invoice original,
  required List<InvoiceItem> items,
  required CreditSettlement settlement,
}) =>
    Invoice(
      id: id,
      invoiceNumber: 'CN-$id',
      customer: original.customer,
      items: items,
      date: DateTime(2026, 3, 10),
      type: 'Credit Note',
      taxMode: TaxMode.perItem,
      originalInvoiceId: original.id,
      originalInvoiceNumber: original.invoiceNumber,
      originalInvoiceDate: original.date,
      returnReason: 'Damaged',
      creditSettlement: settlement,
    );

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
  });

  tearDown(() async {
    DatabaseHelper.setTestDatabase(null);
    await db.close();
  });

  Future<Invoice> seedPaidInvoice({
    int stock = 50,
    double price = 100,
    int taxRate = 0,
    bool unlimited = false,
    double qty = 10,
  }) async {
    final p = _prod(price: price, stock: stock, taxRate: taxRate, unlimited: unlimited);
    await ProductService.insertProduct(p);
    final inv = _invoice(
      id: 'i1',
      number: '00000001',
      customer: _cust(),
      items: [_item(p, qty)],
    );
    await InvoiceService.insertInvoice(inv);
    // pay it in full
    final loaded = (await InvoiceService.getInvoiceById('i1'))!;
    await PaymentService.addPayment(
      invoice: loaded,
      amountPaid: loaded.total,
      datePaid: DateTime(2026, 3, 2),
      paymentMethod: 'Cash',
    );
    return (await InvoiceService.getInvoiceById('i1'))!;
  }

  test('restocks returned qty; leaves invoice stock deduction intact', () async {
    final original = await seedPaidInvoice(stock: 50, qty: 10); // stock now 40
    expect((await ProductService.getProductById('p1'))!.stock, 40);

    final cn = _creditNote(
      id: 'cn1',
      original: original,
      items: [_item(original.items.first.product, 3)],
      settlement: CreditSettlement.customerCredit,
    );
    await ReturnService.createCreditNote(creditNote: cn, originalInvoice: original);

    expect((await ProductService.getProductById('p1'))!.stock, 43);
  });

  test('restock=false does not touch stock', () async {
    final original = await seedPaidInvoice(stock: 50, qty: 10);
    final cn = _creditNote(
      id: 'cn1',
      original: original,
      items: [_item(original.items.first.product, 4, restocked: false)],
      settlement: CreditSettlement.customerCredit,
    );
    await ReturnService.createCreditNote(creditNote: cn, originalInvoice: original);
    expect((await ProductService.getProductById('p1'))!.stock, 40);
  });

  test('sales-return title stamped on the credit note is persisted', () async {
    final original = await seedPaidInvoice(stock: 50, qty: 10);
    final cn = _creditNote(
      id: 'cn1',
      original: original,
      items: [_item(original.items.first.product, 2)],
      settlement: CreditSettlement.customerCredit,
    )..invoiceTitle = 'Credit Note (Sales Return)';
    await ReturnService.createCreditNote(creditNote: cn, originalInvoice: original);
    expect((await InvoiceService.getInvoiceById('cn1'))!.invoiceTitle,
        'Credit Note (Sales Return)');
  });

  test('unlimited-stock product is never restocked', () async {
    final original = await seedPaidInvoice(stock: 0, qty: 5, unlimited: true);
    final cn = _creditNote(
      id: 'cn1',
      original: original,
      items: [_item(original.items.first.product, 2)],
      settlement: CreditSettlement.customerCredit,
    );
    await ReturnService.createCreditNote(creditNote: cn, originalInvoice: original);
    expect((await ProductService.getProductById('p1'))!.stock, 0);
  });

  test('customerCredit settlement stores a drawable credit balance', () async {
    final original = await seedPaidInvoice(price: 100, qty: 10);
    final cn = _creditNote(
      id: 'cn1',
      original: original,
      items: [_item(original.items.first.product, 3)], // 3 * 100 = 300
      settlement: CreditSettlement.customerCredit,
    );
    await ReturnService.createCreditNote(creditNote: cn, originalInvoice: original);

    final remaining = await ReturnService.getRemainingCustomerCredit(
        customerId: 'c1', currencyCode: 'INR');
    expect(remaining, 300);
  });

  test('reduceInvoice settlement lowers the original invoice outstanding', () async {
    // invoice 10 * 100 = 1000, pay only 600 -> outstanding 400
    final p = _prod(price: 100, stock: 50);
    await ProductService.insertProduct(p);
    final inv = _invoice(
        id: 'i1', number: '00000001', customer: _cust(), items: [_item(p, 10)]);
    await InvoiceService.insertInvoice(inv);
    var loaded = (await InvoiceService.getInvoiceById('i1'))!;
    await PaymentService.addPayment(
        invoice: loaded, amountPaid: 600, datePaid: DateTime(2026, 3, 2));
    loaded = (await InvoiceService.getInvoiceById('i1'))!;
    expect(loaded.outstandingBalance, 400);

    final cn = _creditNote(
      id: 'cn1',
      original: loaded,
      items: [_item(p, 3)], // 300
      settlement: CreditSettlement.reduceInvoice,
    );
    await ReturnService.createCreditNote(creditNote: cn, originalInvoice: loaded);

    final after = (await InvoiceService.getInvoiceById('i1'))!;
    expect(after.outstandingBalance, 100);
    // nothing parked as customer credit — it all went to the invoice
    expect(
        await ReturnService.getRemainingCustomerCredit(
            customerId: 'c1', currencyCode: 'INR'),
        0);
  });

  test('reduceInvoice excess over outstanding becomes customer credit', () async {
    final original = await seedPaidInvoice(price: 100, qty: 10); // fully paid, outstanding 0
    final cn = _creditNote(
      id: 'cn1',
      original: original,
      items: [_item(original.items.first.product, 2)], // 200
      settlement: CreditSettlement.reduceInvoice,
    );
    await ReturnService.createCreditNote(creditNote: cn, originalInvoice: original);
    expect(
        await ReturnService.getRemainingCustomerCredit(
            customerId: 'c1', currencyCode: 'INR'),
        200);
  });

  test('reduceInvoice from a stale form: only what is still owed, rest is credit',
      () async {
    final p = _prod();
    await ProductService.insertProduct(p);
    await InvoiceService.insertInvoice(_invoice(
        id: 'x', number: '9', customer: _cust(), items: [_item(p, 5)]));
    await PaymentService.addPayment(
        invoice: (await InvoiceService.getInvoiceById('x'))!,
        amountPaid: 250,
        datePaid: DateTime(2026, 3, 2));
    final stale = (await InvoiceService.getInvoiceById('x'))!; // owes 250
    for (final id in ['a', 'b']) {
      await ReturnService.createCreditNote(
          creditNote: _creditNote(
              id: id,
              original: stale,
              items: [_item(p, 2)],
              settlement: CreditSettlement.reduceInvoice),
          originalInvoice: stale);
    }
    final now = (await InvoiceService.getInvoiceById('x'))!;
    expect(now.amountPaid, 500);
    expect(now.outstandingBalance, 0);
    expect(
        await ReturnService.getRemainingCustomerCredit(
            customerId: 'c1', currencyCode: 'INR'),
        150);
  });

  test('refund settlement with immediate full payout drains the credit', () async {
    final original = await seedPaidInvoice(price: 100, qty: 10);
    final cn = _creditNote(
      id: 'cn1',
      original: original,
      items: [_item(original.items.first.product, 5)], // 500
      settlement: CreditSettlement.refund,
    );
    await ReturnService.createCreditNote(
      creditNote: cn,
      originalInvoice: original,
      immediateRefund: (
        amount: 500,
        method: 'Bank Transfer',
        date: DateTime(2026, 3, 10),
        notes: null,
      ),
    );

    expect(
        await ReturnService.getRemainingCustomerCredit(
            customerId: 'c1', currencyCode: 'INR'),
        0);
    final refunds = await ReturnService.getRefundsForCreditNote('cn1');
    expect(refunds, hasLength(1));
    expect(refunds.first.amount, 500);
  });

  test('credit note PDF notes list each refund', () async {
    final original = await seedPaidInvoice(price: 100, qty: 10);
    final cn = _creditNote(
      id: 'cn1',
      original: original,
      items: [_item(original.items.first.product, 5)], // 500
      settlement: CreditSettlement.refund,
    );
    await ReturnService.createCreditNote(
      creditNote: cn,
      originalInvoice: original,
      immediateRefund: (
        amount: 500,
        method: 'Cash',
        date: DateTime(2026, 3, 10),
        notes: null,
      ),
    );
    final loaded = (await InvoiceService.getInvoiceById('cn1'))!;
    await PDFService.attachReturnInfo(loaded);
    final refundLine =
        returnInfoLines(loaded).where((l) => l.startsWith('Refund ')).single;
    expect(refundLine, contains('500.00 on 10 Mar 2026 via Cash'));
  });

  test('credit note PDF says "Against Receipt" for a receipt', () async {
    final p = _prod(stock: 50);
    await ProductService.insertProduct(p);
    final receipt = _invoice(
        id: 'r1',
        number: '00000001',
        customer: _cust(),
        items: [_item(p, 2)],
        type: 'Receipt');
    await InvoiceService.insertInvoice(receipt);
    await ReturnService.createCreditNote(
      creditNote: _creditNote(
        id: 'cn1',
        original: receipt,
        items: [_item(p, 1)],
        settlement: CreditSettlement.customerCredit,
      ),
      originalInvoice: receipt,
    );
    final loaded = (await InvoiceService.getInvoiceById('cn1'))!;
    await PDFService.attachReturnInfo(loaded);
    expect(returnInfoLines(loaded).first, startsWith('Against Receipt: 00000001'));
  });

  test('partial refund then convert the rest', () async {
    final original = await seedPaidInvoice(price: 100, qty: 10);
    final cn = _creditNote(
      id: 'cn1',
      original: original,
      items: [_item(original.items.first.product, 5)], // 500
      settlement: CreditSettlement.refund,
    );
    await ReturnService.createCreditNote(
      creditNote: cn,
      originalInvoice: original,
      immediateRefund: (
        amount: 200,
        method: 'Cash',
        date: DateTime(2026, 3, 10),
        notes: null,
      ),
    );
    expect(
        await ReturnService.getRemainingCustomerCredit(
            customerId: 'c1', currencyCode: 'INR'),
        300);

    await ReturnService.convertCreditToRefund(
        creditNote: cn, amount: 300, date: DateTime(2026, 3, 15));
    expect(
        await ReturnService.getRemainingCustomerCredit(
            customerId: 'c1', currencyCode: 'INR'),
        0);
    expect((await ReturnService.getRefundsForCreditNote('cn1')), hasLength(2));
  });

  test('over-refund is rejected', () async {
    final original = await seedPaidInvoice(price: 100, qty: 10);
    final cn = _creditNote(
      id: 'cn1',
      original: original,
      items: [_item(original.items.first.product, 2)], // 200
      settlement: CreditSettlement.customerCredit,
    );
    await ReturnService.createCreditNote(creditNote: cn, originalInvoice: original);

    expect(
      () => ReturnService.recordRefund(
          creditNote: cn, amount: 250, date: DateTime(2026, 3, 12)),
      throwsA(isA<StateError>()),
    );
  });

  test('repeated partial returns accumulate in getReturnedQtyByLine', () async {
    final original = await seedPaidInvoice(stock: 50, qty: 10);
    final p = original.items.first.product;

    await ReturnService.createCreditNote(
      creditNote: _creditNote(
        id: 'cn1',
        original: original,
        items: [_item(p, 3)],
        settlement: CreditSettlement.customerCredit,
      ),
      originalInvoice: original,
    );
    await ReturnService.createCreditNote(
      creditNote: _creditNote(
        id: 'cn2',
        original: original,
        items: [_item(p, 2)],
        settlement: CreditSettlement.customerCredit,
      ),
      originalInvoice: original,
    );

    final returned = await ReturnService.getReturnedQtyByLine('i1');
    expect(returned['p1'], 5);
  });

  test('applyCustomerCreditToInvoice consumes credit and pays the invoice',
      () async {
    final original = await seedPaidInvoice(price: 100, qty: 10);
    await ReturnService.createCreditNote(
      creditNote: _creditNote(
        id: 'cn1',
        original: original,
        items: [_item(original.items.first.product, 5)], // 500 credit
        settlement: CreditSettlement.customerCredit,
      ),
      originalInvoice: original,
    );

    // new invoice for the same customer: 8 * 100 = 800
    final p2 = _prod(id: 'p2', price: 100, stock: 20);
    await ProductService.insertProduct(p2);
    final inv2 = _invoice(
        id: 'i2', number: '00000002', customer: _cust(), items: [_item(p2, 8)]);
    await InvoiceService.insertInvoice(inv2);
    final loaded2 = (await InvoiceService.getInvoiceById('i2'))!;

    final consumed = await ReturnService.applyCustomerCreditToInvoice(
        invoice: loaded2, amount: 500);
    expect(consumed, 500);

    final after = (await InvoiceService.getInvoiceById('i2'))!;
    expect(after.amountPaid, 500);
    expect(after.outstandingBalance, 300);
    expect(
        await ReturnService.getRemainingCustomerCredit(
            customerId: 'c1', currencyCode: 'INR'),
        0);
  });

  // #164: note, restock and settlement are saved together or not at all.
  Future<void> failInsertsInto(String table) => db.execute(
      'CREATE TRIGGER fail_$table BEFORE INSERT ON $table '
      "BEGIN SELECT RAISE(ABORT, 'boom'); END");

  for (final (settlement, table) in [
    (CreditSettlement.reduceInvoice, 'invoice_payments'),
    // 300 returned, 200 owed: the payment saves, then the excess credit fails.
    (CreditSettlement.reduceInvoice, 'customer_credits'),
    (CreditSettlement.customerCredit, 'customer_credits'),
    (CreditSettlement.refund, 'refunds'),
  ]) {
    test('${settlement.key}: failed $table write saves nothing, retry saves one note',
        () async {
      final p = _prod(price: 100, stock: 50);
      await ProductService.insertProduct(p);
      await InvoiceService.insertInvoice(_invoice(
          id: 'i1', number: '00000001', customer: _cust(), items: [_item(p, 10)]));
      var original = (await InvoiceService.getInvoiceById('i1'))!;
      await PaymentService.addPayment(
          invoice: original, amountPaid: 800, datePaid: DateTime(2026, 3, 2));
      original = (await InvoiceService.getInvoiceById('i1'))!;

      Future<void> save() => ReturnService.createCreditNote(
            creditNote: _creditNote(
                id: 'cn1',
                original: original,
                items: [_item(p, 3)],
                settlement: settlement),
            originalInvoice: original,
            immediateRefund: settlement == CreditSettlement.refund
                ? (amount: 300, method: 'Cash', date: DateTime(2026, 3, 10), notes: null)
                : null,
          );

      await failInsertsInto(table);
      await expectLater(save(), throwsA(isA<DatabaseException>()));
      expect(await InvoiceService.getInvoiceById('cn1'), isNull);
      expect((await ProductService.getProductById('p1'))!.stock, 40);
      expect((await InvoiceService.getInvoiceById('i1'))!.amountPaid, 800);
      expect(await db.query('customer_credits'), isEmpty);
      expect(await db.query('refunds'), isEmpty);

      await db.execute('DROP TRIGGER fail_$table');
      await save();
      expect((await ProductService.getProductById('p1'))!.stock, 43);
      expect(await db.query('invoices', where: "type = 'Credit Note'"),
          hasLength(1));
    });
  }

  test('failed payment leaves the customer credit unused', () async {
    final original = await seedPaidInvoice(price: 100, qty: 10);
    await ReturnService.createCreditNote(
      creditNote: _creditNote(
        id: 'cn1',
        original: original,
        items: [_item(original.items.first.product, 5)], // 500 credit
        settlement: CreditSettlement.customerCredit,
      ),
      originalInvoice: original,
    );
    final p2 = _prod(id: 'p2', price: 100, stock: 20);
    await ProductService.insertProduct(p2);
    await InvoiceService.insertInvoice(_invoice(
        id: 'i2', number: '00000002', customer: _cust(), items: [_item(p2, 8)]));
    final inv2 = (await InvoiceService.getInvoiceById('i2'))!;

    await failInsertsInto('invoice_payments');
    await expectLater(
        ReturnService.applyCustomerCreditToInvoice(invoice: inv2, amount: 500),
        throwsA(isA<DatabaseException>()));
    expect(
        await ReturnService.getRemainingCustomerCredit(
            customerId: 'c1', currencyCode: 'INR'),
        500);
  });

  test('voidCreditNote reverses stock and settlement', () async {
    final original = await seedPaidInvoice(stock: 50, qty: 10); // stock 40
    final cn = _creditNote(
      id: 'cn1',
      original: original,
      items: [_item(original.items.first.product, 4)],
      settlement: CreditSettlement.customerCredit,
    );
    await ReturnService.createCreditNote(creditNote: cn, originalInvoice: original);
    expect((await ProductService.getProductById('p1'))!.stock, 44);

    await ReturnService.voidCreditNote('cn1');

    expect((await ProductService.getProductById('p1'))!.stock, 40);
    expect(
        await ReturnService.getRemainingCustomerCredit(
            customerId: 'c1', currencyCode: 'INR'),
        0);
    expect(await InvoiceService.getInvoiceById('cn1'), isNull); // soft-deleted
  });

  test('voidCreditNote is blocked once credit was applied to an invoice',
      () async {
    final original = await seedPaidInvoice(price: 100, qty: 10);
    await ReturnService.createCreditNote(
      creditNote: _creditNote(
        id: 'cn1',
        original: original,
        items: [_item(original.items.first.product, 5)],
        settlement: CreditSettlement.customerCredit,
      ),
      originalInvoice: original,
    );
    final p2 = _prod(id: 'p2', price: 100, stock: 20);
    await ProductService.insertProduct(p2);
    final inv2 = _invoice(
        id: 'i2', number: '00000002', customer: _cust(), items: [_item(p2, 8)]);
    await InvoiceService.insertInvoice(inv2);
    await ReturnService.applyCustomerCreditToInvoice(
        invoice: (await InvoiceService.getInvoiceById('i2'))!, amount: 300);

    expect(
      () => ReturnService.voidCreditNote('cn1'),
      throwsA(isA<StateError>()),
    );
  });

  test('voidCreditNote is blocked once a refund was paid', () async {
    final original = await seedPaidInvoice(stock: 50, qty: 10); // stock 40
    await ReturnService.createCreditNote(
      creditNote: _creditNote(
        id: 'cn1',
        original: original,
        items: [_item(original.items.first.product, 2)],
        settlement: CreditSettlement.refund,
      ),
      originalInvoice: original,
      immediateRefund: (
        amount: 200,
        method: 'Cash',
        date: DateTime(2026, 3, 10),
        notes: null
      ),
    );

    await expectLater(
        ReturnService.voidCreditNote('cn1'), throwsA(isA<StateError>()));
    expect((await ProductService.getProductById('p1'))!.stock, 42);
    expect(await ReturnService.getRefundsForCreditNote('cn1'), hasLength(1));
  });

  test('declineInvoice refuses while an active credit note exists', () async {
    final p = _prod(stock: 50);
    await ProductService.insertProduct(p);
    final inv = _invoice(
        id: 'i1', number: '00000001', customer: _cust(), items: [_item(p, 5)]);
    await InvoiceService.insertInvoice(inv); // stock 45
    await ReturnService.createCreditNote(
      creditNote: _creditNote(
        id: 'cn1',
        original: inv,
        items: [_item(p, 2)],
        settlement: CreditSettlement.customerCredit,
      ),
      originalInvoice: inv,
    ); // stock 47

    await InvoiceService.declineInvoice('i1');
    expect((await InvoiceService.getInvoiceById('i1'))!.status, isNot('declined'));
    expect((await ProductService.getProductById('p1'))!.stock, 47);

    // Void first, then decline returns only what's still out.
    await ReturnService.voidCreditNote('cn1'); // stock 45
    await InvoiceService.declineInvoice('i1'); // stock 50
    expect((await InvoiceService.getInvoiceById('i1'))!.status, 'declined');
    expect((await ProductService.getProductById('p1'))!.stock, 50);
  });

  test('credit notes leave only via void: no trash, no restore, delete cleans',
      () async {
    final original = await seedPaidInvoice(stock: 50, qty: 10);
    await ReturnService.createCreditNote(
      creditNote: _creditNote(
        id: 'cn1',
        original: original,
        items: [_item(original.items.first.product, 3)],
        settlement: CreditSettlement.customerCredit,
      ),
      originalInvoice: original,
    );
    Future<double> credit() => ReturnService.getRemainingCustomerCredit(
        customerId: 'c1', currencyCode: 'INR');
    expect(await credit(), 300);

    await InvoiceService.softDeleteInvoice('cn1');
    expect(await InvoiceService.getInvoiceById('cn1'), isNotNull);

    // A note trashed by an older build: its credit is not spendable.
    await db.update('invoices', {'deleted_at': '2026-03-11T00:00:00'},
        where: 'id = ?', whereArgs: ['cn1']);
    expect(await credit(), 0);
    await InvoiceService.restoreInvoice('cn1');
    expect(await InvoiceService.getInvoiceById('cn1'), isNull);

    await InvoiceService.permanentDeleteInvoice('cn1');
    expect(await db.query('customer_credits', where: "source_id = 'cn1'"),
        isEmpty);
  });

  test('invoice with an active credit note cannot be trashed or deleted',
      () async {
    final original = await seedPaidInvoice(stock: 50, qty: 10);
    await ReturnService.createCreditNote(
      creditNote: _creditNote(
        id: 'cn1',
        original: original,
        items: [_item(original.items.first.product, 2)],
        settlement: CreditSettlement.customerCredit,
      ),
      originalInvoice: original,
    );

    await InvoiceService.softDeleteInvoice('i1');
    expect(await InvoiceService.getInvoiceById('i1'), isNotNull);
    await expectLater(InvoiceService.permanentDeleteInvoice('i1'),
        throwsA(isA<StateError>()));

    await ReturnService.voidCreditNote('cn1');
    await InvoiceService.softDeleteInvoice('i1');
    expect(await InvoiceService.getInvoiceById('i1'), isNull);
  });

  test('active debit note blocks decline and trash; no restore onto a '
      'declined invoice', () async {
    final p = _prod(stock: 50);
    await ProductService.insertProduct(p);
    final inv = _invoice(
        id: 'i1', number: '00000001', customer: _cust(), items: [_item(p, 5)]);
    await InvoiceService.insertInvoice(inv);
    await ReturnService.createDebitNote(
      debitNote: Invoice(
        id: 'dn1',
        invoiceNumber: 'DN-1',
        customer: inv.customer,
        items: [_item(p, 1)],
        date: DateTime(2026, 3, 10),
        type: 'Debit Note',
        taxMode: TaxMode.perItem,
        originalInvoiceId: 'i1',
        originalInvoiceNumber: '00000001',
      ),
    );

    await InvoiceService.declineInvoice('i1');
    expect((await InvoiceService.getInvoiceById('i1'))!.status, isNot('declined'));
    await InvoiceService.softDeleteInvoice('i1');
    expect(await InvoiceService.getInvoiceById('i1'), isNotNull);

    // Trash the debit note, then the invoice can be declined…
    await InvoiceService.softDeleteInvoice('dn1');
    await InvoiceService.declineInvoice('i1');
    expect((await InvoiceService.getInvoiceById('i1'))!.status, 'declined');
    // …and the debit note stays in trash.
    await InvoiceService.restoreInvoice('dn1');
    expect(await InvoiceService.getInvoiceById('dn1'), isNull);
  });

  test('draft credit note is inert; finalizing settles and restocks once',
      () async {
    final original = await seedPaidInvoice(stock: 50, qty: 10); // stock 40
    final product = original.items.first.product;
    await InvoiceService.insertInvoice(_creditNote(
      id: 'cn1',
      original: original,
      items: [_item(product, 3)],
      settlement: CreditSettlement.customerCredit,
    )
      ..invoiceNumber = null
      ..isDraft = true);

    Future<double> credit() => ReturnService.getRemainingCustomerCredit(
        customerId: 'c1', currencyCode: 'INR');
    expect((await ProductService.getProductById('p1'))!.stock, 40);
    expect(await credit(), 0);
    expect(await ReturnService.getReturnedQtyByLine('i1'), isEmpty);
    expect(await ReturnService.getNotesForInvoices(['i1']), isEmpty);

    // Finalize: same id, draft row swapped for the final note.
    await ReturnService.createCreditNote(
      creditNote: _creditNote(
        id: 'cn1',
        original: original,
        items: [_item(product, 3)],
        settlement: CreditSettlement.customerCredit,
      ),
      originalInvoice: original,
      replaceDraft: true,
    );
    expect((await ProductService.getProductById('p1'))!.stock, 43);
    expect(await credit(), 300);
    final finalNote = (await InvoiceService.getInvoiceById('cn1'))!;
    expect(finalNote.isDraft, isFalse);
    expect(finalNote.items.single.quantity, 3);
    expect(await db.query('invoices', where: "id = 'cn1'"), hasLength(1));
  });

  test('a second draft finalized from a stale form cannot return more than sold',
      () async {
    final original = await seedPaidInvoice(stock: 50, qty: 5); // stock 45
    final product = original.items.first.product;
    Invoice note(String id, List<double> qtys) => _creditNote(
          id: id,
          original: original,
          items: [for (final q in qtys) _item(product, q)],
          settlement: CreditSettlement.customerCredit,
        );
    for (final id in ['a', 'b']) {
      await InvoiceService.insertInvoice(note(id, [5])
        ..invoiceNumber = null
        ..isDraft = true);
    }
    Future<void> finalize(String id, List<double> qtys) =>
        ReturnService.createCreditNote(
            creditNote: note(id, qtys), originalInvoice: original, replaceDraft: true);
    Matcher left(double qty) => throwsA(
        isA<ReturnExceedsLeftException>().having((e) => e.left, 'left', qty));

    await finalize('a', [3]);
    await expectLater(finalize('b', [5]), left(2));
    // Two lines of one product count together.
    await expectLater(finalize('b', [1.5, 1]), left(0.5));
    expect((await InvoiceService.getInvoiceById('b'))!.isDraft, isTrue);
    expect((await ProductService.getProductById('p1'))!.stock, 48);
    expect(
        await ReturnService.getRemainingCustomerCredit(
            customerId: 'c1', currencyCode: 'INR'),
        300);

    await finalize('b', [2]);
    expect((await ProductService.getProductById('p1'))!.stock, 50);
    // Voiding one frees its quantity again.
    await ReturnService.voidCreditNote('a');
    // No float tail in the message: 3 - 2.7 is 0.3.
    await ReturnService.createCreditNote(creditNote: note('d', [2.7]));
    await expectLater(ReturnService.createCreditNote(creditNote: note('e', [1])), left(0.3));
    await ReturnService.voidCreditNote('d');
    await ReturnService.createCreditNote(creditNote: note('c', [3]));
    expect((await ProductService.getProductById('p1'))!.stock, 50);
  });

  test('draft credit note: void / trash only trash it; restore brings it back',
      () async {
    final original = await seedPaidInvoice(stock: 50, qty: 10); // stock 40
    await InvoiceService.insertInvoice(_creditNote(
      id: 'cn1',
      original: original,
      items: [_item(original.items.first.product, 2)],
      settlement: CreditSettlement.customerCredit,
    )
      ..invoiceNumber = null
      ..isDraft = true);

    await ReturnService.voidCreditNote('cn1');
    expect(await InvoiceService.getInvoiceById('cn1'), isNull);
    expect((await ProductService.getProductById('p1'))!.stock, 40);

    await InvoiceService.restoreInvoice('cn1');
    expect((await InvoiceService.getInvoiceById('cn1'))!.isDraft, isTrue);
    await InvoiceService.softDeleteInvoice('cn1');
    expect(await InvoiceService.getInvoiceById('cn1'), isNull);
  });

  test('draft credit note stays in trash while its invoice is declined or '
      'trashed', () async {
    final p = _prod(stock: 50);
    await ProductService.insertProduct(p);
    final inv = _invoice(
        id: 'i1', number: '00000001', customer: _cust(), items: [_item(p, 5)]);
    await InvoiceService.insertInvoice(inv);
    await InvoiceService.insertInvoice(_creditNote(
      id: 'cn1',
      original: inv,
      items: [_item(p, 2)],
      settlement: CreditSettlement.customerCredit,
    )
      ..invoiceNumber = null
      ..isDraft = true);

    await InvoiceService.softDeleteInvoice('cn1');
    await InvoiceService.softDeleteInvoice('i1');
    await InvoiceService.restoreInvoice('cn1');
    expect(await InvoiceService.getInvoiceById('cn1'), isNull);

    await InvoiceService.restoreInvoice('i1');
    await InvoiceService.declineInvoice('i1');
    await InvoiceService.restoreInvoice('cn1');
    expect(await InvoiceService.getInvoiceById('cn1'), isNull);
  });

  test('a final credit / debit note cannot be edited', () async {
    final original = await seedPaidInvoice(stock: 50, qty: 10); // stock 40
    final product = original.items.first.product;
    await ReturnService.createCreditNote(
      creditNote: _creditNote(
        id: 'cn1',
        original: original,
        items: [_item(product, 2)],
        settlement: CreditSettlement.customerCredit,
      ),
      originalInvoice: original,
    );
    expect((await ProductService.getProductById('p1'))!.stock, 42);

    final edited = (await InvoiceService.getInvoiceById('cn1'))!
      ..items = [_item(product, 3)];
    await expectLater(
        InvoiceService.updateInvoice(edited), throwsA(isA<StateError>()));
    expect((await ProductService.getProductById('p1'))!.stock, 42);
    expect((await InvoiceService.getInvoiceById('cn1'))!.items.single.quantity, 2);
  });

  test('a draft credit note does not lock editing its invoice', () async {
    final original = await seedPaidInvoice(stock: 50, qty: 10);
    await InvoiceService.insertInvoice(_creditNote(
      id: 'cn1',
      original: original,
      items: [_item(original.items.first.product, 2)],
      settlement: CreditSettlement.customerCredit,
    )
      ..invoiceNumber = null
      ..isDraft = true);

    final edited = (await InvoiceService.getInvoiceById('i1'))!
      ..items = [_item(original.items.first.product, 12)];
    await InvoiceService.updateInvoice(edited);
    expect((await InvoiceService.getInvoiceById('i1'))!.items.single.quantity, 12);
  });

  test('updateInvoice locks customer / lines / total once credit notes exist',
      () async {
    final original = await seedPaidInvoice(stock: 50, qty: 10);
    await ReturnService.createCreditNote(
      creditNote: _creditNote(
        id: 'cn1',
        original: original,
        items: [_item(original.items.first.product, 3)],
        settlement: CreditSettlement.customerCredit,
      ),
      originalInvoice: original,
    );

    final changed = (await InvoiceService.getInvoiceById('i1'))!
      ..items = [_item(original.items.first.product, 12)];
    await expectLater(
        InvoiceService.updateInvoice(changed), throwsA(isA<StateError>()));
    expect((await InvoiceService.getInvoiceById('i1'))!.items.single.quantity,
        10);

    // Notes-only edit still saves.
    final noted = (await InvoiceService.getInvoiceById('i1'))!
      ..notes = 'delivered late';
    await InvoiceService.updateInvoice(noted);
    expect((await InvoiceService.getInvoiceById('i1'))!.notes, 'delivered late');
  });

  group('getPreviousBalanceDueForCustomer with returns', () {
    Future<Invoice> seedPartlyPaid() async {
      final p = _prod(price: 100, stock: 50);
      await ProductService.insertProduct(p);
      final inv = _invoice(
          id: 'i1',
          number: '00000001',
          customer: _cust(),
          items: [_item(p, 10)], // 1000
          date: DateTime(2026, 3, 1));
      await InvoiceService.insertInvoice(inv);
      final loaded = (await InvoiceService.getInvoiceById('i1'))!;
      await PaymentService.addPayment(
          invoice: loaded, amountPaid: 400, datePaid: DateTime(2026, 3, 1));
      return (await InvoiceService.getInvoiceById('i1'))!;
    }

    test('unused customer credit reduces the previous balance', () async {
      final inv = await seedPartlyPaid(); // outstanding 600
      expect(
        await InvoiceService.getPreviousBalanceDueForCustomer(
            customerId: 'c1',
            currencyCode: 'INR',
            asOfDate: DateTime(2026, 4, 1)),
        600,
      );

      await ReturnService.createCreditNote(
        creditNote: _creditNote(
          id: 'cn1',
          original: inv,
          items: [_item(inv.items.first.product, 2)], // 200 credit
          settlement: CreditSettlement.customerCredit,
        ),
        originalInvoice: inv,
      );

      expect(
        await InvoiceService.getPreviousBalanceDueForCustomer(
            customerId: 'c1',
            currencyCode: 'INR',
            asOfDate: DateTime(2026, 4, 1)),
        400,
      );
    });

    test('net customer credit clamps the previous balance at zero', () async {
      final inv = await seedPartlyPaid(); // outstanding 600
      await ReturnService.createCreditNote(
        creditNote: _creditNote(
          id: 'cn1',
          original: inv,
          items: [_item(inv.items.first.product, 8)], // 800 credit > 600
          settlement: CreditSettlement.customerCredit,
        ),
        originalInvoice: inv,
      );
      expect(
        await InvoiceService.getPreviousBalanceDueForCustomer(
            customerId: 'c1',
            currencyCode: 'INR',
            asOfDate: DateTime(2026, 4, 1)),
        0,
      );
    });

    test('an unpaid debit note adds to the previous balance', () async {
      final p = _prod(price: 100, stock: 50);
      await ProductService.insertProduct(p);
      final inv = _invoice(
          id: 'i1',
          number: '00000001',
          customer: _cust(),
          items: [_item(p, 10)],
          date: DateTime(2026, 3, 1));
      await InvoiceService.insertInvoice(inv);
      final loaded = (await InvoiceService.getInvoiceById('i1'))!;
      await PaymentService.addPayment(
          invoice: loaded, amountPaid: 1000, datePaid: DateTime(2026, 3, 1));

      expect(
        await InvoiceService.getPreviousBalanceDueForCustomer(
            customerId: 'c1',
            currencyCode: 'INR',
            asOfDate: DateTime(2026, 4, 1)),
        0,
      );

      final dn = Invoice(
        id: 'dn1',
        invoiceNumber: 'DN-dn1',
        customer: _cust(),
        items: [_item(p, 1)], // 100
        date: DateTime(2026, 3, 15),
        type: 'Debit Note',
        taxMode: TaxMode.perItem,
        originalInvoiceId: 'i1',
        returnReason: 'Price revision',
      );
      await ReturnService.createDebitNote(debitNote: dn, originalInvoice: loaded);

      expect(
        await InvoiceService.getPreviousBalanceDueForCustomer(
            customerId: 'c1',
            currencyCode: 'INR',
            asOfDate: DateTime(2026, 4, 1)),
        100,
      );
    });
  });

  test('customer statement shows credit note + refund lines', () async {
    final p = _prod(price: 100, stock: 50);
    await ProductService.insertProduct(p);
    await InvoiceService.insertInvoice(_invoice(
        id: 'i1',
        number: '00000001',
        customer: _cust(),
        items: [_item(p, 10)],
        date: DateTime(2026, 3, 1)));
    final loaded = (await InvoiceService.getInvoiceById('i1'))!;
    await PaymentService.addPayment(
        invoice: loaded, amountPaid: 1000, datePaid: DateTime(2026, 3, 2));

    await ReturnService.createCreditNote(
      creditNote: _creditNote(
        id: 'cn1',
        original: loaded,
        items: [_item(p, 3)], // 300
        settlement: CreditSettlement.refund,
      ),
      originalInvoice: loaded,
      immediateRefund: (
        amount: 300,
        method: 'Cash',
        date: DateTime(2026, 3, 12),
        notes: null,
      ),
    );

    final statements = await ReportService.getCustomerStatements(
        'c1', DateTime(2026, 1, 1), DateTime(2026, 12, 31),
        currencyCode: 'INR');
    expect(statements, hasLength(1));
    final types = statements.first.lines.map((l) => l.type).toList();
    expect(types, containsAll(['Invoice', 'Payment', 'Credit Note', 'Refund']));
    expect(statements.first.lines.singleWhere((l) => l.type == 'Refund').reference,
        'CN-cn1');
    // invoice 1000 - payment 1000 - CN 300 + refund 300 = 0
    expect(statements.first.closingBalance, closeTo(0, 0.001));
  });

  group('customer statement', () {
    Future<CustomerStatement> statement({DateTime? from}) async =>
        (await ReportService.getCustomerStatements(
                'c1', from ?? DateTime(2026, 1, 1), DateTime(2026, 12, 31),
                currencyCode: 'INR'))
            .single;

    Future<Invoice> seedUnpaid(DateTime date) async {
      final p = _prod(price: 100, stock: 50);
      await ProductService.insertProduct(p);
      await InvoiceService.insertInvoice(_invoice(
          id: 'i1',
          number: '00000001',
          customer: _cust(),
          items: [_item(p, 10)], // 1000
          date: date));
      return (await InvoiceService.getInvoiceById('i1'))!;
    }

    test('credit note that reduces the invoice counts once', () async {
      final inv = await seedUnpaid(DateTime(2026, 3, 1));
      await ReturnService.createCreditNote(
        creditNote: _creditNote(
            id: 'cn1',
            original: inv,
            items: [_item(inv.items.first.product, 3)], // 300
            settlement: CreditSettlement.reduceInvoice),
        originalInvoice: inv,
      );
      await PaymentService.addPayment(
          invoice: (await InvoiceService.getInvoiceById('i1'))!,
          amountPaid: 200,
          datePaid: DateTime(2026, 3, 12));

      final s = await statement();
      expect(s.lines.map((l) => l.type), ['Invoice', 'Credit Note', 'Payment']);
      expect(s.paid, 200);
      expect(s.closingBalance, 500);
      // Document numbers, not the internal ids i1 / cn1.
      expect(s.lines[0].reference, '00000001');
      expect(s.lines[1].reference, 'CN-cn1');
      expect(s.lines[2].description, startsWith('Payment for 00000001'));
      expect((await InvoiceService.getInvoiceById('i1'))!.outstandingBalance, 500);

      // Everything before the range: same once-only rule in the opening.
      final later = await statement(from: DateTime(2026, 6, 1));
      expect(later.openingBalance, 500);
      expect(later.closingBalance, 500);
    });

    test('customer credit applied to another invoice counts once', () async {
      final inv = await seedUnpaid(DateTime(2026, 3, 1));
      final product = inv.items.first.product;
      await ReturnService.createCreditNote(
        creditNote: _creditNote(
            id: 'cn1',
            original: inv,
            items: [_item(product, 3)], // 300
            settlement: CreditSettlement.customerCredit),
        originalInvoice: inv,
      );
      await InvoiceService.insertInvoice(_invoice(
          id: 'i2',
          number: '00000002',
          customer: _cust(),
          items: [_item(product, 5)], // 500
          date: DateTime(2026, 3, 15)));
      expect((await statement()).closingBalance, 1200);
      await ReturnService.applyCustomerCreditToInvoice(
          invoice: (await InvoiceService.getInvoiceById('i2'))!, amount: 300);

      final s = await statement();
      expect(s.closingBalance, 1200);
      expect(s.paid, 0);
    });

    test('same-day payment is listed after its invoice, also on the first day',
        () async {
      final day = DateTime(2026, 3, 1, 18, 30);
      final inv = await seedUnpaid(day);
      await PaymentService.addPayment(
          invoice: inv, amountPaid: 200, datePaid: day);

      for (final from in [DateTime(2026, 1, 1), DateTime(2026, 3, 1)]) {
        final s = await statement(from: from);
        expect(s.lines.map((l) => l.type), ['Invoice', 'Payment'],
            reason: '$from');
        expect(s.openingBalance, 0);
        expect(s.paid, 200);
        expect(s.closingBalance, 800);
      }
    });
  });

  test('credit note list: latest added first, also with old random ids',
      () async {
    // Notes from builds before the shared id sequence have a UUID id.
    for (final id in ['aa284e4b-da00', '8c1fc895-6ac5', '00000007', '00000008']) {
      await InvoiceService.insertInvoice(_invoice(
          id: id,
          number: id,
          customer: _cust(),
          items: const [],
          type: 'Credit Note'));
    }
    const newestFirst = ['00000008', '00000007', '8c1fc895-6ac5', 'aa284e4b-da00'];
    Future<List<String>> ids({bool asc = false, int page = 0, int size = 50}) async => [
          for (final i in await InvoiceService.getInvoicesPaginated(
              filterType: 'Credit Note',
              orderAscending: asc,
              page: page,
              pageSize: size))
            i.id
        ];
    expect(await ids(), newestFirst);
    expect(await ids(asc: true), newestFirst.reversed);
    expect([...await ids(size: 3), ...await ids(size: 3, page: 1)], newestFirst);
    expect([for (final i in await InvoiceService.getRecentInvoices()) i.id],
        newestFirst);
  });

  group('reports net off returns', () {
    Future<void> seedSale({int taxRate = 0}) async {
      final p = _prod(price: 100, stock: 50, taxRate: taxRate);
      await ProductService.insertProduct(p);
      await InvoiceService.insertInvoice(_invoice(
          id: 'i1',
          number: '00000001',
          customer: _cust(),
          items: [_item(p, 10)], // 1000 (+ tax)
          date: DateTime(2026, 3, 5)));
      final loaded = (await InvoiceService.getInvoiceById('i1'))!;
      await PaymentService.addPayment(
          invoice: loaded, amountPaid: loaded.total, datePaid: DateTime(2026, 3, 6));
    }

    final from = DateTime(2026, 1, 1);
    final to = DateTime(2026, 12, 31);

    test('revenue summary subtracts a credit note', () async {
      await seedSale();
      final before = await ReportService.getRevenueSummary(from, to);
      expect(before.billed, 1000);

      final original = (await InvoiceService.getInvoiceById('i1'))!;
      await ReturnService.createCreditNote(
        creditNote: _creditNote(
          id: 'cn1',
          original: original,
          items: [_item(original.items.first.product, 3)], // 300
          settlement: CreditSettlement.customerCredit,
        ),
        originalInvoice: original,
      );

      final after = await ReportService.getRevenueSummary(from, to);
      expect(after.billed, 700);
    });

    test('revenue collected drops by a refund paid out', () async {
      await seedSale();
      final original = (await InvoiceService.getInvoiceById('i1'))!;
      final before = await ReportService.getRevenueSummary(from, to);
      expect(before.collected, 1000);

      await ReturnService.createCreditNote(
        creditNote: _creditNote(
          id: 'cn1',
          original: original,
          items: [_item(original.items.first.product, 2)], // 200
          settlement: CreditSettlement.refund,
        ),
        originalInvoice: original,
        immediateRefund: (
          amount: 200,
          method: 'Cash',
          date: DateTime(2026, 3, 10),
          notes: null,
        ),
      );

      final after = await ReportService.getRevenueSummary(from, to);
      expect(after.collected, 800);
      expect(after.billed, 800);
    });

    test('tax by rate nets a credit note', () async {
      await seedSale(taxRate: 18); // invoice tax = 180
      final original = (await InvoiceService.getInvoiceById('i1'))!;
      await ReturnService.createCreditNote(
        creditNote: _creditNote(
          id: 'cn1',
          original: original,
          items: [_item(original.items.first.product, 5)], // half back → tax 90
          settlement: CreditSettlement.customerCredit,
        ),
        originalInvoice: original,
      );

      final buckets = await ReportService.getTaxByRate(from, to);
      expect(buckets, hasLength(1));
      expect(buckets.first.taxCollected, closeTo(90, 0.01));
    });

    test('tax by rate splits IGST from CGST/SGST', () async {
      await seedSale(taxRate: 18); // intrastate, tax 180
      final p = (await InvoiceService.getInvoiceById('i1'))!.items.first.product;
      await InvoiceService.insertInvoice(_invoice(
          id: 'i2',
          number: '00000002',
          customer: _cust(),
          items: [_item(p, 5)], // tax 90
          date: DateTime(2026, 3, 6))
        ..isInterState = true);

      final b = (await ReportService.getTaxByRate(from, to)).single;
      expect(b.taxCollected, closeTo(270, 0.01));
      expect(b.igst, closeTo(90, 0.01));
      expect(b.cgst, closeTo(90, 0.01));
      expect(b.sgst, closeTo(90, 0.01));
    });

    test('HSN summary splits B2B/B2C and nets credit notes', () async {
      final p = _prod(taxRate: 18)..hsncode = '8471';
      await ProductService.insertProduct(p);
      await InvoiceService.insertInvoice(_invoice(
          id: 'i1',
          number: '00000001',
          customer: _cust(), // no GSTIN → B2C
          items: [_item(p, 10)],
          date: DateTime(2026, 3, 5)));
      await InvoiceService.insertInvoice(_invoice(
          id: 'i2',
          number: '00000002',
          customer: _cust(id: 'c2')..gstin = '33ABCDE1234F1Z5',
          items: [_item(p, 4)],
          date: DateTime(2026, 3, 6))
        ..isInterState = true);
      final original = (await InvoiceService.getInvoiceById('i1'))!;
      await ReturnService.createCreditNote(
        creditNote: _creditNote(
          id: 'cn1',
          original: original,
          items: [_item(p, 3)],
          settlement: CreditSettlement.customerCredit,
        ),
        originalInvoice: original,
      );

      final rows = await ReportService.getHsnSummary(from, to);
      expect(rows, hasLength(2));
      final b2b = rows.first, b2c = rows.last;
      expect(b2b.b2b, isTrue);
      expect(b2b.hsn, '8471');
      expect(b2b.quantity, 4);
      expect(b2b.taxable, closeTo(400, 0.01));
      expect(b2b.igst, closeTo(72, 0.01));
      expect(b2b.cgst, 0);
      expect(b2c.b2b, isFalse);
      expect(b2c.quantity, 7); // 10 sold − 3 returned
      expect(b2c.taxable, closeTo(700, 0.01));
      expect(b2c.cgst, closeTo(63, 0.01));
      expect(b2c.igst, 0);
      expect(b2b.invalidGstinCustomers, isEmpty);
    });

    test('tax by rate includes taxable charges, not untaxed ones', () async {
      final p = _prod(taxRate: 18);
      await ProductService.insertProduct(p);
      await InvoiceService.insertInvoice(_invoice(
          id: 'i1',
          number: '00000001',
          customer: _cust(),
          items: [_item(p, 10)], // per-item: 1000, tax 180
          date: DateTime(2026, 3, 5))
        ..additionalCosts = const [
          AdditionalCost(label: 'Freight', amount: 100, taxable: true, taxRate: 18),
          AdditionalCost(
              label: 'Packing', amount: 118, taxable: true, taxRate: 18,
              inclusive: true),
          AdditionalCost(label: 'Courier', amount: 50),
        ]);
      await InvoiceService.insertInvoice(_invoice(
          id: 'i2',
          number: '00000002',
          customer: _cust(),
          items: [_item(p, 5)], // global 18 %: 500, tax 90
          date: DateTime(2026, 3, 6))
        ..taxMode = TaxMode.global
        ..taxRate = 0.18
        ..isInterState = true
        ..additionalCosts = const [
          AdditionalCost(label: 'Freight', amount: 100, taxable: true),
        ]);

      final b = (await ReportService.getTaxByRate(from, to)).single;
      expect(b.rate, 18);
      expect(b.taxableAmount, closeTo(1000 + 100 + 100 + 500 + 100, 0.01));
      expect(b.taxCollected, closeTo(180 + 18 + 18 + 90 + 18, 0.01));
      expect(b.igst, closeTo(108, 0.01));
    });

    test('HSN summary adds one row per taxed charge HSN', () async {
      final p = _prod(taxRate: 18)..hsncode = '8471';
      await ProductService.insertProduct(p);
      await InvoiceService.insertInvoice(_invoice(
          id: 'i1',
          number: '00000001',
          customer: _cust(),
          items: [_item(p, 10)],
          date: DateTime(2026, 3, 5))
        ..additionalCosts = const [
          AdditionalCost(
              label: 'Freight', amount: 100, taxable: true, taxRate: 18,
              hsn: '9965'),
          AdditionalCost(label: 'Courier', amount: 50, hsn: '9968'),
        ]);

      final rows = await ReportService.getHsnSummary(from, to);
      expect(rows.map((r) => r.hsn), ['8471', '9965']);
      final freight = rows.last;
      expect(freight.quantity, 0);
      expect(freight.unit, '');
      expect(freight.rate, 18);
      expect(freight.taxable, closeTo(100, 0.01));
      expect(freight.cgst, closeTo(9, 0.01));
    });

    test('HSN summary flags B2B customers with a malformed GSTIN', () async {
      final p = _prod(taxRate: 18)..hsncode = '8471';
      await ProductService.insertProduct(p);
      await InvoiceService.insertInvoice(_invoice(
          id: 'i1',
          number: '00000001',
          customer: _cust(id: 'c2', name: 'Bad Co')..gstin = '123',
          items: [_item(p, 1)],
          date: DateTime(2026, 3, 5)));

      final rows = await ReportService.getHsnSummary(from, to);
      expect(rows.single.b2b, isTrue);
      expect(rows.single.invalidGstinCustomers, {'Bad Co'});
    });

    test('documents issued counts deleted invoices as cancelled', () async {
      final p = _prod();
      await ProductService.insertProduct(p);
      for (var n = 1; n <= 3; n++) {
        await InvoiceService.insertInvoice(_invoice(
            id: 'i$n',
            number: '0000000$n',
            customer: _cust(),
            items: [_item(p, 1)],
            date: DateTime(2026, 3, n)));
      }
      await db.update('invoices', {'deleted_at': '2026-03-10'},
          where: 'id = ?', whereArgs: ['i3']);

      final docs = await ReportService.getDocumentsIssued(from, to);
      expect(docs, hasLength(1));
      expect(docs.single.type, 'Invoice');
      expect(docs.single.from, 'INV-00000001');
      expect(docs.single.to, 'INV-00000003');
      expect(docs.single.total, 3);
      expect(docs.single.cancelled, 1);
      expect(docs.single.netIssued, 2);
    });

    test('top products subtracts returned units', () async {
      await seedSale();
      final original = (await InvoiceService.getInvoiceById('i1'))!;
      await ReturnService.createCreditNote(
        creditNote: _creditNote(
          id: 'cn1',
          original: original,
          items: [_item(original.items.first.product, 4)],
          settlement: CreditSettlement.customerCredit,
        ),
        originalInvoice: original,
      );

      final products = await ReportService.getTopProducts(from, to);
      expect(products, hasLength(1));
      expect(products.first.unitsSold, 6); // 10 sold − 4 returned
      expect(products.first.revenue, 600);
    });
  });

  test('getNotesForInvoice returns linked credit notes', () async {
    final original = await seedPaidInvoice(stock: 50, qty: 10);
    await ReturnService.createCreditNote(
      creditNote: _creditNote(
        id: 'cn1',
        original: original,
        items: [_item(original.items.first.product, 3)],
        settlement: CreditSettlement.customerCredit,
      ),
      originalInvoice: original,
    );
    final notes = await ReturnService.getNotesForInvoice('i1');
    expect(notes, hasLength(1));
    expect(notes.first.type, 'Credit Note');
    expect(notes.first.originalInvoiceId, 'i1');
    expect(notes.first.creditSettlement, CreditSettlement.customerCredit);
  });

  test('getNotesForInvoices groups notes by invoice, skips ones without',
      () async {
    final original = await seedPaidInvoice(stock: 50, qty: 10);
    await ReturnService.createCreditNote(
      creditNote: _creditNote(
        id: 'cn1',
        original: original,
        items: [_item(original.items.first.product, 3)],
        settlement: CreditSettlement.customerCredit,
      ),
      originalInvoice: original,
    );
    final byInvoice =
        await ReturnService.getNotesForInvoices(['i1', 'no-such-invoice']);
    expect(byInvoice.keys, ['i1']);
    expect(byInvoice['i1']!.single.id, 'cn1');
    expect(await ReturnService.getNotesForInvoices([]), isEmpty);
  });

  test('getCustomerCreditSources names the credit note and its invoice',
      () async {
    final original = await seedPaidInvoice(stock: 50, qty: 10);
    await ReturnService.createCreditNote(
      creditNote: _creditNote(
        id: 'cn1',
        original: original,
        items: [_item(original.items.first.product, 3)],
        settlement: CreditSettlement.customerCredit,
      ),
      originalInvoice: original,
    );
    final sources = await ReturnService.getCustomerCreditSources(
        customerId: 'c1', currencyCode: 'INR');
    expect(sources, hasLength(1));
    expect(sources.single.noteNumber, 'CN-cn1');
    expect(sources.single.againstNumber, original.invoiceNumber);
    expect(
        sources.single.remaining,
        await ReturnService.getRemainingCustomerCredit(
            customerId: 'c1', currencyCode: 'INR'));
    expect(
        await ReturnService.getCustomerCreditSources(
            customerId: 'c1', currencyCode: 'USD'),
        isEmpty);
  });
}

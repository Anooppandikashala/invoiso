// invoices.total_amount (v67, Issues.md #155): every way of saving a document
// stores the total the model shows, and the list filters read it.
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/payment_service.dart';
import 'package:invoiso/database/return_service.dart';
import 'package:invoiso/models/additional_cost.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/invoice_list_filter.dart';
import 'package:invoiso/models/product.dart';

void main() {
  late Database db;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });
  setUp(() async {
    db = await openDatabase(inMemoryDatabasePath,
        version: DatabaseHelper().dbVersion,
        onCreate: (d, v) => DatabaseHelper().createDbForTest(d, v));
    DatabaseHelper.setTestDatabase(db);
  });
  tearDown(() async {
    DatabaseHelper.setTestDatabase(null);
    await db.close();
  });

  final customer = Customer(
      id: 'c1', name: 'Test', email: '', phone: '', address: '', gstin: '');
  InvoiceItem line(double price, {double qty = 1}) => InvoiceItem(
      product: Product(id: 'p', name: 'P', description: '', price: price, stock: 0,
          hsncode: '', tax_rate: 18, priceIncludesTax: true),
      quantity: qty, discount: 5, discountIsPercent: true);
  Invoice doc(String id, {String type = 'Invoice', double price = 100, bool draft = false,
          String? from, DateTime? due, List<InvoiceItem>? items}) =>
      Invoice(id: id, invoiceNumber: id, customer: customer, type: type, isDraft: draft,
          date: DateTime(2026, 12, 1), dueDate: due, taxMode: TaxMode.perItem,
          invoiceDiscountValue: 10, convertedFromInvoiceId: from,
          additionalCosts: const [AdditionalCost(label: 'Freight', amount: 40, taxable: true, taxRate: 18)],
          items: items ?? [line(price), line(33.33, qty: 2.5)]);

  Future<void> check(String id, Invoice expected) async {
    final row = (await db.query('invoices', where: 'id = ?', whereArgs: [id])).single;
    expect(row['total_amount'], closeTo(expected.total, 1e-9), reason: id);
    expect(row['total_amount'], closeTo((await InvoiceService.getInvoiceById(id))!.total, 1e-9));
  }

  test('every document type, edits, drafts, conversion, credit and debit notes', () async {
    for (final type in ['Invoice', 'Quotation', 'Receipt', 'Delivery Note']) {
      await InvoiceService.insertInvoice(doc(type, type: type));
      await check(type, doc(type));
    }
    for (final type in ['Invoice', 'Quotation', 'Delivery Note']) {
      await InvoiceService.updateInvoice(doc(type, type: type, price: 250));
      await check(type, doc(type, price: 250));
    }
    await InvoiceService.insertInvoice(doc('d', draft: true));
    await check('d', doc('d'));
    await InvoiceService.updateInvoice(doc('d', price: 70));
    await check('d', doc('d', price: 70));
    await InvoiceService.insertInvoice(doc('conv', from: 'Quotation', price: 80));
    await check('conv', doc('conv', price: 80));

    final original = (await InvoiceService.getInvoiceById('Invoice'))!;
    final cn = doc('cn', type: 'Credit Note', price: 20)
      ..originalInvoiceId = 'Invoice'
      ..creditSettlement = CreditSettlement.customerCredit;
    await ReturnService.createCreditNote(creditNote: cn, originalInvoice: original);
    await check('cn', cn);
    final dn = doc('dn', type: 'Debit Note', price: 15)..originalInvoiceId = 'Invoice';
    await ReturnService.createDebitNote(debitNote: dn, originalInvoice: original);
    await check('dn', dn);
  });

  test('balance filters: unpaid, partial, paid, zero total, write-off, declined', () async {
    final past = DateTime.now().subtract(const Duration(days: 9));
    Future<void> add(String id, {double? pay, bool writeOff = false, List<InvoiceItem>? items}) async {
      final inv = Invoice(id: id, invoiceNumber: id, customer: customer, type: 'Invoice',
          date: DateTime(2026, 12, 1), dueDate: past, items: items ?? [
            InvoiceItem(product: Product(id: 'p', name: 'P', description: '', price: 100,
                stock: 0, hsncode: '', tax_rate: 0), quantity: 1)]);
      await InvoiceService.insertInvoice(inv);
      if (pay != null) {
        await PaymentService.addPayment(invoice: inv, amountPaid: pay, datePaid: past);
      }
      if (writeOff) {
        await PaymentService.writeOff(
            invoice: (await InvoiceService.getInvoiceById(id))!, date: past);
      }
    }

    await add('1unpaid');
    await add('2partial', pay: 40);
    await add('3paid', pay: 100);
    await add('4almost', pay: 99.996); // within half a paisa: paid
    await add('5writeoff', pay: 40, writeOff: true);
    await add('6zero', items: []);
    await add('7declined');
    await db.update('invoices', {'status': 'declined'}, where: "id = '7declined'");

    Future<List<String>> ids(InvoiceListFilter f) async {
      final all = [for (final i in await InvoiceService.getInvoicesPaginated(
          filterType: 'Invoice', orderAscending: true, filter: f)) i.id];
      expect(await InvoiceService.getInvoiceCount(filterType: 'Invoice', filter: f), all.length);
      return all;
    }

    expect(await ids(const InvoiceListFilter(paymentStatus: 'unpaid')), ['1unpaid', '6zero']);
    expect(await ids(const InvoiceListFilter(paymentStatus: 'partial')), ['2partial']);
    expect(await ids(const InvoiceListFilter(paymentStatus: 'paid')),
        ['3paid', '4almost', '5writeoff']);
    expect(await ids(const InvoiceListFilter(dueDate: 'overdue')), ['1unpaid', '2partial']);
    expect(await ids(const InvoiceListFilter(hidePaid: true)),
        ['1unpaid', '2partial', '7declined']);
  });

  test('hideDrafts leaves drafts out before the page limit', () async {
    for (var n = 1; n <= 6; n++) {
      await InvoiceService.insertInvoice(Invoice(id: '$n', customer: customer, type: 'Invoice',
          date: DateTime(2026, 12, n), items: [], isDraft: n > 3)); // newest are drafts
    }
    final page = await InvoiceService.getInvoicesPaginated(
        pageSize: 3, filter: const InvoiceListFilter(hideDrafts: true));
    expect([for (final i in page) i.id], ['3', '2', '1']);
  });

  test('same name or date: pages neither repeat nor skip an invoice', () async {
    for (var i = 10; i < 40; i++) {
      await InvoiceService.insertInvoice(doc('$i', items: []));
    }
    for (final by in ['customer_name', 'date']) {
      final seen = [
        for (var p = 0; p < 6; p++)
          for (final i in await InvoiceService.getInvoicesPaginated(
              page: p, pageSize: 5, orderBy: by, filterType: 'Invoice')) i.id,
      ];
      expect(seen, [for (var i = 10; i < 40; i++) '$i'], reason: by);
    }
  });
}

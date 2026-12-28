// App review fixes (Issues.md #143, #145, #147), database side: a bill and its
// stock are saved together or not at all, dashboard overdue list + count,
// suppliers re-read per company.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/payment_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/database/purchase_bill_service.dart';
import 'package:invoiso/database/return_service.dart';
import 'package:invoiso/database/supplier_service.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/purchase_bill.dart';
import 'package:invoiso/models/purchase_bill_item.dart';
import 'package:invoiso/models/supplier.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/providers/supplier_provider.dart';

void main() {
  late Database db;
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Future<Database> openDb() => databaseFactory.openDatabase(
        inMemoryDatabasePath,
        options: OpenDatabaseOptions(
          version: DatabaseHelper().dbVersion,
          onCreate: (d, v) => DatabaseHelper().createDbForTest(d, v),
          singleInstance: false,
        ),
      );

  setUp(() async {
    db = await openDb();
    DatabaseHelper.setTestDatabase(db);
  });
  tearDown(() async {
    DatabaseHelper.setTestDatabase(null);
    await db.close();
  });

  final customer = Customer(
      id: 'c1', name: 'Customer', email: '', phone: '', address: '', gstin: '');
  Product product(String id) => Product(
      id: id, name: id, description: '', price: 100, stock: 50, hsncode: '', tax_rate: 0);

  Invoice sale(String id, double qty,
          {String type = 'Invoice', DateTime? due, CreditSettlement? settlement}) =>
      Invoice(
          id: id, invoiceNumber: id, customer: customer, date: DateTime(2026, 1, 1),
          dueDate: due, type: type, creditSettlement: settlement, items: [
        InvoiceItem(id: '$id-1', product: product('good'), quantity: qty),
        InvoiceItem(id: '$id-2', product: product('bad'), quantity: qty),
      ]);
  PurchaseBill bill(double qty) => PurchaseBill(
          id: 'b1', supplierName: 'S', billDate: DateTime(2026, 1, 1), items: [
        for (final p in ['good', 'bad'])
          PurchaseBillItem(id: 'b-$p', productId: p, productName: p, quantity: qty, costPerUnit: 10),
      ]);

  // Everything a save touches, to compare before / after a failed one.
  Future<Map<String, Object?>> snapshot() async => {
        for (final t in [
          'invoices', 'invoice_items', 'products', 'product_batches', 'stock_transactions',
          'purchase_bills', 'purchase_bill_items', 'customer_credits'
        ])
          t: (await db.query(t, orderBy: 'rowid')).map((r) => r.toString()).toList(),
      };

  // Stock of 'bad' (always the last line) can't be written: like a crash
  // after the first line's stock.
  Future<void> expectNothingSaved(Future<void> Function() save) async {
    await db.execute("CREATE TRIGGER fail BEFORE UPDATE OF stock ON products "
        "WHEN OLD.id = 'bad' BEGIN SELECT RAISE(ABORT, 'stock failed'); END");
    final before = await snapshot();
    await expectLater(save(), throwsA(isA<DatabaseException>()));
    expect(await snapshot(), before);
    await db.execute('DROP TRIGGER fail');
    await save(); // and goes through once stock can be written
  }

  Future<List<int>> stocks() async => [
        for (final p in ['good', 'bad']) (await ProductService.getProductById(p))!.stock,
      ];

  for (final batches in [false, true]) {
    group(batches ? 'batch-wise stock' : 'plain stock', () {
      setUp(() async {
        await ProductService.insertProduct(product('good'));
        await ProductService.insertProduct(product('bad'));
        if (batches) await BatchService.enableMode();
      });

      test('new invoice, then edit', () async {
        await expectNothingSaved(() => InvoiceService.insertInvoice(sale('i1', 5)));
        expect(await stocks(), [45, 45]);
        await expectNothingSaved(() => InvoiceService.updateInvoice(sale('i1', 8)));
        expect(await stocks(), [42, 42]);
      });

      test('purchase bill: new, edit, delete, restore', () async {
        await expectNothingSaved(() => PurchaseBillService.insertPurchaseBill(bill(5)));
        expect(await stocks(), [55, 55]);
        await expectNothingSaved(() => PurchaseBillService.updatePurchaseBill(bill(7)));
        expect(await stocks(), [57, 57]);
        await expectNothingSaved(() => PurchaseBillService.softDeletePurchaseBill('b1'));
        expect(await stocks(), [50, 50]);
        await expectNothingSaved(() => PurchaseBillService.restorePurchaseBill('b1'));
        expect(await stocks(), [57, 57]);
      });

      test('credit note: new, void', () async {
        final note = sale('cn1', 5,
            type: 'Credit Note', settlement: CreditSettlement.customerCredit);
        await expectNothingSaved(() => ReturnService.createCreditNote(creditNote: note));
        expect(await stocks(), [55, 55]);
        await expectNothingSaved(() => ReturnService.voidCreditNote('cn1'));
        expect(await stocks(), [50, 50]);
      });
    });
  }

  test('dashboard overdue: all counted, oldest 10 listed, paid ones skipped', () async {
    // 54 sales of 1 each: seed enough stock for the negative-stock floor.
    await ProductService.insertProduct(product('good')..stock = 500);
    await ProductService.insertProduct(product('bad')..stock = 500);
    for (var i = 0; i < 40; i++) {
      final old = sale('paid$i', 1, due: DateTime(2020, 1, 1 + i));
      await InvoiceService.insertInvoice(old);
      await PaymentService.addPayment(
          invoice: old, amountPaid: old.total, datePaid: DateTime(2020, 6, 1));
    }
    for (var i = 11; i >= 0; i--) {
      await InvoiceService.insertInvoice(sale('late$i', 1, due: DateTime(2021, 1, 1 + i)));
    }
    await InvoiceService.insertInvoice(
        sale('future', 1, due: DateTime.now().add(const Duration(days: 5))));
    await InvoiceService.insertInvoice(sale('noDue', 1));

    final f = await InvoiceService.getDashboardFinancials(currencyCode: 'INR');
    expect(f.overdueCount, 12);
    expect(f.overdue.map((i) => i.id), [for (var i = 0; i < 10; i++) 'late$i']);
    expect(f.overdue.first.outstandingBalance, 200);
    expect([f.count, f.outstanding], [54, 14 * 200.0]);
  });

  test('suppliers are re-read after a company switch', () async {
    await SupplierService.insertSupplier(Supplier(id: 'a', name: 'Company A supplier'));
    final container = ProviderContainer(overrides: sqliteRepositoryOverrides);
    addTearDown(container.dispose);
    // One purchase bill form: watches the list while it is open.
    Future<List<String>> openForm() async {
      final sub = container.listen(suppliersProvider, (_, __) {});
      final names = (await container.read(suppliersProvider.future)).map((s) => s.name).toList();
      sub.close();
      await container.pump();
      return names;
    }

    expect(await openForm(), ['Company A supplier']);
    final other = await openDb();
    addTearDown(other.close);
    DatabaseHelper.setTestDatabase(other);
    await SupplierService.insertSupplier(Supplier(id: 'b', name: 'Company B supplier'));
    expect(await openForm(), ['Company B supplier']);
  });
}

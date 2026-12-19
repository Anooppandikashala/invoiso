// Write-off UI in the payment dialog (PaymentCollectionBadDebtPlan.md B2):
// Write off → confirm with reason → "Written off"; Cancel write-off → balance
// back. Real in-memory sqflite_common_ffi DB.
import 'package:flutter/material.dart';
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
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/widgets/apply_payment_dialog.dart';

void main() {
  late Database db;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 20; i++) {
      await tester
          .runAsync(() => Future.delayed(const Duration(milliseconds: 20)));
      await tester.pump();
    }
  }

  testWidgets('write off with reason, then cancel write-off', (tester) async {
    final product = Product(
        id: 'p1', name: 'Widget', description: '', price: 1, stock: 0,
        hsncode: '', tax_rate: 0, unlimitedStock: true);
    late Invoice inv;
    await tester.runAsync(() async {
      db = await databaseFactory.openDatabase(inMemoryDatabasePath,
          options: OpenDatabaseOptions(
            version: DatabaseHelper().dbVersion,
            onCreate: (d, v) => DatabaseHelper().createDbForTest(d, v),
          ));
      DatabaseHelper.setTestDatabase(db);
      await ProductService.insertProduct(product);
      await InvoiceService.insertInvoice(Invoice(
        id: 'i1',
        invoiceNumber: 'i1',
        customer: Customer(
            id: 'c1', name: 'Ramesh Stores', email: '', phone: '',
            address: '', gstin: ''),
        items: [InvoiceItem(product: product, quantity: 300)],
        date: DateTime.now(),
        type: 'Invoice',
        taxMode: TaxMode.perItem,
      ));
      inv = (await InvoiceService.getInvoiceById('i1'))!;
      await PaymentService.addPayment(
          invoice: inv, amountPaid: 200, datePaid: DateTime.now(),
          paymentMethod: 'Cash');
    });
    addTearDown(() async {
      DatabaseHelper.setTestDatabase(null);
      await tester.runAsync(db.close);
    });
    tester.view.physicalSize = const Size(1400, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
            body: ApplyPaymentDialog(
                invoice: inv,
                // M2: payment actions are gated on the acting user.
                currentUser: User(
                    id: 'admin-1',
                    username: 'admin',
                    password: '',
                    userType: 'admin'),
                onPaymentRecorded: () {})),
      ),
    ));
    await settle(tester);
    expect(find.text('Written off'), findsNothing);

    // Write off → confirm sheet with the balance, reason entered.
    await tester.tap(find.text('Write off'));
    await settle(tester);
    expect(find.textContaining('100.00 will be closed as bad debt'),
        findsOneWidget);
    await tester.enterText(
        find.widgetWithText(TextField, 'Reason (optional)'), 'Shop closed');
    await tester.tap(find.text('Write off').last);
    await settle(tester);

    // Card + history method label; banner says part was received.
    expect(find.text('Written off'), findsNWidgets(2));
    expect(find.text('Partly written off'), findsOneWidget);
    expect(find.text('Shop closed'), findsOneWidget);
    expect(find.text('Write off'), findsNothing);
    // Real payments can't be deleted until the write-off is cancelled (D5).
    expect(find.byTooltip('Delete payment'), findsNothing);
    var back = await tester
        .runAsync(() => InvoiceService.getInvoiceById('i1'));
    expect(back!.writtenOff, 100);
    expect(back.amountPaid, 200);
    expect(back.payments.singleWhere((p) => p.isWriteOff).notes, 'Shop closed');

    // Cancel write-off → balance outstanding again.
    await tester.tap(find.byTooltip('Cancel write-off'));
    await settle(tester);
    await tester.tap(find.text('Cancel write-off').last);
    await settle(tester);
    expect(find.text('Written off'), findsNothing);
    expect(find.text('Partly written off'), findsNothing);
    expect(find.text('Write off'), findsOneWidget);
    expect(find.byTooltip('Delete payment'), findsOneWidget);
    back = await tester.runAsync(() => InvoiceService.getInvoiceById('i1'));
    expect(back!.isWrittenOff, isFalse);
    expect(back.outstandingBalance, 100);
  });
}

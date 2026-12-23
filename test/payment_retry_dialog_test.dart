// Payment dialog: Record Payment pressed again after a lost connection
// (cloud) sends the same request id, so the repository can tell it's the same
// payment; a success or any other error starts a new one.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/invoice_payment.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/providers/repositories.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:invoiso/widgets/apply_payment_dialog.dart';

/// Records the request ids; fails the next call with [failWith].
class _Payments extends SqlitePaymentRepository {
  final requestIds = <String?>[];
  Object? failWith;

  @override
  Future<InvoicePayment> addPayment({
    required Invoice invoice,
    required double amountPaid,
    required DateTime datePaid,
    String? paymentMethod,
    String? notes,
    String? requestId,
  }) {
    requestIds.add(requestId);
    final e = failWith;
    failWith = null;
    if (e != null) throw e;
    return super.addPayment(
        invoice: invoice, amountPaid: amountPaid, datePaid: datePaid,
        paymentMethod: paymentMethod, notes: notes, requestId: requestId);
  }
}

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

  testWidgets('same request id after a lost connection, new one otherwise',
      (tester) async {
    final product = Product(
        id: 'p1', name: 'Widget', description: '', price: 100, stock: 0,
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
        items: [InvoiceItem(product: product, quantity: 10)],
        date: DateTime.now(),
        type: 'Invoice',
        taxMode: TaxMode.perItem,
      ));
      inv = (await InvoiceService.getInvoiceById('i1'))!;
    });
    addTearDown(() async {
      DatabaseHelper.setTestDatabase(null);
      await tester.runAsync(db.close);
    });
    tester.view.physicalSize = const Size(1400, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final payments = _Payments();
    await tester.pumpWidget(ProviderScope(
      overrides: [
        ...sqliteRepositoryOverrides,
        paymentRepositoryProvider.overrideWithValue(payments),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
            body: ApplyPaymentDialog(
                invoice: inv,
                // M2: the dialog needs the acting user for write-offs.
                currentUser: User(
                    id: 'admin-1',
                    username: 'admin',
                    password: '',
                    userType: 'admin'),
                onPaymentRecorded: () {})),
      ),
    ));
    await settle(tester);

    Future<void> record(String amount) async {
      await tester.enterText(find.byType(TextFormField).first, amount);
      await tester.tap(find.text('Record Payment').last); // the button
      await settle(tester);
    }

    // Lost connection → Record again → same request id.
    payments.failWith = http.ClientException('Connection lost');
    await record('100');
    await record('100');
    expect(payments.requestIds, hasLength(2));
    expect(payments.requestIds[0], isNotNull);
    expect(payments.requestIds[1], payments.requestIds[0]);

    // After a success the next payment is a new request.
    await record('100');
    expect(payments.requestIds[2], isNot(payments.requestIds[0]));

    // Any other error: nothing saved, the next try is new too.
    payments.failWith = Exception('disk full');
    await record('100');
    await record('100');
    expect(payments.requestIds[4], isNot(payments.requestIds[3]));
  });
}

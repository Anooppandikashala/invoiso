// Invoice form: a Save whose reply was lost (cloud: internet dropped after the
// server saved) — pressing Save again reuses the same id + number, so the
// invoice is never saved twice and no number is skipped.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/customer_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/providers/repositories.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_registry_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_attachment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_return_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/screens/create_invoice_screen_v2.dart';
import 'package:invoiso/services/backend_services.dart';

/// Saves for real, then fails like a lost reply ([saveFirst]), or fails before
/// saving (nothing sent) — once.
class _FlakyInvoices extends SqliteInvoiceRepository {
  bool failNext = false;
  bool saveFirst = true;
  Object? failWith;
  final attempts = <(String, String?)>[];

  @override
  Future<void> insertInvoice(Invoice invoice) async {
    attempts.add((invoice.id, invoice.invoiceNumber));
    if (failNext) {
      failNext = false;
      if (saveFirst) await super.insertInvoice(invoice);
      throw failWith ?? http.ClientException('Connection lost before the server replied.');
    }
    return super.insertInvoice(invoice);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;
  final flaky = _FlakyInvoices();

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_save_retry_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
    await DatabaseHelper().switchToFile('save_retry_test.db');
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

  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });

  final product = Product(
      id: 'p1', name: 'Widget', description: '', price: 100, stock: 50,
      hsncode: '', tax_rate: 0);
  final customer = Customer(
      id: 'c1', name: 'Test Customer', email: '', phone: '', address: '', gstin: '');

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 60; i++) {
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 50)));
      await tester.pump();
    }
  }

  Future<void> openClone(WidgetTester tester, Invoice inv) async {
    tester.view.physicalSize = const Size(1800, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        ...sqliteRepositoryOverrides,
        invoiceRepositoryProvider.overrideWithValue(flaky),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
            body: CreateInvoiceScreenV2(
                key: UniqueKey(), cloneFrom: inv, cloneType: 'Invoice')),
      ),
    ));
    await settle(tester);
  }

  Future<void> save(WidgetTester tester) async {
    await tester.tap(find.byIcon(Icons.save_outlined));
    await tester.pump();
    await settle(tester);
  }

  Future<List<Invoice>> sales() async =>
      (await InvoiceService.getAllInvoices()).where((i) => i.id != 's0').toList();

  late Invoice source;

  testWidgets('saved but reply lost: Save again keeps the one saved invoice',
      (tester) async {
    source = (await tester.runAsync(() async {
      await ProductService.insertProduct(product);
      await CustomerService.insertCustomer(customer);
      await InvoiceService.insertInvoice(Invoice(
        id: 's0', invoiceNumber: 's0', customer: customer,
        items: [InvoiceItem(product: product, quantity: 1)],
        date: DateTime(2026, 12, 19), type: 'Invoice'));
      return (await InvoiceService.getInvoiceById('s0'))!;
    }))!;
    await openClone(tester, source);

    flaky..failNext = true..saveFirst = true;
    await save(tester);
    expect(find.textContaining('Connection lost'), findsOneWidget);
    expect((await tester.runAsync(sales))!, hasLength(1));
    // Dismiss the error (snackbars queue; the fake clock never times it out).
    tester.state<ScaffoldMessengerState>(find.byType(ScaffoldMessenger)).removeCurrentSnackBar();
    await tester.pump();

    await save(tester);
    expect(flaky.attempts, hasLength(1)); // not sent again
    expect(find.textContaining('was already saved by your earlier try'), findsOneWidget);
    final saved = (await tester.runAsync(sales))!;
    expect(saved, hasLength(1)); // no duplicate
    expect(saved.single.id, flaky.attempts.single.$1);
    expect((await tester.runAsync(() => ProductService.getProductById('p1')))!.stock,
        48); // s0 + the one sale
  });

  testWidgets('never sent: Save again sends the same id and number',
      (tester) async {
    flaky.attempts.clear();
    await openClone(tester, source);

    flaky..failNext = true..saveFirst = false;
    await save(tester);
    expect((await tester.runAsync(sales))!, hasLength(1)); // only the first test's

    await save(tester);
    expect(flaky.attempts, hasLength(2));
    expect(flaky.attempts[1], flaky.attempts[0]); // same id + number
    expect(find.textContaining('was already saved'), findsNothing);
    final saved = (await tester.runAsync(sales))!;
    expect(saved, hasLength(2));
    expect(saved.map((i) => i.id), contains(flaky.attempts[0].$1));
  });

  testWidgets('other errors: nothing held, the next Save numbers afresh',
      (tester) async {
    flaky.attempts.clear();
    flaky.failWith = Exception('disk full');
    await openClone(tester, source);
    flaky..failNext = true..saveFirst = false;
    await save(tester);
    expect(find.textContaining('disk full'), findsOneWidget);
    tester.state<ScaffoldMessengerState>(find.byType(ScaffoldMessenger)).removeCurrentSnackBar();
    await tester.pump();
    await save(tester);
    expect(flaky.attempts, hasLength(2));
    expect(find.textContaining('was already saved'), findsNothing);
    expect((await tester.runAsync(sales))!, hasLength(3));
  });
}

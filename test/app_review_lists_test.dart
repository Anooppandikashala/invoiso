// App review fixes (Issues.md #153, #156, #158): slow or failed list loads.
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/providers/repositories.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_attachment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_registry_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_return_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/services/backend_services.dart';
import 'package:invoiso/screens/reports_screen.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/database/customer_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/database/supplier_service.dart';
import 'package:invoiso/models/invoice_list_filter.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/models/supplier.dart';
import 'package:invoiso/models/report_models.dart';
import 'package:invoiso/repositories/sqlite/sqlite_product_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_report_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_supplier_repository.dart';
import 'package:invoiso/screens/create_invoice_screen_v2.dart';
import 'package:invoiso/screens/customer_management_screen_v2.dart';
import 'package:invoiso/screens/dashboard_screen.dart';
import 'package:invoiso/screens/invoice_management_screen_v2.dart';
import 'package:invoiso/screens/settings/invoice_settings_screen_v2.dart';
import 'package:invoiso/screens/supplier_management_screen.dart';
import 'package:invoiso/widgets/apply_payment_dialog.dart';
import 'package:invoiso/models/invoice_payment.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_app_review_lists_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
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

  var dbNo = 0;
  final admin = User(id: 'u1', username: 'admin', password: '', userType: 'admin');

  Future<void> settle(WidgetTester tester, [int passes = 20]) async {
    for (var i = 0; i < passes; i++) {
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 50)));
      await tester.pump();
    }
  }

  Future<void> pumpScreen(WidgetTester tester, Widget screen,
      {List<Override> overrides = const []}) async {
    // The test font draws wide boxes: ignore overflow, check behaviour.
    final onError = FlutterError.onError;
    FlutterError.onError = (d) {
      if (!d.exceptionAsString().contains('overflowed')) onError?.call(d);
    };
    addTearDown(() => FlutterError.onError = onError);
    tester.view.physicalSize = const Size(1800, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: [...sqliteRepositoryOverrides, ...overrides],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: screen),
      ),
    ));
  }

  Future<void> freshDb() => DatabaseHelper().switchToFile('lists_${dbNo++}.db');

  Customer customer(String id) => Customer(
      id: id, name: 'Customer $id', email: '', phone: '', address: '', gstin: '');
  Product product(String name) => Product(
      id: name, name: name, description: '', price: 10, stock: 50, hsncode: '', tax_rate: 0);
  Invoice invoice(String id, Customer c, {String currency = 'INR', double price = 10}) => Invoice(
      id: id, customer: c, date: DateTime.now(), type: 'Invoice',
      currencyCode: currency, currencySymbol: currency,
      items: [InvoiceItem(product: product('Pen')..price = price, quantity: 1)]);

  testWidgets('suppliers: slow old search never replaces the new one; emptied last page steps back',
      (tester) async {
    await tester.runAsync(() async {
      await freshDb();
      for (var i = 10; i < 61; i++) {
        await SupplierService.insertSupplier(Supplier(id: 's$i', name: 'Supplier $i'));
      }
    });
    final repo = _SlowSuppliers();
    await pumpScreen(tester, SupplierManagementScreen(user: admin),
        overrides: [supplierRepositoryProvider.overrideWithValue(repo)]);
    await settle(tester);
    Future<void> search(String q) async {
      await tester.enterText(find.byType(TextField).first, q);
      await tester.pump(const Duration(seconds: 1));
      await settle(tester, 5);
    }

    await search('Supplier 1'); // hangs
    await search('Supplier 2');
    expect(find.text('Supplier 20'), findsOneWidget);
    repo.gate.complete();
    await settle(tester);
    expect(find.text('Supplier 20'), findsOneWidget);
    expect(find.text('Supplier 10'), findsNothing);

    await search('Supplier');
    final next = find.byIcon(Icons.chevron_right);
    while (tester.widget<IconButton>(
            find.ancestor(of: next, matching: find.byType(IconButton))).onPressed != null) {
      await tester.tap(next);
      await settle(tester, 8);
    }
    expect(find.text('Supplier 60'), findsOneWidget);
    await tester.runAsync(() async {
      final db = await DatabaseHelper().database;
      await db.delete('suppliers', where: "name > 'Supplier 12'");
    });
    await tester.tap(find.byIcon(Icons.chevron_left)); // that page is empty now
    await settle(tester);
    expect(find.text('Supplier 10'), findsOneWidget);
  });

  testWidgets('invoices: slow old search never replaces the new one', (tester) async {
    await tester.runAsync(() async {
      await freshDb();
      for (final id in ['alpha', 'beta']) {
        await CustomerService.insertCustomer(customer(id));
        await InvoiceService.insertInvoice(invoice(id, customer(id)));
      }
    });
    final repo = _SlowInvoices('alpha');
    await pumpScreen(
        tester,
        InvoiceManagementScreenV2(
            onEditInvoice: (_) {}, onCloneInvoice: (_, __) {}, user: admin, filterType: 'Invoice'),
        overrides: [invoiceRepositoryProvider.overrideWithValue(repo)]);
    await settle(tester);
    for (final q in ['alpha', 'beta']) {
      await tester.enterText(find.byType(TextField).first, q);
      await tester.pump(const Duration(seconds: 1));
      await settle(tester, 8);
    }
    repo.gate.complete();
    await settle(tester);
    expect(find.text('Customer beta'), findsWidgets);
    expect(find.text('Customer alpha'), findsNothing);
  });

  testWidgets('customers: rows show before the balances; changed currency wins', (tester) async {
    await tester.runAsync(() async {
      await freshDb();
      await CustomerService.insertCustomer(customer('a'));
      await InvoiceService.insertInvoice(invoice('i1', customer('a'), price: 111));
      await InvoiceService.insertInvoice(invoice('i2', customer('a'), currency: 'USD', price: 222));
    });
    final repo = _SlowReports();
    await pumpScreen(tester, CustomerManagementScreenV2(user: admin),
        overrides: [reportRepositoryProvider.overrideWithValue(repo)]);
    await settle(tester);
    expect(find.text('Customer a'), findsWidgets);
    expect(find.text('…'), findsOneWidget); // not "—": still unknown
    await tester.tap(find.byTooltip('Outstanding currency'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('USD').last);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await settle(tester);
    expect(find.textContaining('222'), findsWidgets);
    repo.gate.complete(); // INR answers last
    await settle(tester);
    expect(find.textContaining('222'), findsWidgets);
    expect(find.textContaining('111'), findsNothing);
  });

  testWidgets('invoice form: Enter while the search runs takes the typed product', (tester) async {
    await tester.runAsync(() async {
      await freshDb();
      for (final n in ['Apple', 'Banana']) {
        await ProductService.insertProduct(product(n));
      }
    });
    final repo = _SlowProducts('Banana');
    await pumpScreen(tester, const CreateInvoiceScreenV2(),
        overrides: [productRepositoryProvider.overrideWithValue(repo)]);
    await settle(tester);
    final search = find.widgetWithText(TextField, 'Search & add a product or service (Ctrl+F)');
    await tester.tap(search);
    await tester.enterText(search, 'Apple');
    await tester.pump(const Duration(seconds: 1));
    await settle(tester);
    await tester.enterText(search, 'Banana');
    await tester.pump(const Duration(milliseconds: 500)); // its search runs, not answered yet
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await settle(tester, 5);
    expect(find.byType(AlertDialog), findsNothing);
    repo.gate.complete();
    await settle(tester);
    expect(find.textContaining('Apple'), findsNothing);
    expect(find.textContaining('Banana'), findsWidgets);
    await tester.pump(const Duration(seconds: 10));
  });

  group('a failed load offers Retry', () {
    final retry = find.text('Retry');

    Future<void> failThenRetry(WidgetTester tester, Widget screen, _Failing f, Finder loaded) async {
      await tester.runAsync(freshDb);
      await pumpScreen(tester, screen, overrides: [f.override]);
      await settle(tester);
      expect(retry, findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(loaded, findsNothing);
      f.fail = false;
      await tester.tap(retry);
      await settle(tester);
      expect(retry, findsNothing);
      expect(loaded, findsWidgets);
    }

    testWidgets('dashboard', (tester) async {
      await failThenRetry(tester,
          DashboardHome(onEditInvoice: (_) {}, onCloneInvoice: (_, __) {}, user: admin),
          _Failing.settings(), find.byType(SingleChildScrollView));
    });
    testWidgets('reports', (tester) async {
      await failThenRetry(tester, const ReportsScreen(), _Failing.reports(),
          find.byWidgetPredicate((w) => w is Text && (w.data ?? '').contains('Collected')));
    });
    testWidgets('invoice settings: the form with default values is not offered', (tester) async {
      await failThenRetry(tester, const InvoiceSettingsScreenV2(), _Failing.settings(),
          find.byType(Switch));
    });
    testWidgets('payment dialog', (tester) async {
      await failThenRetry(tester, ApplyPaymentDialog(
          invoice: invoice('x', customer('a')), onPaymentRecorded: () {}, currentUser: admin),
          _Failing.payments(), find.byType(TextField));
    });

    testWidgets('payment saved but the reload fails: no second payment on the old balance',
        (tester) async {
      final inv = invoice('x', customer('a'), price: 100);
      await tester.runAsync(() async {
        await freshDb();
        await InvoiceService.insertInvoice(inv);
      });
      final f = _Failing.payments()..fail = false;
      await pumpScreen(tester, ApplyPaymentDialog(invoice: inv, onPaymentRecorded: () => f.fail = true, currentUser: admin),
          overrides: [f.override]);
      await settle(tester);
      final l10n = lookupAppLocalizations(const Locale('en'));
      final pay = find.ancestor(
          of: find.text(l10n.actionRecordPayment),
          matching: find.byWidgetPredicate((w) => w is ElevatedButton));
      await tester.enterText(find.byType(TextField).first, '40');
      await tester.tap(pay);
      await settle(tester);
      expect(retry, findsOneWidget);
      expect(pay, findsNothing);
      expect(find.byType(SnackBar), findsNothing);
      f.fail = false;
      await tester.tap(retry);
      await settle(tester);
      expect(pay, findsOneWidget);
      expect(find.widgetWithText(TextField, '60.00'), findsOneWidget);
    });

    testWidgets('reports: aging error still there after visiting another tab', (tester) async {
      await tester.runAsync(freshDb);
      final f = _Failing.reports();
      await pumpScreen(tester, const ReportsScreen(), overrides: [f.override]);
      await settle(tester);
      final l10n = lookupAppLocalizations(const Locale('en'));
      await tester.tap(find.text(l10n.reportsNavReceivablesLabel).first);
      await settle(tester);
      await tester.tap(find.text(l10n.reportsAgingSummaryTab).first);
      await settle(tester);
      expect(retry, findsOneWidget);
      await tester.tap(find.text('Tax').first);
      await settle(tester);
      await tester.tap(find.text(l10n.reportsNavReceivablesLabel).first);
      await settle(tester);
      expect(retry, findsOneWidget);
      f.fail = false;
      await tester.tap(retry);
      await settle(tester);
      expect(retry, findsNothing);
      expect(find.byType(CircularProgressIndicator), findsNothing);
    });
  });
}

class _Failing {
  bool fail = true;
  late final Override override;
  _Failing.settings() {
    override = settingsRepositoryProvider.overrideWithValue(_FailingSettings(this));
  }
  _Failing.reports() {
    override = reportRepositoryProvider.overrideWithValue(_FailingReports(this));
  }
  _Failing.payments() {
    override = paymentRepositoryProvider.overrideWithValue(_FailingPayments(this));
  }
  Future<T> run<T>(Future<T> Function() f) =>
      fail ? Future.error(Exception('disk I/O error')) : f();
}

class _FailingSettings extends SqliteSettingsRepository {
  final _Failing f;
  _FailingSettings(this.f);
  @override
  Future<CurrencyOption> getCurrency() => f.run(super.getCurrency);
}

class _FailingReports extends SqliteReportRepository {
  final _Failing f;
  _FailingReports(this.f);
  @override
  Future<int> getMissingCostItemCount(DateTime from, DateTime to, {required String currencyCode}) =>
      f.run(() => super.getMissingCostItemCount(from, to, currencyCode: currencyCode));
  @override
  Future<List<AgedReceivableSummaryRow>> getAgedReceivableSummary({required String currencyCode}) =>
      f.run(() => super.getAgedReceivableSummary(currencyCode: currencyCode));
}

class _FailingPayments extends SqlitePaymentRepository {
  final _Failing f;
  _FailingPayments(this.f);
  @override
  Future<List<InvoicePayment>> getPaymentsForInvoice(String invoiceId) =>
      f.run(() => super.getPaymentsForInvoice(invoiceId));
}

class _SlowSuppliers extends SqliteSupplierRepository {
  final gate = Completer<void>();
  @override
  Future<List<Supplier>> getSuppliersPaginated({required int offset, required int limit,
      String query = '', String orderBy = 'name', bool orderASC = true}) async {
    if (query == 'Supplier 1') await gate.future;
    return super.getSuppliersPaginated(
        offset: offset, limit: limit, query: query, orderBy: orderBy, orderASC: orderASC);
  }
}

class _SlowInvoices extends SqliteInvoiceRepository {
  final String slow;
  _SlowInvoices(this.slow);
  final gate = Completer<void>();
  @override
  Future<List<Invoice>> getInvoicesPaginated({int page = 0, int pageSize = 50,
      String searchQuery = '', String? filterType, String orderBy = 'id',
      bool orderAscending = false, String? customerId,
      InvoiceListFilter filter = const InvoiceListFilter()}) async {
    if (searchQuery == slow) await gate.future;
    return super.getInvoicesPaginated(page: page, pageSize: pageSize, searchQuery: searchQuery,
        filterType: filterType, orderBy: orderBy, orderAscending: orderAscending,
        customerId: customerId, filter: filter);
  }
}

class _SlowProducts extends SqliteProductRepository {
  final String slow;
  _SlowProducts(this.slow);
  final gate = Completer<void>();
  @override
  Future<List<Product>> getProductsPaginated({required int offset, required int limit,
      String query = '', String orderBy = 'name', bool orderASC = true, String? type}) async {
    if (query == slow) await gate.future;
    return super.getProductsPaginated(offset: offset, limit: limit, query: query,
        orderBy: orderBy, orderASC: orderASC, type: type);
  }
}

class _SlowReports extends SqliteReportRepository {
  final gate = Completer<void>();
  @override
  Future<Map<String, double>> getOutstandingByCustomer({required String currencyCode}) async {
    if (currencyCode == 'INR') await gate.future;
    return super.getOutstandingByCustomer(currencyCode: currencyCode);
  }
}

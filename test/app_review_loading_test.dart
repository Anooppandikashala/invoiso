// App review fixes (Issues.md #144 cash exchange, #148–152): loading problems.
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
import 'package:invoiso/database/purchase_bill_service.dart';
import 'package:invoiso/database/supplier_payment_service.dart';
import 'package:invoiso/domain/purchase_bill_calculator.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/purchase_bill.dart';
import 'package:invoiso/models/purchase_bill_item.dart';
import 'package:invoiso/models/cash_ledger_entry.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/repositories/sqlite/sqlite_cash_ledger_repository.dart';
import 'package:invoiso/screens/auth/login_screen.dart';
import 'package:invoiso/screens/cash_exchange_screen.dart';
import 'package:invoiso/screens/product_management_screen_v2.dart';
import 'package:invoiso/screens/purchase_bill_management_screen.dart';
import 'package:invoiso/screens/settings/pdf_settings_screen_v2.dart';
import 'package:invoiso/screens/settings/user_management_screen_v2.dart';
import 'package:invoiso/screens/splash_screen.dart';
import 'package:invoiso/services/pdf/pdf_table_widths.dart';
import 'package:file_picker/file_picker.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_app_review_loading_test');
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

  Future<void> freshDb() => DatabaseHelper().switchToFile('loading_${dbNo++}.db');

  PurchaseBill bill(int i, {bool draft = false}) => PurchaseBill(
      id: 'b${'$i'.padLeft(4, '0')}', supplierName: 'Supplier $i', billNumber: 'BN$i',
      billDate: DateTime(2026, 12, 20).subtract(Duration(days: i)), isDraft: draft,
      items: [PurchaseBillItem(productName: 'Item', quantity: 1, costPerUnit: 100)]);

  Future<void> pay(PurchaseBill b, double amount) => SupplierPaymentService.addPayment(
      bill: b, amountPaid: amount, datePaid: DateTime(2026, 12, 21));

  group('purchase bill status filter', () {
    test('page and count agree with the status shown on the bill', () async {
      await freshDb();
      // Newest first: 0–29 paid, 30–34 partial, 35–39 unpaid, 40–42 draft.
      for (var i = 0; i < 43; i++) {
        final b = bill(i, draft: i >= 40);
        await PurchaseBillService.insertPurchaseBill(b);
        if (i < 30) await pay(b, i.isEven ? 100 : 99.996); // within half a paisa
        if (i >= 30 && i < 35) await pay(b, i == 30 ? 99.99 : 40);
        if (i == 35) await pay(b, 0.004);
      }
      final all = await PurchaseBillService.getAllPurchaseBills();
      String statusOf(PurchaseBill b) => b.isDraft
          ? 'draft'
          : PurchaseBillCalculator.paymentStatus(total: b.total, paid: b.amountPaid).name;
      for (final (status, n) in [('paid', 30), ('partial', 5), ('unpaid', 5), ('draft', 3)]) {
        final expected = {for (final b in all) if (statusOf(b) == status) b.id};
        expect(expected.length, n, reason: status);
        final got = [
          for (var p = 0; p < 4; p++)
            ...await PurchaseBillService.getPurchaseBillsPaginated(
                page: p, pageSize: 10, status: status),
        ];
        expect(got.map((b) => b.id).toSet(), expected, reason: status);
        expect(got.length, n, reason: status);
        expect(await PurchaseBillService.getPurchaseBillCount(status: status), n);
      }
      expect(await PurchaseBillService.getPurchaseBillCount(), 43);
      expect(await PurchaseBillService.getPurchaseBillCount(status: 'paid', searchQuery: 'BN2'), 11);
    });

    testWidgets('bills from later pages show; an emptied last page steps back',
        (tester) async {
      await tester.runAsync(() async {
        await freshDb();
        for (var i = 0; i < 23; i++) {
          await PurchaseBillService.insertPurchaseBill(bill(i));
          if (i < 12) await pay(bill(i), 100);
        }
      });
      await pumpScreen(tester, PurchaseBillManagementScreen(user: admin));
      await settle(tester);
      final l10n = lookupAppLocalizations(const Locale('en'));
      await tester.tap(find.byIcon(Icons.filter_list));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.tap(find.widgetWithText(ChoiceChip, l10n.paymentStatusUnpaid));
      await tester.pump();
      await tester.tap(find.text(l10n.actionApply));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await settle(tester);
      expect(find.text('Supplier 12'), findsOneWidget);
      expect(find.text(l10n.purchaseBillMgmtTotalCountLabel(11)), findsOneWidget);
      // Page 2 has one bill; it gets paid elsewhere, then the list reloads.
      await tester.tap(find.byIcon(Icons.chevron_right));
      await settle(tester);
      expect(find.text('Supplier 22'), findsOneWidget);
      await tester.runAsync(() => pay(bill(22), 100));
      await tester.enterText(find.byType(TextField).first, 'Supplier');
      await tester.pump(const Duration(seconds: 1));
      await settle(tester);
      expect(find.text('Supplier 12'), findsOneWidget);
      expect(find.text(l10n.purchaseBillMgmtTotalCountLabel(10)), findsOneWidget);
    });
  });

  test('1,000 purchase bills: items and payments all loaded', () async {
    await freshDb();
    final db = await DatabaseHelper().database;
    final batch = db.batch();
    for (var i = 0; i < 1000; i++) {
      final id = 'b${'$i'.padLeft(4, '0')}';
      batch.insert('purchase_bills', {
        'id': id, 'supplier_name': 'S', 'bill_date': '2026-12-01T00:00:00.000', 'total_amount': 100.0});
      batch.insert('purchase_bill_items', {
        'bill_id': id,
        ...PurchaseBillItem(productName: 'Item $i', quantity: 1, costPerUnit: 100).toMap()});
      batch.insert('supplier_payments', {
        'id': 'p$i', 'bill_id': id, 'amount_paid': 1.0 + i, 'balance_after': 0,
        'date_paid': '2026-12-02T00:00:00.000'});
    }
    await batch.commit(noResult: true);
    final bills = await PurchaseBillService.getAllPurchaseBills();
    expect(bills.length, 1000);
    for (final b in bills) {
      final i = int.parse(b.id.substring(1));
      expect(b.items.single.productName, 'Item $i');
      expect(b.payments.single.amountPaid, 1.0 + i);
    }
  });

  test('report table measured once: same layout as the default widths', () async {
    Future<(String, int)> render(pw.TableColumnWidth widths) async {
      final doc = pw.Document(compress: false);
      doc.addPage(pw.MultiPage(
        maxPages: 100,
        pageFormat: PdfPageFormat.a5,
        build: (_) => [
          pw.TableHelper.fromTextArray(
            defaultColumnWidth: widths,
            headers: ['SL', 'Customer', 'Total'],
            data: [
              for (var i = 0; i < 150; i++)
                ['$i', i == 140 ? 'A much longer customer name ' * 4 : 'Customer $i', '${i * 1000}'],
            ],
          ),
        ],
      ));
      final text = String.fromCharCodes(await doc.save());
      final pages = RegExp(r'stream\r?\n([\s\S]*?)endstream').allMatches(text).map((m) => m[1]);
      return (pages.join(), pages.length);
    }

    final once = await render(MeasuredOnceColumnWidth());
    expect(once.$2, greaterThan(3));
    expect(once.$1.contains(' Tj') || once.$1.contains(']TJ'), isTrue);
    expect(once, await render(const pw.IntrinsicColumnWidth()));
  });

  testWidgets('report export: second tap ignored, failure shown, then usable again',
      (tester) async {
    await tester.runAsync(() async {
      await freshDb();
      await InvoiceService.insertInvoice(Invoice(
          id: 'i1', invoiceNumber: '1', date: DateTime.now(), type: 'Invoice',
          customer: Customer(id: 'c1', name: 'C', email: '', phone: '', address: '', gstin: ''),
          items: [
            InvoiceItem(quantity: 1, product: Product(id: 'p1', name: 'P', description: '',
                price: 100, stock: 0, hsncode: '', tax_rate: 18, unlimitedStock: true)),
          ]));
    });
    final picker = _SlowPicker();
    FilePicker.platform = picker;
    await pumpScreen(tester, const ReportsScreen());
    await settle(tester);
    await tester.tap(find.text('Tax').first);
    await settle(tester);
    final press = tester
        .widget<TextButton>(find
            .ancestor(
                of: find.byIcon(Icons.download_outlined),
                matching: find.byWidgetPredicate((w) => w is TextButton))
            .first)
        .onPressed!;
    press();
    press();
    await settle(tester);
    expect(picker.calls, 1);
    expect(find.byIcon(Icons.hourglass_top), findsWidgets);
    expect(find.byIcon(Icons.download_outlined), findsNothing); // all disabled
    picker.path.complete('${tmp.path}/no_such_folder/x.csv'); // can't be written
    await settle(tester);
    expect(find.textContaining('Export failed'), findsOneWidget);
    expect(find.byIcon(Icons.download_outlined), findsWidgets);
    await tester.pump(const Duration(seconds: 10));
  });

  testWidgets('splash: retry replaces the error, then opens login', (tester) async {
    final file = File('${tmp.path}/broken.db');
    await tester.runAsync(() async {
      await DatabaseHelper().close();
      file.writeAsStringSync('not a database ' * 500);
      DatabaseHelper().setActiveFileNameBeforeFirstOpen('broken.db');
    });
    var recovered = 0;
    await pumpScreen(tester, SplashScreen(onRecovered: () => recovered++));
    await settle(tester);
    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.text('Retry'));
    await settle(tester);
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(AlertDialog), findsOneWidget); // not two
    expect(recovered, 0);
    file.deleteSync();
    await tester.tap(find.text('Retry'));
    await settle(tester, 60);
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.byType(SplashScreen, skipOffstage: false), findsNothing);
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(recovered, 1);
  });

  testWidgets('cash exchange: a slow old period never replaces the new one',
      (tester) async {
    final ledger = _SlowLedger();
    await pumpScreen(tester, CashExchangeScreen(user: admin),
        overrides: [cashLedgerRepositoryProvider.overrideWithValue(ledger)]);
    await settle(tester);
    ledger.gate = Completer(); // month hangs, all time answers at once
    await tester.tap(find.text('This month'));
    await tester.pump();
    await tester.tap(find.text('All time'));
    await settle(tester, 5);
    expect(find.textContaining('all-time entry'), findsOneWidget);
    ledger.gate!.complete();
    await settle(tester, 5);
    expect(find.textContaining('all-time entry'), findsOneWidget);
    expect(find.textContaining('77'), findsNothing); // month's closing balance
  });

  for (final (name, screen) in [
    ('users', UserManagementScreenV2(currentUser: admin)),
    ('products', ProductManagementScreenV2(user: admin)),
    ('PDF settings', const PdfSettingsScreenV2()),
  ]) {
    testWidgets('$name: leaving while it loads is not an error', (tester) async {
      await tester.runAsync(freshDb);
      await pumpScreen(tester, screen);
      await tester.pumpWidget(const SizedBox());
      await settle(tester);
      expect(tester.takeException(), isNull);
    });
  }
}

class _SlowPicker extends FilePicker {
  final path = Completer<String?>();
  var calls = 0;

  @override
  Future<String?> saveFile({
    String? dialogTitle,
    String? fileName,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    Uint8List? bytes,
    bool lockParentWindow = false,
  }) {
    calls++;
    return path.future;
  }
}

class _SlowLedger extends SqliteCashLedgerRepository {
  Completer<void>? gate;

  @override
  Future<CashBalances> getBalances({DateTime? before}) async {
    if (before != null) await gate?.future;
    return (cash: before == null ? 5000.0 : 77.0, upiBank: 0.0,
        trackingStart: DateTime(2026, 1, 1));
  }

  @override
  Future<CashLedgerEntry?> getOpening() async => null;
  @override
  Future<CashPeriodTotals> getPeriodTotals(DateTime from, DateTime to) async =>
      (serviceIncome: 0.0, expenses: 0.0);
  @override
  Future<int> countEntries(
      {DateTime? from, DateTime? to, String? type, DateTime? paymentsFrom}) async {
    if (from != null) await gate?.future;
    return 1;
  }

  @override
  Future<List<CashLedgerEntry>> getEntries({DateTime? from, DateTime? to, String? type,
          DateTime? paymentsFrom, int limit = 25, int offset = 0}) async => [
        CashLedgerEntry(
            id: 'e', entryType: CashLedgerEntry.expense, cashDelta: -10,
            dateTime: DateTime(2026, 12, 1),
            notes: from == null ? 'all-time entry' : 'period entry'),
      ];
}

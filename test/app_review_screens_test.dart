// App review fixes (Issues.md #142, #144, #146) on screen: a double-click saves one
// invoice; a GST period picked while another loads is the one shown.
// Same harness as invoice_batch_form_test.dart.
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/database/customer_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/providers/batch_stock_settings_provider.dart';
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
import 'package:invoiso/screens/create_invoice_screen_v2.dart';
import 'package:invoiso/screens/reports_screen.dart';
import 'package:invoiso/backup/backup_manager.dart';
import 'package:invoiso/screens/settings/backup_management_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_app_review_test');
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

  final product = Product(
      id: 'vac', name: 'PPR Vaccine', description: '', price: 230, stock: 0,
      hsncode: '', tax_rate: 0);
  final customer = Customer(
      id: 'c1', name: 'Test Customer', email: '', phone: '', address: '', gstin: '');
  var dbNo = 0;
  late String soon;

  // Fresh DB per test: SOON (exp 2027-06, 3 in stock, rate 250) and
  // LATER (exp 2028-03, 10 in stock).
  Future<void> seed(WidgetTester tester) async {
    await tester.runAsync(() async {
      await DatabaseHelper().switchToFile('batch_form_${dbNo++}.db');
      await ProductService.insertProduct(product);
      await CustomerService.insertCustomer(customer);
      await BatchService.enableMode();
      final a = await BatchService.upsertByNumber(
          productId: 'vac', batchNumber: 'SOON', expiryDate: '2027-06-30', salePrice: 250);
      final b = await BatchService.upsertByNumber(
          productId: 'vac', batchNumber: 'LATER', expiryDate: '2028-03-31');
      await BatchService.addStock(a.id, 3);
      await BatchService.addStock(b.id, 10);
      soon = a.id;
    });
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 50)));
      await tester.pump();
    }
  }

  Future<void> waitFor(WidgetTester tester, Finder finder) async {
    for (var i = 0; i < 100 && finder.evaluate().isEmpty; i++) {
      await settle(tester);
    }
  }

  // Wait on the form's success snackbar, not by polling the DB: a read from
  // the test can deadlock with the form's save transaction mid-flight.
  Future<void> saved(WidgetTester tester) async {
    await tester.pump();
    await waitFor(tester,
        find.descendant(of: find.byType(SnackBar), matching: find.byIcon(Icons.check_circle)));
    await settle(tester);
  }

  Future<void> pumpForm(WidgetTester tester, CreateInvoiceScreenV2 form) async {
    tester.view.physicalSize = const Size(1800, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        ...sqliteRepositoryOverrides,
        batchStockModeProvider.overrideWith((ref) => true),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: form),
      ),
    ));
    await settle(tester);
  }

  testWidgets('Save pressed twice: one invoice, stock out once', (tester) async {
    await seed(tester);
    await pumpForm(tester, CreateInvoiceScreenV2(
        key: UniqueKey(),
        cloneFrom: Invoice(id: 's0', customer: customer, date: DateTime.now(), type: 'Quotation',
            items: [InvoiceItem(product: product, quantity: 2, batchId: soon)]),
        cloneType: 'Invoice'));
    final save = tester
        .widget<ElevatedButton>(find.ancestor(
            of: find.byIcon(Icons.save_outlined),
            matching: find.byWidgetPredicate((w) => w is ElevatedButton)))
        .onPressed!;
    save();
    save();
    await saved(tester);
    expect(find.textContaining('Error'), findsNothing);
    expect(await tester.runAsync(() async => (await InvoiceService.getAllInvoices()).length), 1);
    expect(await tester.runAsync(() async => (await BatchService.getById(soon))!.stock), 1);
    await tester.pump(const Duration(seconds: 10)); // snackbar timers
  });

  testWidgets('GSTR-1: period changed while loading reloads for the new one', (tester) async {
    await seed(tester);
    final onError = FlutterError.onError; // the test font overflows long labels
    FlutterError.onError = (d) {
      if (!d.exceptionAsString().contains('overflowed')) onError?.call(d);
    };
    addTearDown(() => FlutterError.onError = onError);
    tester.view.physicalSize = const Size(1600, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final repo = _SlowInvoices();
    await tester.pumpWidget(ProviderScope(
      overrides: [
        ...sqliteRepositoryOverrides,
        invoiceRepositoryProvider.overrideWithValue(repo),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: ReportsScreen()),
      ),
    ));
    await settle(tester);
    await tester.tap(find.text('Tax').first);
    await settle(tester);
    await tester.tap(find.text('GSTR-1'));
    await settle(tester);
    expect(repo.periods.length, 1); // the month, still loading
    await tester.tap(find.text('Quarterly'));
    await settle(tester);
    repo.gate.complete();
    await settle(tester);
    expect(repo.periods.length, 2);
    final (from, to) = repo.periods.last;
    expect(to.difference(from).inDays, greaterThan(80)); // the quarter
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('restore blocks the app, then asks for a restart', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await seed(tester);
    await tester.runAsync(() async {
      final r = await BackupManager().createBackup(companyId: 'default', companyName: 'Co');
      expect(r.success, isTrue, reason: r.message);
    });
    tester.view.physicalSize = const Size(1400, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final l10n = lookupAppLocalizations(const Locale('en'));
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: BackupManagementScreen(currentUser: User(id: 'u1', username: 'admin', password: '', userType: 'admin')),
    ));
    await settle(tester);
    await tester.tap(find.byType(PopupMenuButton<String>).first);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.byWidgetPredicate((w) => w is PopupMenuItem && w.value == 'restore'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text(l10n.actionConfirm));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    final blocker = find.byWidgetPredicate((w) => w is PopScope && !w.canPop);
    expect(blocker, findsOneWidget);
    await waitFor(tester, find.text(l10n.backupRestoreSuccessTitle));
    expect(find.text(l10n.backupRestoreSuccessTitle), findsOneWidget);
    await tester.pump(const Duration(seconds: 1)); // progress window fades out
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(blocker, findsOneWidget); // only the restart dialog is left
  });
}

class _SlowInvoices extends SqliteInvoiceRepository {
  final gate = Completer<void>();
  final periods = <(DateTime, DateTime)>[];

  @override
  Future<List<Invoice>> getInvoicesForExport({DateTime? fromDate, DateTime? toDate,
      int? fromId, int? toId, String? filterType}) async {
    periods.add((fromDate!, toDate!));
    await gate.future;
    return const [];
  }
}

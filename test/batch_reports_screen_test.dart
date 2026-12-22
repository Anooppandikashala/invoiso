// Batch-wise stock (BatchStockPlan.md) P7 screens: Reports → Inventory
// sub-tabs (Near expiry window, Batch stock) only while batch mode is on,
// and the dashboard batch expiry card opening Near expiry. Same harness as
// reports_tabs_test.dart.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/providers/batch_stock_settings_provider.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_registry_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_attachment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_return_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/screens/dashboard_screen.dart';
import 'package:invoiso/screens/reports_screen.dart';
import 'package:invoiso/services/backend_services.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;
  var dbCounter = 0;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_batch_reports_screen_test');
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
  setUp(() async {
    await DatabaseHelper().switchToFile('batch_reports_screen_${dbCounter++}.db');
  });
  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 40; i++) {
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 40)));
      await tester.pump();
    }
  }

  String iso(int days) {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day + days).toIso8601String().substring(0, 10);
  }

  // SOON (+10 days), FAR (+75 days), OLD (expired yesterday).
  Future<void> seed(WidgetTester tester, {bool mode = true}) => tester.runAsync(() async {
        await ProductService.insertProduct(Product(
            id: 'vac', name: 'PPR Vaccine', description: '', price: 230, stock: 0,
            hsncode: '', tax_rate: 0, purchasePrice: 100));
        if (!mode) return;
        await BatchService.enableMode();
        for (final (n, d, q) in [('SOON', 10, 4), ('FAR', 75, 6), ('OLD', -1, 2)]) {
          final b = await BatchService.upsertByNumber(
              productId: 'vac', batchNumber: n, expiryDate: iso(d));
          await BatchService.addStock(b.id, q);
        }
      }).then((_) {});

  Future<void> pump(WidgetTester tester, Widget home, {required bool mode}) async {
    final onError = FlutterError.onError;
    FlutterError.onError = (d) {
      if (!d.exceptionAsString().contains('overflowed')) onError?.call(d);
    };
    addTearDown(() => FlutterError.onError = onError);
    tester.view.physicalSize = const Size(1800, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        ...sqliteRepositoryOverrides,
        batchStockModeProvider.overrideWith((ref) => mode),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: home),
      ),
    ));
    await settle(tester);
  }

  Finder batchRow(String n) => find.text(n);

  testWidgets('opened on Near expiry: 30-day window, 90 adds FAR; Batch stock lists all',
      (tester) async {
    await seed(tester);
    await pump(tester, const ReportsScreen(openNearExpiry: true), mode: true);
    expect(find.text('Batches expired or expiring within 30 days'), findsOneWidget);
    expect(batchRow('SOON'), findsOneWidget);
    expect(batchRow('OLD'), findsOneWidget);
    expect(batchRow('FAR'), findsNothing);

    await tester.tap(find.text('90 days'));
    await settle(tester);
    expect(batchRow('FAR'), findsOneWidget);

    await tester.tap(find.text('Batch stock'));
    await settle(tester);
    expect(find.text('Stock by batch'), findsOneWidget);
    for (final n in ['SOON', 'FAR', 'OLD']) {
      expect(batchRow(n), findsOneWidget);
    }
  });

  testWidgets('batch mode off: Inventory has no sub-tabs', (tester) async {
    await seed(tester, mode: false);
    await pump(tester, const ReportsScreen(openNearExpiry: true), mode: false);
    expect(find.text('Near expiry'), findsNothing);
    expect(find.text('Batch stock'), findsNothing);
  });

  final admin = User(id: 'u1', username: 'admin', password: '', userType: 'admin');

  testWidgets('dashboard card: counts, tap opens Near expiry; not tappable when locked',
      (tester) async {
    await seed(tester);
    var opened = 0;
    await pump(
        tester,
        DashboardHome(
            onEditInvoice: (_) {},
            onCloneInvoice: (_, __) {},
            user: admin,
            onOpenNearExpiry: () => opened++),
        mode: true);
    expect(find.text('1 expiring in 30 days'), findsOneWidget);
    expect(find.text('1 expired'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const ValueKey('dashboard_batch_expiry_card')));
    await tester.tap(find.byKey(const ValueKey('dashboard_batch_expiry_card')));
    expect(opened, 1);

    await pump(
        tester,
        DashboardHome(
            key: UniqueKey(), onEditInvoice: (_) {}, onCloneInvoice: (_, __) {}, user: admin),
        mode: true);
    final card = tester.widget<InkWell>(find.byKey(const ValueKey('dashboard_batch_expiry_card')));
    expect(card.onTap, isNull);
  });
}

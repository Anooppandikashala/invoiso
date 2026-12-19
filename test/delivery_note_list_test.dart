// Delivery Notes list (DeliveryNotePlan.md Phase 5): status chips, row menu
// by state, Mark as Delivered, Cancel, and the Trash message when a note
// can't come back. Phase 6: the invoice list's Create Delivery Note action,
// DC badge and void / trash messages. Same harness as invoice_status_test.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/providers/delivery_notes_settings_provider.dart';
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
import 'package:invoiso/screens/invoice_management_screen_v2.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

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
    tmp = Directory.systemTemp.createTempSync('invoiso_dn_list_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
  });

  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });

  var dbCounter = 0;
  setUp(() async {
    await DatabaseHelper().switchToFile('dn_list_test_${dbCounter++}.db');
  });

  final product = Product(
      id: 'p1', name: 'Widget', description: '', price: 100, stock: 10,
      hsncode: '', tax_rate: 0);
  final customer = Customer(
      id: 'c1', name: 'Test Customer', email: '', phone: '', address: '',
      gstin: '');

  Invoice doc(String id, String type,
          {String? number, String? status, String? originalInvoiceId}) =>
      Invoice(
        id: id,
        invoiceNumber: number ?? '0000000$id',
        customer: customer,
        items: [InvoiceItem(product: product, quantity: 1)],
        date: DateTime(2026, 1, 1),
        type: type,
        status: status,
        originalInvoiceId: originalInvoiceId,
        originalInvoiceNumber: originalInvoiceId == null ? null : '00000009',
      );

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(
          () => Future.delayed(const Duration(milliseconds: 50)));
      await tester.pump();
    }
  }

  final converted = <String>[];
  final cloned = <String>[];
  Future<void> pumpList(WidgetTester tester, Future<void> Function() seed,
      {String filterType = 'Delivery Note'}) async {
    await tester.runAsync(seed);
    tester.view.physicalSize = const Size(1800, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    converted.clear();
    cloned.clear();
    await tester.pumpWidget(ProviderScope(
      overrides: [
        ...sqliteRepositoryOverrides,
        deliveryNotesEnabledProvider.overrideWith((ref) => true),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: InvoiceManagementScreenV2(
            filterType: filterType,
            onEditInvoice: (_) {},
            onCloneInvoice: (inv, type) => cloned.add('${inv.id}:$type'),
            onConvertToInvoice: (inv) => converted.add(inv.id),
            user: User(
                id: 'u1', username: 'admin', password: '', userType: 'admin'),
          ),
        ),
      ),
    ));
    await settle(tester);
  }

  // Row menu of the only row on the page.
  Future<void> openMenu(WidgetTester tester) async {
    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
  }

  Future<String?> status(String id) async =>
      (await InvoiceService.getInvoiceById(id))!.status;

  testWidgets('Open note: chip, mark delivered, then cancel', (tester) async {
    await pumpList(tester,
        () => InvoiceService.insertInvoice(doc('1', 'Delivery Note')));
    expect(find.text('Open'), findsOneWidget);
    expect(find.byTooltip('Edit'), findsOneWidget);

    await openMenu(tester);
    expect(find.text('Convert to Invoice'), findsOneWidget);
    await tester.tap(find.text('Mark as Delivered'));
    await tester.pump();
    await settle(tester);
    expect(await tester.runAsync(() => status('1')), 'delivered');
    expect(find.text('Delivered'), findsOneWidget);
    expect(find.byTooltip('Edit'), findsNothing); // locked now

    await openMenu(tester);
    expect(find.text('Mark as Delivered'), findsNothing);
    expect(find.text('Move to Trash'), findsNothing);
    await tester.tap(find.text('Cancel Delivery Note'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ElevatedButton, 'Cancel Delivery Note'));
    await tester.pump();
    await settle(tester);
    expect(await tester.runAsync(() => status('1')), 'declined');
    expect(find.text('Cancelled'), findsOneWidget);
  });

  testWidgets('convert offered only for a standalone note', (tester) async {
    await pumpList(tester, () async {
      await InvoiceService.insertInvoice(doc('9', 'Invoice'));
      await InvoiceService.insertInvoice(
          doc('1', 'Delivery Note', originalInvoiceId: '9'));
    });
    expect(find.text('Against #00000009'), findsOneWidget);
    await openMenu(tester);
    expect(find.text('Convert to Invoice'), findsNothing);
    expect(find.text('Mark as Delivered'), findsOneWidget);
  });

  testWidgets('convert hands the note to onConvertToInvoice', (tester) async {
    await pumpList(tester, () => InvoiceService.insertInvoice(
        doc('1', 'Delivery Note', status: 'delivered')));
    await openMenu(tester);
    await tester.tap(find.text('Convert to Invoice'));
    await tester.pump();
    await settle(tester);
    expect(converted, ['1']);
  });

  testWidgets('invoiced note: no edit, cancel, convert or trash',
      (tester) async {
    await pumpList(tester, () => InvoiceService.insertInvoice(
        doc('1', 'Delivery Note', status: 'converted')));
    expect(find.text('Invoiced'), findsOneWidget);
    expect(find.byTooltip('Edit'), findsNothing);
    await openMenu(tester);
    expect(find.text('Cancel Delivery Note'), findsNothing);
    expect(find.text('Convert to Invoice'), findsNothing);
    expect(find.text('Move to Trash'), findsNothing);
  });

  testWidgets('trash: a note blocked by the service says so', (tester) async {
    await pumpList(tester, () async {
      await InvoiceService.insertInvoice(doc('9', 'Invoice'));
      await InvoiceService.insertInvoice(
          doc('1', 'Delivery Note', originalInvoiceId: '9'));
      await InvoiceService.softDeleteInvoice('1');
      // Another active note now holds the invoice.
      await InvoiceService.insertInvoice(
          doc('2', 'Delivery Note', originalInvoiceId: '9'));
    });
    await tester.tap(find.byTooltip('Trash'));
    await tester.pump();
    await settle(tester);
    await tester.tap(find.text('Restore'));
    await tester.pump();
    await settle(tester);
    expect(find.textContaining('stays in trash'), findsOneWidget);
    await tester.runAsync(() async {
      expect((await InvoiceService.getDeletedInvoices()).map((i) => i.id),
          ['1']);
    });
  });

  testWidgets('invoice list: Create Delivery Note opens the form linked',
      (tester) async {
    await pumpList(tester, () => InvoiceService.insertInvoice(doc('9', 'Invoice')),
        filterType: 'Invoice');
    await openMenu(tester);
    await tester.tap(find.text('Create Delivery Note'));
    await tester.pump();
    await settle(tester);
    expect(cloned, ['9:Delivery Note']);
  });

  testWidgets(
      'invoice list: active note shows a DC badge, hides the action, '
      'and blocks void / trash with a message', (tester) async {
    await pumpList(tester, () async {
      await InvoiceService.insertInvoice(doc('9', 'Invoice'));
      await InvoiceService.insertInvoice(Invoice(
        id: '2',
        invoiceNumber: '00000002',
        customer: customer,
        items: [InvoiceItem(product: product, quantity: 1)],
        date: DateTime(2026, 1, 1),
        type: 'Delivery Note',
        originalInvoiceId: '9',
      ));
    }, filterType: 'Invoice');
    // M4: insertInvoice allocates the authoritative number inside the
    // transaction, so the first delivery note is 00000001 whatever number
    // the caller passed.
    expect(find.text('DC #00000001'), findsOneWidget);

    await openMenu(tester);
    expect(find.text('Create Delivery Note'), findsNothing);
    await tester.tap(find.text('Cancel / Void'));
    await tester.pump();
    await settle(tester);
    expect(find.textContaining('Cancel the delivery note first'), findsOneWidget);
    expect(await tester.runAsync(() => status('9')), isNull);

    await tester.pump(const Duration(seconds: 5)); // let the snackbar go
    await settle(tester);
    await openMenu(tester);
    await tester.tap(find.text('Move to Trash'));
    await tester.pump();
    await settle(tester);
    expect(find.textContaining('Cancel the delivery note first'), findsWidgets);
    await tester.runAsync(() async {
      expect(await InvoiceService.getDeletedInvoices(), isEmpty);
    });
  });
}

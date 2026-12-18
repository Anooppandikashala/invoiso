// Delivery notes in the create-invoice form (DeliveryNotePlan.md Phase 4):
// made from an invoice row (linked, lines copied, no due date / payment
// details, stock untouched), edits keep the link, and a standalone note
// converts to an invoice. Same ffi sqflite harness as credit_note_form_test.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/customer_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/database/settings_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/additional_cost.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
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

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_dn_form_test');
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

  // Fresh DB file per test.
  var dbCounter = 0;
  setUp(() async {
    await DatabaseHelper().switchToFile('dn_form_test_${dbCounter++}.db');
  });

  final product = Product(
    id: 'p1',
    name: 'Widget',
    description: '',
    price: 100,
    stock: 10,
    hsncode: '',
    tax_rate: 0,
  );
  final customer = Customer(
    id: 'c1',
    name: 'Test Customer',
    email: '',
    phone: '',
    address: '',
    gstin: '',
  );

  // DB work is real I/O — let it finish outside the fake clock.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(
          () => Future.delayed(const Duration(milliseconds: 50)));
      await tester.pump();
    }
  }

  Future<void> openForm(WidgetTester tester, Widget form) async {
    tester.view.physicalSize = const Size(1800, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: form),
      ),
    ));
    await settle(tester);
  }

  Future<void> tapAndSettle(WidgetTester tester, IconData icon) async {
    await tester.tap(find.byIcon(icon));
    await tester.pump();
    await settle(tester);
  }

  Future<Set<String>> ids() async =>
      (await InvoiceService.getAllInvoices()).map((i) => i.id).toSet();

  Future<int> stock() async => (await ProductService.getProductById('p1'))!.stock;

  testWidgets(
      'from invoice: linked, lines + discount + charges copied, '
      'no due date / payment details, stock untouched', (tester) async {
    final inv = (await tester.runAsync(() async {
      await ProductService.insertProduct(product);
      await CustomerService.insertCustomer(customer);
      await InvoiceService.insertInvoice(Invoice(
        id: '1',
        invoiceNumber: '00000001',
        customer: customer,
        items: [InvoiceItem(product: product, quantity: 4)],
        date: DateTime(2026, 1, 1),
        dueDate: DateTime(2026, 1, 15),
        type: 'Invoice',
        upiId: 'shop@upi',
        additionalCosts: const [AdditionalCost(label: 'Freight', amount: 20)],
        invoiceDiscountType: InvoiceDiscountType.amount,
        invoiceDiscountValue: 40,
      ));
      await SettingsService.setSetting(
          SettingKey.defaultDeliveryNoteTitle, 'Delivery Challan');
      return InvoiceService.getInvoiceById('1');
    }))!;
    expect(await tester.runAsync(stock), 6);
    final before = (await tester.runAsync(ids))!;

    await openForm(tester,
        CreateInvoiceScreenV2(cloneFrom: inv, cloneType: 'Delivery Note'));
    expect(find.text('Against invoice #'), findsOneWidget);
    expect(find.text('Due date'), findsNothing);
    await tapAndSettle(tester, Icons.save_outlined);

    await tester.runAsync(() async {
      final dnId = (await ids()).difference(before).single;
      final dn = (await InvoiceService.getInvoiceById(dnId))!;
      expect(dn.type, 'Delivery Note');
      expect(dn.invoiceNumber, '00000001'); // own DC sequence
      expect(dn.originalInvoiceId, '1');
      expect(dn.originalInvoiceNumber, '00000001');
      expect(dn.customer.id, 'c1');
      expect(dn.items.single.quantity, 4);
      expect(dn.additionalCosts.single.amount, 20);
      expect(dn.invoiceDiscountValue, 40);
      expect(dn.total, inv.total);
      expect(dn.dueDate, isNull);
      expect(dn.upiId, isNull);
      expect(dn.status, isNull); // Open
      expect(dn.invoiceTitle, 'Delivery Challan'); // default title setting
      expect(await stock(), 6);
    });
  });

  testWidgets('draft then finalize keeps the link and takes a DC number',
      (tester) async {
    final inv = (await tester.runAsync(() async {
      await ProductService.insertProduct(product);
      await CustomerService.insertCustomer(customer);
      await InvoiceService.insertInvoice(Invoice(
        id: '1',
        invoiceNumber: '00000001',
        customer: customer,
        items: [InvoiceItem(product: product, quantity: 2)],
        date: DateTime(2026, 1, 1),
        dueDate: DateTime(2026, 1, 15),
        type: 'Invoice',
        upiId: 'shop@upi',
      ));
      return InvoiceService.getInvoiceById('1');
    }))!;
    final before = (await tester.runAsync(ids))!;

    await openForm(tester,
        CreateInvoiceScreenV2(cloneFrom: inv, cloneType: 'Delivery Note'));
    await tapAndSettle(tester, Icons.drafts_outlined);
    final dnId = (await tester.runAsync(ids))!.difference(before).single;
    await tester.runAsync(() async {
      final draft = (await InvoiceService.getInvoiceById(dnId))!;
      expect(draft.isDraft, isTrue);
      expect(draft.originalInvoiceId, '1');
      expect(draft.dueDate, isNull);
      expect(draft.upiId, isNull);
    });

    await tapAndSettle(tester, Icons.task_alt);
    await tester.runAsync(() async {
      final dn = (await InvoiceService.getInvoiceById(dnId))!;
      expect(dn.isDraft, isFalse);
      expect(dn.invoiceNumber, '00000001');
      expect(dn.originalInvoiceId, '1');
      expect(dn.originalInvoiceNumber, '00000001');
      expect(dn.dueDate, isNull);
      expect(await stock(), 8); // only the invoice took stock
    });
  });

  testWidgets('editing a linked note keeps the link', (tester) async {
    final dn = (await tester.runAsync(() async {
      await ProductService.insertProduct(product);
      await CustomerService.insertCustomer(customer);
      await InvoiceService.insertInvoice(Invoice(
        id: '1',
        invoiceNumber: '00000001',
        customer: customer,
        items: [InvoiceItem(product: product, quantity: 2)],
        date: DateTime(2026, 1, 1),
        type: 'Invoice',
      ));
      await InvoiceService.insertInvoice(Invoice(
        id: '2',
        invoiceNumber: '00000001',
        customer: customer,
        items: [InvoiceItem(product: product, quantity: 2)],
        date: DateTime(2026, 1, 1),
        type: 'Delivery Note',
        originalInvoiceId: '1',
        originalInvoiceNumber: '00000001',
        originalInvoiceDate: DateTime(2026, 1, 1),
      ));
      return InvoiceService.getInvoiceById('2');
    }))!;

    await openForm(tester, CreateInvoiceScreenV2(invoiceToEdit: dn));
    await tapAndSettle(tester, Icons.update);

    await tester.runAsync(() async {
      final saved = (await InvoiceService.getInvoiceById('2'))!;
      expect(saved.originalInvoiceId, '1');
      expect(saved.originalInvoiceNumber, '00000001');
      expect(await stock(), 8); // only the invoice took stock
    });
  });

  testWidgets('standalone note converts to an invoice', (tester) async {
    final dn = (await tester.runAsync(() async {
      await ProductService.insertProduct(product);
      await CustomerService.insertCustomer(customer);
      await InvoiceService.insertInvoice(Invoice(
        id: '1',
        invoiceNumber: '00000001',
        customer: customer,
        items: [InvoiceItem(product: product, quantity: 3)],
        date: DateTime(2026, 1, 1),
        type: 'Delivery Note',
        status: 'delivered',
      ));
      return InvoiceService.getInvoiceById('1');
    }))!;
    expect(await tester.runAsync(stock), 10);
    final before = (await tester.runAsync(ids))!;

    await openForm(
        tester,
        CreateInvoiceScreenV2(
            cloneFrom: dn, cloneType: 'Invoice', convertFromQuotationId: '1'));
    expect(find.text('Due date'), findsOneWidget); // back on the invoice
    await tapAndSettle(tester, Icons.save_outlined);

    await tester.runAsync(() async {
      final invId = (await ids()).difference(before).single;
      final inv = (await InvoiceService.getInvoiceById(invId))!;
      expect(inv.type, 'Invoice');
      expect(inv.convertedFromInvoiceId, '1');
      final note = (await InvoiceService.getInvoiceById('1'))!;
      expect(note.status, 'converted');
      expect(note.convertedToInvoiceId, invId);
      expect(await stock(), 7); // the invoice deducts
    });
  });
}

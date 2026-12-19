// Delivery Notes (DeliveryNotePlan.md). Phase 1: own number sequence and
// prefix, thermal label, Delivered status getter. Phase 2: service lifecycle,
// stock never moves, guards on the source invoice.
import 'package:flutter_test/flutter_test.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/database/report_service.dart';
import 'package:invoiso/database/settings_service.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/services/pdf/pdf_preview_sample.dart';
import 'package:invoiso/services/pdf/pdf_settings.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_report_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_registry_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_attachment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_return_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/services/backend_services.dart';
import 'package:invoiso/services/gst/gstr1_service.dart';

final _product = Product(
    id: 'p1', name: 'Mouse', description: '', price: 100, stock: 0,
    hsncode: '8471', tax_rate: 18, unlimitedStock: true);

// Limited stock, saved in the DB, so stock moves are visible.
final _stocked = Product(
    id: 'p2', name: 'Cable', description: '', price: 50, stock: 10,
    hsncode: '8544', tax_rate: 18);

Invoice _doc(String id, String type,
        {String? number, String? status, Product? product, double qty = 1,
        String? originalInvoiceId, String? convertedFromInvoiceId,
        bool isDraft = false}) =>
    Invoice(
      id: id,
      invoiceNumber: number,
      customer: Customer(
          id: 'c1', name: 'C1', email: '', phone: '', address: '', gstin: ''),
      items: [InvoiceItem(product: product ?? _product, quantity: qty)],
      date: DateTime(2026, 12, 17),
      type: type,
      taxMode: TaxMode.perItem,
      status: status,
      originalInvoiceId: originalInvoiceId,
      convertedFromInvoiceId: convertedFromInvoiceId,
      isDraft: isDraft,
    );

Future<String?> _status(String id) async =>
    (await InvoiceService.getInvoiceById(id))!.status;

Future<bool> _trashed(String id) async =>
    (await InvoiceService.getDeletedInvoices()).any((i) => i.id == id);

Future<int> _stock() async =>
    (await ProductService.getProductById('p2'))!.stock;

void main() {
  late Database db;
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });
  setUp(() async {
    db = await databaseFactory.openDatabase(
      inMemoryDatabasePath,
      options: OpenDatabaseOptions(
        version: DatabaseHelper().dbVersion,
        onCreate: (d, v) => DatabaseHelper().createDbForTest(d, v),
      ),
    );
    DatabaseHelper.setTestDatabase(db);
  });
  tearDown(() async {
    DatabaseHelper.setTestDatabase(null);
    await db.close();
  });

  test('delivery notes number from 1, independent of invoices', () async {
    await SettingsService.setSetting(SettingKey.invoiceStartingNumber, '500');
    expect(await InvoiceService.generateNextInvoiceNumber('Delivery Note'),
        '00000001');

    await InvoiceService.insertInvoice(
        _doc('i1', 'Invoice', number: '00000500'));
    await InvoiceService.insertInvoice(
        _doc('d1', 'Delivery Note', number: '00000001'));
    expect(await InvoiceService.generateNextInvoiceNumber('Delivery Note'),
        '00000002');
    expect(await InvoiceService.generateNextInvoiceNumber('Invoice'),
        '00000501');
  });

  test('prefix: own DC- default, not the invoice prefix', () {
    PdfGenerationSettings settings({String? dc}) => PdfGenerationSettings(
          company: PdfPreviewSample.fallbackCompany(),
          template: InvoiceTemplate.classic,
          invoicePrefix: 'INV-',
          deliveryNotePrefix: dc ?? 'DC-',
          showGst: true,
          showQuantity: true,
          showDiscount: true,
          showTypeTag: true,
          businessType: BusinessType.both,
          upiEntries: const [],
          showQrStr: 'false',
          showBankDetails: true,
          bankAccounts: const [],
          logoPosition: LogoPosition.left,
          signaturePosition: 'left',
          logoSizePx: 80,
          logoBytes: null,
          thankYouNote: '',
          datePattern: 'dd/MM/yyyy',
          showFooterBranding: true,
          themeColor: null,
          showPreviousBalance: true,
          pageFormat: PdfPageFormat.a4,
          pageSize: PageSize.a4,
          showTotalQuantity: true,
          pdfTheme: pw.ThemeData(),
          showCgstSgst: true,
        );
    expect(settings().prefixFor('Delivery Note'), 'DC-');
    expect(settings(dc: 'CH-').prefixFor('Delivery Note'), 'CH-');
    expect(settings().prefixFor('Invoice'), 'INV-');
  });

  test('thermal label and Delivered status', () {
    expect(_doc('d', 'Delivery Note').thermalNumberLabel, 'DC No');
    expect(_doc('d', 'Delivery Note', status: 'delivered').isDelivered, isTrue);
    expect(_doc('d', 'Delivery Note').isDelivered, isFalse);
  });

  group('Phase 2 service', () {
    test('insert, edit and cancel never move stock', () async {
      await ProductService.insertProduct(_stocked);
      final dn = _doc('d1', 'Delivery Note',
          number: '00000001', product: _stocked, qty: 3);
      await InvoiceService.insertInvoice(dn);
      expect(await _stock(), 10);

      dn.items = [InvoiceItem(product: _stocked, quantity: 5)];
      await InvoiceService.updateInvoice(dn);
      expect(await _stock(), 10);

      await InvoiceService.cancelDeliveryNote('d1');
      expect(await _status('d1'), 'declined');
      expect(await _stock(), 10);
    });

    test('mark delivered: Open only, not drafts or repeats', () async {
      await InvoiceService.insertInvoice(_doc('d1', 'Delivery Note'));
      await InvoiceService.insertInvoice(
          _doc('d2', 'Delivery Note', isDraft: true));
      await InvoiceService.markDeliveryNoteDelivered('d1');
      await InvoiceService.markDeliveryNoteDelivered('d2');
      expect(await _status('d1'), 'delivered');
      expect(await _status('d2'), isNull);

      await InvoiceService.cancelDeliveryNote('d1');
      await InvoiceService.markDeliveryNoteDelivered('d1');
      expect(await _status('d1'), 'declined');
    });

    test('cancel: from Open or Delivered, not drafts or invoiced', () async {
      await InvoiceService.insertInvoice(_doc('d1', 'Delivery Note'));
      await InvoiceService.insertInvoice(
          _doc('d2', 'Delivery Note', status: 'delivered'));
      await InvoiceService.insertInvoice(
          _doc('d3', 'Delivery Note', isDraft: true));
      await InvoiceService.insertInvoice(
          _doc('d4', 'Delivery Note', status: 'converted'));
      for (final id in ['d1', 'd2', 'd3', 'd4']) {
        await InvoiceService.cancelDeliveryNote(id);
      }
      expect(await _status('d1'), 'declined');
      expect(await _status('d2'), 'declined');
      expect(await _status('d3'), isNull);
      expect(await _status('d4'), 'converted');
    });

    test('delivered, cancelled and invoiced notes are locked', () async {
      for (final s in ['delivered', 'declined', 'converted']) {
        final dn = _doc('d-$s', 'Delivery Note', status: s);
        await InvoiceService.insertInvoice(dn);
        await expectLater(
            InvoiceService.updateInvoice(dn), throwsA(isA<StateError>()));
      }
      // Drafts and Open notes stay editable.
      final draft = _doc('d-draft', 'Delivery Note', isDraft: true);
      await InvoiceService.insertInvoice(draft);
      await InvoiceService.updateInvoice(draft);
      final open = _doc('d-open', 'Delivery Note');
      await InvoiceService.insertInvoice(open);
      await InvoiceService.updateInvoice(open);
    });

    test('convert, then trash invoice: note back to delivered; restore relinks',
        () async {
      await ProductService.insertProduct(_stocked);
      await InvoiceService.insertInvoice(
          _doc('d1', 'Delivery Note', product: _stocked, qty: 3));
      await InvoiceService.insertInvoice(_doc('i1', 'Invoice',
          product: _stocked, qty: 3, convertedFromInvoiceId: 'd1'));
      expect(await _status('d1'), 'converted');
      expect(await _stock(), 7); // the invoice deducts, once

      await InvoiceService.softDeleteInvoice('i1');
      expect(await _status('d1'), 'delivered');
      expect((await InvoiceService.getInvoiceById('d1'))!.convertedToInvoiceId,
          isNull);

      await InvoiceService.restoreInvoice('i1');
      expect(await _status('d1'), 'converted');
    });

    test('void converted invoice: note back to delivered', () async {
      await InvoiceService.insertInvoice(_doc('d1', 'Delivery Note'));
      await InvoiceService.insertInvoice(
          _doc('i1', 'Invoice', convertedFromInvoiceId: 'd1'));
      await InvoiceService.declineInvoice('i1');
      expect(await _status('d1'), 'delivered');
    });

    test('quotation unlink still returns to accepted', () async {
      await InvoiceService.insertInvoice(_doc('q1', 'Quotation'));
      await InvoiceService.insertInvoice(
          _doc('i1', 'Invoice', convertedFromInvoiceId: 'q1'));
      await InvoiceService.softDeleteInvoice('i1');
      expect(await _status('q1'), 'accepted');
    });

    test('source invoice blocked while it has an active note', () async {
      await InvoiceService.insertInvoice(_doc('i1', 'Invoice'));
      await InvoiceService.insertInvoice(
          _doc('d1', 'Delivery Note', originalInvoiceId: 'i1'));

      await InvoiceService.declineInvoice('i1');
      expect(await _status('i1'), isNull);
      await InvoiceService.softDeleteInvoice('i1');
      expect(await _trashed('i1'), isFalse);
      await expectLater(InvoiceService.permanentDeleteInvoice('i1'),
          throwsA(isA<StateError>()));

      await InvoiceService.cancelDeliveryNote('d1');
      await InvoiceService.softDeleteInvoice('i1');
      expect(await _trashed('i1'), isTrue);
    });

    test('cancelled note frees its invoice for void', () async {
      await InvoiceService.insertInvoice(_doc('i1', 'Invoice'));
      await InvoiceService.insertInvoice(_doc('d1', 'Delivery Note',
          originalInvoiceId: 'i1', status: 'delivered'));
      await InvoiceService.cancelDeliveryNote('d1');
      await InvoiceService.declineInvoice('i1');
      expect(await _status('i1'), 'declined');
    });

    test('trashed note stays in trash while its invoice is gone', () async {
      await InvoiceService.insertInvoice(_doc('i1', 'Invoice'));
      await InvoiceService.insertInvoice(
          _doc('d1', 'Delivery Note', originalInvoiceId: 'i1'));
      await InvoiceService.softDeleteInvoice('d1');
      expect(await _trashed('d1'), isTrue);
      await InvoiceService.softDeleteInvoice('i1');
      expect(await _trashed('i1'), isTrue);

      await InvoiceService.restoreInvoice('d1');
      expect(await _trashed('d1'), isTrue);
      await InvoiceService.restoreInvoice('i1');
      await InvoiceService.restoreInvoice('d1');
      expect(await _trashed('d1'), isFalse);
    });

    test('delivered and invoiced notes cannot be trashed', () async {
      await InvoiceService.insertInvoice(
          _doc('d1', 'Delivery Note', status: 'delivered'));
      await InvoiceService.insertInvoice(
          _doc('d2', 'Delivery Note', status: 'converted'));
      await InvoiceService.insertInvoice(
          _doc('d3', 'Delivery Note', status: 'declined'));
      await InvoiceService.insertInvoice(_doc('d4', 'Delivery Note'));
      for (final id in ['d1', 'd2', 'd3', 'd4']) {
        await InvoiceService.softDeleteInvoice(id);
      }
      expect(await _trashed('d1'), isFalse);
      expect(await _trashed('d2'), isFalse);
      expect(await _trashed('d3'), isTrue);
      expect(await _trashed('d4'), isTrue);
    });
  });

  test('restore blocked while the invoice has another active note', () async {
    await InvoiceService.insertInvoice(_doc('i1', 'Invoice'));
    await InvoiceService.insertInvoice(
        _doc('d1', 'Delivery Note', originalInvoiceId: 'i1'));
    await InvoiceService.softDeleteInvoice('d1');
    await InvoiceService.insertInvoice(
        _doc('d2', 'Delivery Note', originalInvoiceId: 'i1'));

    await InvoiceService.restoreInvoice('d1');
    expect(await _trashed('d1'), isTrue);

    // Once d2 is cancelled, d1 can come back.
    await InvoiceService.cancelDeliveryNote('d2');
    await InvoiceService.restoreInvoice('d1');
    expect(await _trashed('d1'), isFalse);
  });

  test('a standalone note (no invoice) restores from trash', () async {
    await InvoiceService.insertInvoice(_doc('d1', 'Delivery Note'));
    await InvoiceService.softDeleteInvoice('d1');
    expect(await _trashed('d1'), isTrue);
    await InvoiceService.restoreInvoice('d1');
    expect(await _trashed('d1'), isFalse);
  });

  test('a cancelled note restores even beside an active one', () async {
    await InvoiceService.insertInvoice(_doc('i1', 'Invoice'));
    await InvoiceService.insertInvoice(
        _doc('d1', 'Delivery Note', originalInvoiceId: 'i1'));
    await InvoiceService.cancelDeliveryNote('d1');
    await InvoiceService.softDeleteInvoice('d1');
    await InvoiceService.insertInvoice(
        _doc('d2', 'Delivery Note', originalInvoiceId: 'i1'));
    await InvoiceService.restoreInvoice('d1');
    expect(await _trashed('d1'), isFalse);
  });

  test('restoring the invoice keeps a cancel made while it was in trash',
      () async {
    await InvoiceService.insertInvoice(_doc('d1', 'Delivery Note'));
    await InvoiceService.insertInvoice(
        _doc('i1', 'Invoice', convertedFromInvoiceId: 'd1'));
    await InvoiceService.softDeleteInvoice('i1');
    await InvoiceService.cancelDeliveryNote('d1');

    await InvoiceService.restoreInvoice('i1');
    expect(await _trashed('i1'), isFalse);
    expect(await _status('d1'), 'declined');
    expect((await InvoiceService.getInvoiceById('d1'))!.convertedToInvoiceId,
        isNull);
  });

  test('restoring the invoice keeps a quotation declined meanwhile', () async {
    await InvoiceService.insertInvoice(_doc('q1', 'Quotation'));
    await InvoiceService.insertInvoice(
        _doc('i1', 'Invoice', convertedFromInvoiceId: 'q1'));
    await InvoiceService.softDeleteInvoice('i1');
    expect(await _status('q1'), 'accepted');
    await InvoiceService.setInvoiceStatus('q1', 'declined');

    await InvoiceService.restoreInvoice('i1');
    expect(await _trashed('i1'), isFalse);
    expect(await _status('q1'), 'declined');
  });

  test('Phase 6: active delivery note per invoice', () async {
    await InvoiceService.insertInvoice(_doc('i1', 'Invoice'));
    await InvoiceService.insertInvoice(_doc('i2', 'Invoice'));
    await InvoiceService.insertInvoice(_doc('i3', 'Invoice'));
    await InvoiceService.insertInvoice(
        _doc('d1', 'Delivery Note', originalInvoiceId: 'i1'));
    await InvoiceService.insertInvoice(_doc('d2', 'Delivery Note',
        originalInvoiceId: 'i2', status: 'declined'));
    await InvoiceService.insertInvoice(
        _doc('d3', 'Delivery Note', originalInvoiceId: 'i3'));
    await InvoiceService.softDeleteInvoice('d3');

    final active =
        await InvoiceService.getActiveDeliveryNotes(['i1', 'i2', 'i3']);
    expect(active.keys, ['i1']);
    expect(active['i1']!.id, 'd1');
    expect(await InvoiceService.getActiveDeliveryNotes([]), isEmpty);
  });

  test('Phase 3: recent list shows delivery notes only when asked', () async {
    await InvoiceService.insertInvoice(_doc('1', 'Invoice'));
    await InvoiceService.insertInvoice(_doc('2', 'Delivery Note'));
    final hidden = await InvoiceService.getRecentInvoices();
    expect(hidden.map((i) => i.id), ['1']);
    final shown =
        await InvoiceService.getRecentInvoices(includeDeliveryNotes: true);
    expect(shown.map((i) => i.id), ['2', '1']);
  });

  // Phase 9: reports, dashboard figures, statements, previous balance and
  // GSTR-1 must not see delivery notes (Phase 3 audit, here as a test).
  test('Phase 9: totals unchanged with delivery notes present', () async {
    BackendServices.configure( // GSTR-1 reads settings through it
      settings: SqliteSettingsRepository(),
      companyInfo: SqliteCompanyInfoRepository(),
      invoices: SqliteInvoiceRepository(),
      payments: SqlitePaymentRepository(),
      installation: SqliteInstallationRepository(),
      attachments: SqliteInvoiceAttachmentRepository(),
      returns: SqliteReturnRepository(),
      companyRegistry: SqliteCompanyRegistryRepository(),
    );
    final from = DateTime(2026, 12, 1), to = DateTime(2026, 12, 31);
    Future<List<String>> snapshot() async {
      final fin = await InvoiceService.getDashboardFinancials(currencyCode: 'INR');
      final kpi = await ReportService.getRevenueSummary(from, to, currencyCode: 'INR');
      final statementKeys = await ReportService.getStatementCustomers(currencyCode: 'INR');
      final gst = await Gstr1Service.load(Gstr1Period.month(2026, 12),
          invoices: SqliteInvoiceRepository(),
          reports: SqliteReportRepository(),
          companyInfo: SqliteCompanyInfoRepository());
      return [
        'fin ${fin.count} ${fin.revenue} ${fin.outstanding}',
        'monthly ${await InvoiceService.getMonthlyRevenue(currencyCode: 'INR')}',
        'due ${(await InvoiceService.getDueSoonInvoices()).map((i) => i.id)}',
        'overdue ${(await InvoiceService.getOverdueInvoices()).map((i) => i.id)}',
        'kpi ${kpi.invoiceCount} ${kpi.billed} ${kpi.collected} ${kpi.outstanding}',
        for (final m in await ReportService.getMonthlyRevenueTrend(from, to, currencyCode: 'INR'))
          'trend ${m.month} ${m.billed} ${m.invoiceCount}',
        for (final a in await ReportService.getAgedReceivables(currencyCode: 'INR'))
          'aged ${a.invoiceId} ${a.outstanding}',
        for (final t in await ReportService.getTaxByRate(from, to, currencyCode: 'INR'))
          'tax ${t.rate} ${t.taxCollected} ${t.taxableAmount}',
        for (final h in await ReportService.getHsnSummary(from, to, currencyCode: 'INR'))
          'hsn ${h.hsn} ${h.quantity} ${h.taxable}',
        for (final d in await ReportService.getDocumentsIssued(from, to))
          'docs ${d.type} ${d.from} ${d.to} ${d.total}',
        for (final c in await ReportService.getTopCustomers(from, to, currencyCode: 'INR'))
          'topc ${c.name} ${c.invoiceCount} ${c.billed}',
        for (final t in await ReportService.getTopProducts(from, to, currencyCode: 'INR'))
          'topp ${t.name} ${t.unitsSold} ${t.revenue}',
        'status ${(await ReportService.getPaymentStatusBreakdown(from, to, currencyCode: 'INR')).unpaid}',
        for (final r in await ReportService.getInvoiceStatusList(from, to, currencyCode: 'INR'))
          'list ${r.id} ${r.total}',
        'owed ${await ReportService.getOutstandingByCustomer(currencyCode: 'INR')}',
        for (final k in statementKeys) ...[
          'stmt ${k.key} ${k.invoiceCount}',
          for (final st in await ReportService.getCustomerStatements(
              k.key, from, to, currencyCode: 'INR'))
            'stmt ${st.invoiced} ${st.closingBalance}',
        ],
        'prev ${await InvoiceService.getPreviousBalanceDueForCustomer(customerId: 'c1', currencyCode: 'INR', asOfDate: DateTime(2027))}',
        'gstr1 ${gst.register.length} ${gst.b2cs.length} ${gst.hsnB2c.length} '
            '${gst.docs.map((d) => '${d.type}:${d.total}')}',
      ];
    }

    await InvoiceService.insertInvoice(_doc('i1', 'Invoice', number: '1'));
    final before = await snapshot();
    expect(before.first, isNot('fin 0 0.0 0.0')); // the invoice counts

    await InvoiceService.insertInvoice(_doc('d1', 'Delivery Note',
        number: '1', qty: 50, originalInvoiceId: 'i1'));
    await InvoiceService.insertInvoice(_doc('d2', 'Delivery Note',
        number: '2', qty: 70, status: 'delivered'));
    await InvoiceService.insertInvoice(_doc('d3', 'Delivery Note',
        number: '3', qty: 90, status: 'declined'));
    expect(await snapshot(), before);
  });
}

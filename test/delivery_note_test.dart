// Delivery Notes (DeliveryNotePlan.md). Phase 1: own number sequence and
// prefix, thermal label, Delivered status getter.
import 'package:flutter_test/flutter_test.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/common/setting_key.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/settings_service.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/services/pdf/pdf_preview_sample.dart';
import 'package:invoiso/services/pdf/pdf_settings.dart';

final _product = Product(
    id: 'p1', name: 'Mouse', description: '', price: 100, stock: 0,
    hsncode: '8471', tax_rate: 18, unlimitedStock: true);

Invoice _doc(String id, String type, {String? number, String? status}) =>
    Invoice(
      id: id,
      invoiceNumber: number,
      customer: Customer(
          id: 'c1', name: 'C1', email: '', phone: '', address: '', gstin: ''),
      items: [InvoiceItem(product: _product, quantity: 1)],
      date: DateTime(2026, 12, 17),
      type: type,
      taxMode: TaxMode.perItem,
      status: status,
    );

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
}

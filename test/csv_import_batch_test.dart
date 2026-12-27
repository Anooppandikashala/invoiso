// App review fixes (Issues.md #154 CSV import in one transaction, #156 help
// data, #157 images in PDFs).
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:pdf/widgets.dart' as pw;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/database/customer_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/database/supplier_service.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/supplier.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_registry_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_attachment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_return_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/services/backend_services.dart';
import 'package:invoiso/services/faq_service.dart';
import 'package:invoiso/services/pdf/pdf_widgets.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;
  var dbNo = 0;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_csv_import_test');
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
  setUp(() => DatabaseHelper().switchToFile('import_${dbNo++}.db'));
  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });

  Product product(String id, {String? name, double price = 10, int stock = 5}) => Product(
      id: id, name: name ?? 'Product $id', description: '', price: price, stock: stock,
      hsncode: '', tax_rate: 0);
  Customer customer(String id, {String phone = ''}) => Customer(
      id: id, name: 'Customer $id', email: '', phone: phone, address: '', gstin: '');

  test('products: added, updated and metadata saved together', () async {
    await ProductService.insertProduct(product('old'));
    await ProductService.upsertProductMetadata(
        ProductMetadata(productId: 'old', batchNumber: 'B1'));
    await ProductService.importBatch(
      added: [for (var i = 0; i < 120; i++) product('n$i')],
      updated: [product('old', price: 99)],
      metadata: [
        ProductMetadata(productId: 'n0', batchNumber: 'B2'),
        ProductMetadata(productId: 'old'), // emptied in the file → removed
      ],
    );
    expect(await ProductService.getProductCount(), 121);
    expect((await ProductService.getProductById('old'))!.price, 99);
    final meta = await ProductService.getProductMetadataForIds(['old', 'n0']);
    expect(meta.keys, ['n0']);
    expect(meta['n0']!.batchNumber, 'B2');
  }, timeout: const Timeout(Duration(seconds: 20)));

  test('products: a failure part-way saves nothing', () async {
    await ProductService.insertProduct(product('old'));
    await expectLater(
        ProductService.importBatch(
          added: [for (var i = 0; i < 80; i++) product('n$i'), product('old')], // same id
          updated: [product('old', price: 99)],
          metadata: const [],
        ),
        throwsA(isA<DatabaseException>()));
    expect(await ProductService.getProductCount(), 1);
    expect((await ProductService.getProductById('old'))!.price, 10);
  });

  test('products: batch-wise stock keeps the total of its batches', () async {
    await ProductService.insertProduct(product('p', stock: 0));
    await BatchService.enableMode();
    final b = await BatchService.upsertByNumber(
        productId: 'p', batchNumber: 'SOON', expiryDate: '2027-06-30');
    await BatchService.addStock(b.id, 7);
    await ProductService.importBatch(
      added: const [],
      updated: [product('p', price: 12, stock: 500)],
      metadata: [ProductMetadata(productId: 'p', batchNumber: 'FILE')],
    );
    final p = (await ProductService.getProductById('p'))!;
    expect((p.price, p.stock), (12, 7));
    expect((await ProductService.getProductMetadataForIds(['p']))['p']!.batchNumber, 'SOON');
  }, timeout: const Timeout(Duration(seconds: 20)));

  test('duplicate product name: found whatever the case or spaces around it', () async {
    await ProductService.insertProduct(product('p', name: 'Blue Pen'));
    expect((await ProductService.findDuplicateByName(' BLUE pen '))?.id, 'p');
    expect(await ProductService.findDuplicateByName('Blue'), isNull);
  });

  test('customers and suppliers: all or nothing', () async {
    await CustomerService.importBatch(added: [customer('a')], updated: const []);
    await CustomerService.importBatch(added: [customer('b')], updated: [customer('a', phone: '1')]);
    expect((await CustomerService.getCustomerById('a'))!.phone, '1');
    await expectLater(
        CustomerService.importBatch(added: [customer('c'), customer('a')], updated: const []),
        throwsA(isA<DatabaseException>()));
    expect((await CustomerService.getAllCustomers()).length, 2);

    await SupplierService.importBatch(added: [Supplier(id: 'a', name: 'A')], updated: const []);
    await SupplierService.importBatch(
        added: [Supplier(id: 'b', name: 'B')], updated: [Supplier(id: 'a', name: 'A2')]);
    await expectLater(
        SupplierService.importBatch(
            added: [Supplier(id: 'c', name: 'C'), Supplier(id: 'a', name: 'A')], updated: const []),
        throwsA(isA<DatabaseException>()));
    expect((await SupplierService.getSuppliersPaginated(offset: 0, limit: 9)).map((s) => s.name),
        ['A2', 'B']);
  });

  group('help data', () {
    Future<void> cache(String body) async {
      final s = BackendServices.settings;
      await s.setSetting(SettingKey.lastFaqFetch, DateTime.now().toIso8601String());
      await s.setSetting(SettingKey.faqCache, body);
    }

    test('a broken saved copy or an older one than the app has is not used', () async {
      await cache('<html>Sign in to Wi-Fi</html>');
      final bundled = await FaqService.load();
      expect(bundled['items'], isNotEmpty);
      await cache(jsonEncode({'version': 1, 'categories': [], 'items': []}));
      expect((await FaqService.load())['version'], bundled['version']);
      await cache(jsonEncode({'version': 9999, 'categories': [], 'items': []}));
      expect((await FaqService.load())['version'], 9999);
    });
  });

  test('full-page watermark: one image in the file, however many pages', () async {
    final noise = img.Image(width: 200, height: 200);
    for (final p in noise) {
      p.setRgb(p.x * 7 % 256, p.y * 13 % 256, p.x * p.y % 256);
    }
    final bytes = Uint8List.fromList(img.encodePng(noise));
    Future<int> images(int pages) async {
      final doc = pw.Document(compress: false)
        ..addPage(pw.MultiPage(
          pageTheme: pw.PageTheme(buildBackground: fullPageWatermarkBuilder(bytes, 0.2)),
          build: (_) => [for (var i = 0; i < pages; i++) ...[if (i > 0) pw.NewPage(), pw.Text('$i')]],
        ));
      final text = latin1.decode(await doc.save());
      expect(RegExp(r'/Type\s*/Page\b').allMatches(text).length, pages);
      return RegExp(r'/Subtype\s*/Image').allMatches(text).length;
    }

    expect(await images(6), await images(1));
  });
}

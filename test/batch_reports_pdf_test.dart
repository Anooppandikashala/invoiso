// Batch-wise stock (BatchStockPlan.md) P7: Near expiry / Batch stock PDF
// exports build (dummy data; visual check via pdftoppm during development).
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/company_info_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/report_service.dart';
import 'package:invoiso/models/company_info.dart';
import 'package:invoiso/models/product_batch.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_registry_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_attachment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_return_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/services/backend_services.dart';
import 'package:invoiso/services/pdf/pdf_font_service.dart';
import 'test_pdf_font_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('near expiry + batch stock PDFs: 60 rows, long names, negative stock', () async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    final tmp = Directory.systemTemp.createTempSync('p7pdf');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'), (call) async => tmp.path);
    await DatabaseHelper().switchToFile('p7pdf.db');
    BackendServices.configure(settings: SqliteSettingsRepository(), companyInfo: SqliteCompanyInfoRepository(),
        invoices: SqliteInvoiceRepository(), payments: SqlitePaymentRepository(),
        installation: SqliteInstallationRepository(), attachments: SqliteInvoiceAttachmentRepository(),
        returns: SqliteReturnRepository(), companyRegistry: SqliteCompanyRegistryRepository());
    final info = CompanyInfo(id: 1, name: 'Sample Traders',
        address: '1 Sample Street', phone: '0000000000', email: 'shop@example.com', website: '', gstin: '');
    if (await CompanyInfoService.getCompanyInfo() == null) {
      await CompanyInfoService.insertCompanyInfo(info);
    } else {
      await CompanyInfoService.updateCompanyInfo(info);
    }
    PdfFontService.cachedThemeForTest = await TestPdfFontService.loadTheme();
    final today = DateTime(2026, 12, 22);
    final rows = [
      for (var i = 0; i < 60; i++)
        BatchStockRow(
            productName: i == 0 ? 'Sample Veterinary Multivitamin Oral Suspension Extra Long Name 500 ml Bottle' : 'Sample Product ${i + 1}',
            unitCost: 83.71 + i,
            batch: ProductBatch(productId: 'p$i', batchNumber: i == 1 ? 'B-LONGBATCHNO-2026' : 'B-${1000 + i}',
                expiryDate: DateTime(2026, 11 + i ~/ 6, 28).toIso8601String().substring(0, 10),
                mrp: 280, stock: i == 2 ? -3 : 5 + i)),
    ];
    // 60 rows → 3 pages each (count the page objects).
    int pages(List<int> b) => RegExp(r'/Type\s*/Page[^s]').allMatches(String.fromCharCodes(b)).length;
    expect(pages(await ReportService.exportNearExpiryPdf(rows, today: today, days: 90, currencySymbol: 'Rs')), 3);
    expect(pages(await ReportService.exportBatchStockPdf(rows, currencySymbol: 'Rs')), 3);
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });
}

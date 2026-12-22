import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:invoiso/repositories/auth_repository.dart';
import 'package:invoiso/repositories/cash_ledger_repository.dart';
import 'package:invoiso/repositories/company_info_repository.dart';
import 'package:invoiso/repositories/customer_repository.dart';
import 'package:invoiso/repositories/invoice_item_repository.dart';
import 'package:invoiso/repositories/invoice_repository.dart';
import 'package:invoiso/repositories/payment_repository.dart';
import 'package:invoiso/repositories/product_repository.dart';
import 'package:invoiso/repositories/batch_repository.dart';
import 'package:invoiso/repositories/purchase_bill_repository.dart';
import 'package:invoiso/repositories/report_repository.dart';
import 'package:invoiso/repositories/return_repository.dart';
import 'package:invoiso/repositories/settings_repository.dart';
import 'package:invoiso/repositories/supplier_payment_repository.dart';
import 'package:invoiso/repositories/supplier_repository.dart';

final customerRepositoryProvider = Provider<CustomerRepository>((ref) {
  throw UnimplementedError(
    'customerRepositoryProvider must be overridden.',
  );
});

final invoiceRepositoryProvider = Provider<InvoiceRepository>((ref) {
  throw UnimplementedError(
    'invoiceRepositoryProvider must be overridden.',
  );
});

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  throw UnimplementedError(
    'productRepositoryProvider must be overridden.',
  );
});

final batchRepositoryProvider = Provider<BatchRepository>((ref) {
  throw UnimplementedError(
    'batchRepositoryProvider must be overridden.',
  );
});

final paymentRepositoryProvider = Provider<PaymentRepository>((ref) {
  throw UnimplementedError(
    'paymentRepositoryProvider must be overridden.',
  );
});

final returnRepositoryProvider = Provider<ReturnRepository>((ref) {
  throw UnimplementedError(
    'returnRepositoryProvider must be overridden.',
  );
});

final cashLedgerRepositoryProvider = Provider<CashLedgerRepository>((ref) {
  throw UnimplementedError(
    'cashLedgerRepositoryProvider must be overridden.',
  );
});

final companyInfoRepositoryProvider = Provider<CompanyInfoRepository>((ref) {
  throw UnimplementedError(
    'companyInfoRepositoryProvider must be overridden.',
  );
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  throw UnimplementedError(
    'settingsRepositoryProvider must be overridden.',
  );
});

final reportRepositoryProvider = Provider<ReportRepository>((ref) {
  throw UnimplementedError(
    'reportRepositoryProvider must be overridden.',
  );
});

final invoiceItemRepositoryProvider = Provider<InvoiceItemRepository>((ref) {
  throw UnimplementedError(
    'invoiceItemRepositoryProvider must be overridden.',
  );
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  throw UnimplementedError(
    'invoiceItemRepositoryProvider must be overridden.',
  );
});

final supplierRepositoryProvider = Provider<SupplierRepository>((ref) {
  throw UnimplementedError(
    'supplierRepositoryProvider must be overridden.',
  );
});

final purchaseBillRepositoryProvider = Provider<PurchaseBillRepository>((ref) {
  throw UnimplementedError(
    'purchaseBillRepositoryProvider must be overridden.',
  );
});

final supplierPaymentRepositoryProvider = Provider<SupplierPaymentRepository>((ref) {
  throw UnimplementedError(
    'supplierPaymentRepositoryProvider must be overridden.',
  );
});


// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:invoiso/repositories/company_info_repository.dart';
// import 'package:invoiso/repositories/customer_repository.dart';
// import 'package:invoiso/repositories/invoice_repository.dart';
// import 'package:invoiso/repositories/payment_repository.dart';
// import 'package:invoiso/repositories/product_repository.dart';
// import 'package:invoiso/repositories/report_repository.dart';
// import 'package:invoiso/repositories/settings_repository.dart';
// import 'package:invoiso/repositories/sqlite/sqlite_company_info_repository.dart';
// import 'package:invoiso/repositories/sqlite/sqlite_customer_repository.dart';
// import 'package:invoiso/repositories/sqlite/sqlite_invoice_repository.dart';
// import 'package:invoiso/repositories/sqlite/sqlite_payment_repository.dart';
// import 'package:invoiso/repositories/sqlite/sqlite_product_repository.dart';
// import 'package:invoiso/repositories/sqlite/sqlite_report_repository.dart';
// import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
//
// final customerRepositoryProvider = Provider<CustomerRepository>((ref) => SqliteCustomerRepository());
// final invoiceRepositoryProvider = Provider<InvoiceRepository>((ref) => SqliteInvoiceRepository());
// final productRepositoryProvider = Provider<ProductRepository>((ref) => SqliteProductRepository());
// final paymentRepositoryProvider = Provider<PaymentRepository>((ref) => SqlitePaymentRepository());
// final companyInfoRepositoryProvider = Provider<CompanyInfoRepository>((ref) => SqliteCompanyInfoRepository());
// final settingsRepositoryProvider = Provider<SettingsRepository>((ref) => SqliteSettingsRepository());
// final reportRepositoryProvider = Provider<ReportRepository>((ref) => SqliteReportRepository());

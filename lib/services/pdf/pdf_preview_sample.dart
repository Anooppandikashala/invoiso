import 'package:invoiso/common/common.dart';
import 'package:invoiso/common/gst_utils.dart';
import 'package:invoiso/models/additional_cost.dart';
import 'package:invoiso/models/company_info.dart';
import 'package:invoiso/models/custom_field_def.dart';
import 'package:invoiso/models/custom_field_value.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/services/pdf/pdf_settings.dart';

class PdfPreviewSample {
  static CompanyInfo fallbackCompany() {
    return CompanyInfo(
      name: 'YOUR COMPANY NAME',
      address: '123 Sample Street, Sample City - 000000',
      phone: '+91 00000 00000',
      email: 'company@example.com',
      website: 'https://example.com',
      gstin: '00AAAAA0000A0Z0',
      panNumber: 'AAAAA0000A',
      fssaiCode: '00000000000000',
      country: 'India',
    );
  }

  /// Dummy Previous Balance Due for previews (prints only when that setting is on).
  static const previousBalance = 1250.0;

  /// Sample invoice for the PDF Settings preview. Optional fields carry dummy
  /// values so every switched-on setting shows (customer age/DOB/gender,
  /// ship-to and custom fields, item metadata columns, alias names, place of
  /// supply); the PDF code hides the ones whose setting is off.
  /// [invoiceFields] = invoice custom fields (pass only when enabled),
  /// [extraCharge] = the invoice extra-charges field is on.
  static Invoice createSampleInvoice({
    CompanyInfo? company,
    PdfGenerationSettings? settings,
    List<CustomFieldDef> invoiceFields = const [],
    bool extraCharge = false,
  }) {
    final effectiveCompany = company != null && company.name.isNotEmpty
        ? company
        : fallbackCompany();

    final sampleProducts = [
      Product(
        id: 'sample-p1',
        name: 'Sample Product A',
        aliasName: 'Sample Product A (alias)',
        description: 'Sample product description',
        price: 450.00,
        stock: 50,
        hsncode: '8481',
        tax_rate: 18,
        unit: 'pcs',
      ),
      Product(
        id: 'sample-p2',
        name: 'Sample Product B',
        aliasName: 'Sample Product B (alias)',
        description: 'Sample product description',
        price: 180.00,
        stock: 120,
        hsncode: '4016',
        tax_rate: 18,
        unit: 'box',
      ),
      Product(
        id: 'sample-p3',
        name: 'Sample Service',
        aliasName: 'Sample Service (alias)',
        description: 'Sample service description',
        price: 750.00,
        stock: 999,
        hsncode: '9987',
        tax_rate: 18,
        unit: 'hrs',
        type: 'service',
      ),
    ];

    // Item metadata columns (Invoice Settings) print only when switched on.
    ProductMetadata meta(String productId) => ProductMetadata.fromMap({
          'product_id': productId,
          'storage_location': 'Rack A1',
          'container_number': 'CN-01',
          'batch_number': 'B-101',
          'expiry_date': '31/12/2027',
          'manufacture_date': '01/01/2026',
          'manufacture_name': 'Sample Maker',
          'supplier_name': 'Sample Supplier',
          'sku_code': 'SKU-001',
          'notes': 'Sample note',
          'mrp': 999.0,
        });

    final sampleItems = [
      InvoiceItem(
        product: sampleProducts[0],
        quantity: 2,
        unitPrice: 450.00,
        unit: 'pcs',
        description: 'Sample item note',
        metadata: meta('sample-p1'),
      ),
      InvoiceItem(
        product: sampleProducts[1],
        quantity: 3,
        unitPrice: 180.00,
        unit: 'box',
        discount: 10.0,
        discountIsPercent: true,
        metadata: meta('sample-p2'),
      ),
      InvoiceItem(
        product: sampleProducts[2],
        quantity: 1,
        unitPrice: 750.00,
        unit: 'hrs',
        metadata: meta('sample-p3'),
      ),
    ];
    final customerFieldDefs = settings?.customerFields.customFieldDefs ?? const [];

    return Invoice(
      id: 'sample-inv-preview',
      invoiceNumber: '0001', // the PDF adds the invoice prefix
      customer: Customer(
        id: 'sample-c1',
        name: 'SAMPLE CUSTOMER',
        businessName: 'Sample Customer Business',
        email: 'customer@example.com',
        phone: '+91 00000 00000',
        address: '456 Sample Road, Sample Town - 000000',
        gstin: '32AABCS5678K1Z2',
        // Age/DOB/gender, Ship To and custom fields print only when enabled.
        dob: '1990-06-15',
        age: 35,
        gender: 'female',
        shippingSameAsBilling: false,
        shippingName: 'Sample Ship-To Name',
        shippingPhone: '+91 00000 11111',
        shippingAddress: '789 Sample Warehouse, Sample City - 000000',
        customFields: [
          for (final d in customerFieldDefs)
            CustomFieldValue(defId: d.id, label: d.label, value: 'Sample value'),
        ],
      ),
      items: sampleItems,
      date: DateTime.now(),
      dueDate: DateTime.now().add(const Duration(days: 15)),
      type: 'Invoice',
      taxRate: 0.18,
      taxMode: TaxMode.perItem,
      currencyCode: 'INR',
      currencySymbol: '₹',
      // Set like the invoice form: company state when GST fields are on.
      placeOfSupply: settings?.showGst == true
          ? GstUtils.stateCodeFromGstin(effectiveCompany.gstin)
          : null,
      customFields: [
        for (final d in invoiceFields)
          CustomFieldValue(defId: d.id, label: d.label, value: 'Sample value'),
      ],
      additionalCosts: [
        if (extraCharge) const AdditionalCost(label: 'Freight', amount: 100),
      ],
      notes:
          'Sample notes and terms appear here.',
      previousBalance: 0.0,
    );
  }
}


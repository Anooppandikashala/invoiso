import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/product_batch.dart';
import 'package:invoiso/providers/repositories.dart';
import 'package:invoiso/utils/formatters.dart';

// Batch-wise stock (BatchStockPlan.md P3): batch details typed on a purchase
// line. Mfg / expiry are month + year (D16), stored as the month's last day.

/// `2028-03-31` → `MAR/2028`; anything unparsable is shown as is.
String formatMonthYear(String? iso) {
  if (iso == null || iso.isEmpty) return '';
  final d = DateTime.tryParse(iso);
  return d == null ? iso : DateFormat('MMM/yyyy').format(d).toUpperCase();
}

String monthEndIso(int year, int month) {
  final d = DateTime(year, month + 1, 0);
  return '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}

/// Month + year picker. Returns null on Cancel, `(value: null)` on Clear.
Future<({String? value})?> showMonthYearPicker(BuildContext context,
    {required String title, String? initialIso}) {
  final initial = DateTime.tryParse(initialIso ?? '') ?? DateTime.now();
  var year = initial.year;
  final l10n = AppLocalizations.of(context)!;
  return showDialog<({String? value})>(
    context: context,
    builder: (ctx) => StatefulBuilder(builder: (ctx, setState) {
      return AlertDialog(
        title: Text(title),
        content: SizedBox(
          width: 300,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                      icon: const Icon(Icons.chevron_left),
                      onPressed: () => setState(() => year--)),
                  Text('$year',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  IconButton(
                      icon: const Icon(Icons.chevron_right),
                      onPressed: () => setState(() => year++)),
                ],
              ),
              const SizedBox(height: 8),
              GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                childAspectRatio: 1.8,
                children: [
                  for (var m = 1; m <= 12; m++)
                    TextButton(
                      style: (year == initial.year && m == initial.month &&
                              initialIso != null)
                          ? TextButton.styleFrom(
                              backgroundColor: Theme.of(ctx).colorScheme.primaryContainer)
                          : null,
                      onPressed: () =>
                          Navigator.pop(ctx, (value: monthEndIso(year, m))),
                      child: Text(DateFormat.MMM().format(DateTime(2000, m)).toUpperCase()),
                    ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, (value: null)),
              child: Text(l10n.actionClear)),
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: Text(l10n.actionCancel)),
        ],
      );
    }),
  );
}

/// Values of [PurchaseBatchFields], read by the dialog on Add / Save.
class PurchaseBatchValues {
  final TextEditingController batchNumber;
  final TextEditingController mrp;
  final TextEditingController salePrice;
  String? manufactureDate;
  String? expiryDate;

  PurchaseBatchValues({
    String? batchNumber,
    double? mrp,
    double? salePrice,
    this.manufactureDate,
    this.expiryDate,
  })  : batchNumber = TextEditingController(text: batchNumber ?? ''),
        mrp = TextEditingController(text: mrp?.toString() ?? ''),
        salePrice = TextEditingController(text: salePrice?.toString() ?? '');

  String? get batchNumberValue =>
      batchNumber.text.trim().isEmpty ? null : batchNumber.text.trim();
  double? get mrpValue => double.tryParse(mrp.text.trim());
  double? get salePriceValue => double.tryParse(salePrice.text.trim());
}

/// Batch No. (suggests the product's batches; picking one fills its
/// details; Auto makes `B-yyMMdd`), Mfg date, Expiry, MRP, Sale rate (PTR).
class PurchaseBatchFields extends ConsumerStatefulWidget {
  final String productId;
  final PurchaseBatchValues values;

  const PurchaseBatchFields(
      {super.key, required this.productId, required this.values});

  @override
  ConsumerState<PurchaseBatchFields> createState() => _PurchaseBatchFieldsState();
}

class _PurchaseBatchFieldsState extends ConsumerState<PurchaseBatchFields> {
  final _focus = FocusNode();
  List<ProductBatch> _batches = const [];

  @override
  void initState() {
    super.initState();
    ref.read(batchRepositoryProvider).listForProduct(widget.productId).then((b) {
      if (mounted) setState(() => _batches = b);
    });
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  void _pick(ProductBatch b) {
    final v = widget.values;
    setState(() {
      v.batchNumber.text = b.batchNumber;
      if (b.manufactureDate != null) v.manufactureDate = b.manufactureDate;
      if (b.expiryDate != null) v.expiryDate = b.expiryDate;
      if (b.mrp != null) v.mrp.text = b.mrp.toString();
      if (b.salePrice != null) v.salePrice.text = b.salePrice.toString();
    });
  }

  Widget _monthField(String label, String? iso, ValueChanged<String?> onChanged) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () async {
        final r = await showMonthYearPicker(context, title: label, initialIso: iso);
        if (r != null) setState(() => onChanged(r.value));
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          suffixIcon: const Icon(Icons.calendar_month_outlined, size: 18),
        ),
        child: Text(formatMonthYear(iso)),
      ),
    );
  }

  InputDecoration _deco(String label) => InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final v = widget.values;
    final amountFormatters = [
      FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
      AppFormatters.amountInputCap,
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        RawAutocomplete<ProductBatch>(
          textEditingController: v.batchNumber,
          focusNode: _focus,
          displayStringForOption: (b) => b.batchNumber,
          optionsBuilder: (t) {
            final q = t.text.trim().toLowerCase();
            return _batches.where((b) => b.batchNumber.toLowerCase().contains(q));
          },
          onSelected: _pick,
          fieldViewBuilder: (ctx, controller, focus, onSubmit) => TextFormField(
            controller: controller,
            focusNode: focus,
            decoration: _deco(l10n.productMgmtBatchNumberLabel).copyWith(
              suffixIcon: IconButton(
                icon: const Icon(Icons.auto_fix_high_outlined, size: 18),
                tooltip: l10n.purchaseBillMgmtBatchAutoTooltip,
                onPressed: () => controller.text =
                    'B-${DateFormat('yyMMdd').format(DateTime.now())}',
              ),
            ),
            validator: (s) => (s ?? '').trim().isEmpty
                ? l10n.purchaseBillMgmtBatchRequiredMessage
                : null,
          ),
          optionsViewBuilder: (ctx, onSelected, options) => Align(
            alignment: Alignment.topLeft,
            child: Material(
              elevation: 4,
              borderRadius: BorderRadius.circular(8),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 220, maxWidth: 380),
                child: ListView(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  children: [
                    for (final b in options)
                      ListTile(
                        dense: true,
                        title: Text(b.batchNumber),
                        subtitle: Text([
                          if (b.expiryDate != null)
                            '${l10n.productMgmtExpiryDateLabel}: ${formatMonthYear(b.expiryDate)}',
                          '${l10n.productColumnsStockLabel}: ${b.stock}',
                        ].join(' · ')),
                        onTap: () => onSelected(b),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
                child: _monthField(l10n.productMgmtManufactureDateLabel,
                    v.manufactureDate, (x) => v.manufactureDate = x)),
            const SizedBox(width: 12),
            Expanded(
                child: _monthField(l10n.productMgmtExpiryDateLabel, v.expiryDate,
                    (x) => v.expiryDate = x)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: v.mrp,
                decoration: _deco(l10n.productMgmtMrpLabel),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: amountFormatters,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextFormField(
                controller: v.salePrice,
                decoration: _deco(l10n.purchaseBillMgmtSaleRateLabel),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: amountFormatters,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

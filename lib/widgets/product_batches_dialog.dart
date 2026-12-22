import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/product_batch.dart';
import 'package:invoiso/providers/repositories.dart';
import 'package:invoiso/utils/formatters.dart';
import 'package:invoiso/widgets/purchase_batch_fields.dart';

/// Batch-wise stock (BatchStockPlan.md P6): a product's batches — list, add,
/// edit, adjust stock (logged), remove an empty one, and the product's
/// "keep batches" opt-out. Changes apply at once. [canEdit] false (stock
/// editing is admin-only) → view only; [showCost] false hides purchase cost.
Future<void> showProductBatchesDialog(BuildContext context,
    {required Product product,
    required String currencySymbol,
    bool canEdit = true,
    bool showCost = true}) {
  return showDialog<void>(
    context: context,
    builder: (_) => _ProductBatchesDialog(
        product: product, currencySymbol: currencySymbol, canEdit: canEdit, showCost: showCost),
  );
}

class _ProductBatchesDialog extends ConsumerStatefulWidget {
  final Product product;
  final String currencySymbol;
  final bool canEdit;
  final bool showCost;

  const _ProductBatchesDialog(
      {required this.product,
      required this.currencySymbol,
      required this.canEdit,
      required this.showCost});

  @override
  ConsumerState<_ProductBatchesDialog> createState() => _ProductBatchesDialogState();
}

class _ProductBatchesDialogState extends ConsumerState<_ProductBatchesDialog> {
  List<ProductBatch>? _batches; // null: product doesn't keep batches
  bool _tracking = true;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = ref.read(batchRepositoryProvider);
    final tracking = await repo.isTrackingOn(widget.product.id);
    final batches = await repo.batchesForSale(widget.product.id);
    if (!mounted) return;
    setState(() {
      _tracking = tracking;
      _batches = batches;
      _loading = false;
    });
  }

  String _money(double v) => '${widget.currencySymbol}${AmountFormat.money(v)}';

  Future<void> _adjust(ProductBatch b) async {
    final l10n = AppLocalizations.of(context)!;
    final qty = TextEditingController(text: b.stock.toString());
    final reason = TextEditingController();
    String? error;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text('${l10n.productBatchesAdjustTitle} · ${b.batchNumber}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // A count: whole number, zero or more.
              TextField(
                controller: qty,
                autofocus: true,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                    labelText: l10n.productBatchesNewStockLabel, errorText: error),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: reason,
                decoration: InputDecoration(labelText: l10n.productBatchesReasonLabel),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.actionCancel)),
            FilledButton(
                onPressed: () => int.tryParse(qty.text.trim()) == null
                    ? setDialogState(() => error = l10n.purchaseBillMgmtInvalidValueMessage)
                    : Navigator.pop(ctx, true),
                child: Text(l10n.actionSave)),
          ],
        ),
      ),
    );
    final n = int.tryParse(qty.text.trim());
    if (ok == true && n != null) {
      await ref.read(batchRepositoryProvider).adjustBatch(b.id, n,
          reason: reason.text.trim().isEmpty ? null : reason.text.trim());
      await _load();
    }
    qty.dispose();
    reason.dispose();
  }

  /// Add ([b] null) or edit a batch's details.
  Future<void> _editDetails(ProductBatch? b) async {
    final l10n = AppLocalizations.of(context)!;
    final formKey = GlobalKey<FormState>();
    final values = PurchaseBatchValues(
      batchNumber: b?.batchNumber,
      mrp: b?.mrp,
      salePrice: b?.salePrice,
      manufactureDate: b?.manufactureDate,
      expiryDate: b?.expiryDate,
    );
    final cost = TextEditingController(text: b?.purchaseCost?.toString() ?? '');
    final opening = TextEditingController(text: '0');
    String? error;
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          scrollable: true,
          title: Text(b == null ? l10n.productBatchesAddButton : l10n.productBatchesEditTitle),
          content: SizedBox(
            width: 420,
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  PurchaseBatchFields(productId: widget.product.id, values: values),
                  if (widget.showCost) ...[
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: cost,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                        AppFormatters.amountInputCap,
                      ],
                      decoration: InputDecoration(
                          labelText: l10n.purchaseBillMgmtCostPerUnitLabel,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8))),
                    ),
                  ],
                  if (b == null) ...[
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: opening,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: InputDecoration(
                          labelText: l10n.productBatchesOpeningStockLabel,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8))),
                    ),
                  ],
                  if (error != null) ...[
                    const SizedBox(height: 8),
                    Text(error!, style: const TextStyle(color: Colors.red)),
                  ],
                ],
              ),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.actionCancel)),
            FilledButton(
              onPressed: () async {
                if (!formKey.currentState!.validate()) return;
                final details = ProductBatch(
                  id: b?.id,
                  productId: widget.product.id,
                  batchNumber: values.batchNumber.text.trim(),
                  expiryDate: values.expiryDate,
                  manufactureDate: values.manufactureDate,
                  mrp: double.tryParse(values.mrp.text.trim()),
                  salePrice: double.tryParse(values.salePrice.text.trim()),
                  // Hidden cost field keeps what the batch had.
                  purchaseCost: widget.showCost
                      ? double.tryParse(cost.text.trim())
                      : b?.purchaseCost,
                );
                final repo = ref.read(batchRepositoryProvider);
                final saved = b == null
                    ? await repo.addBatch(details, int.tryParse(opening.text.trim()) ?? 0)
                    : await repo.updateBatch(details);
                if (!saved) {
                  setDialogState(() => error = l10n.productBatchesNumberTakenMessage);
                  return;
                }
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: Text(l10n.actionSave),
            ),
          ],
        ),
      ),
    );
    cost.dispose();
    opening.dispose();
    await _load();
  }

  Future<void> _delete(ProductBatch b) async {
    await ref.read(batchRepositoryProvider).deleteBatch(b.id);
    await _load();
  }

  Future<void> _setTracking(bool on) async {
    await ref.read(batchRepositoryProvider).setTracking(widget.product.id, on);
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final batches = _batches;
    final total = batches?.fold<int>(0, (s, b) => s + b.stock);
    return AlertDialog(
      title: Text('${l10n.productBatchesTitle} · ${widget.product.name}'),
      content: SizedBox(
        width: 560,
        child: _loading
            ? const SizedBox(height: 80, child: Center(child: CircularProgressIndicator()))
            : Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _tracking,
                    onChanged: widget.canEdit ? _setTracking : null,
                    title: Text(l10n.productBatchesTrackLabel),
                  ),
                  if (batches != null) ...[
                    if (total != null)
                      Text('${l10n.productColumnsStockLabel}: $total',
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    if (batches.isEmpty) Text(l10n.productBatchesEmptyMessage),
                    Flexible(
                      child: ListView(
                        shrinkWrap: true,
                        children: [
                          for (final b in batches)
                            ListTile(
                              key: ValueKey('batch-row-${b.id}'),
                              dense: true,
                              contentPadding: EdgeInsets.zero,
                              leading: b.stock < 0
                                  ? Tooltip(
                                      message: l10n.productBatchesNegativeTooltip,
                                      child: const Icon(Icons.warning_amber_rounded, color: Colors.red))
                                  : null,
                              title: Text(b.batchNumber,
                                  style: const TextStyle(fontWeight: FontWeight.w600)),
                              subtitle: Text([
                                if (b.expiryDate != null)
                                  '${l10n.productMgmtExpiryDateLabel}: ${formatMonthYear(b.expiryDate)}'
                                      '${b.isExpired(DateTime.now()) ? ' (${l10n.productMgmtExpiredLabel})' : ''}',
                                if (b.mrp != null) '${l10n.productMgmtMrpLabel}: ${_money(b.mrp!)}',
                                if (widget.showCost && b.purchaseCost != null)
                                  '${l10n.purchaseBillMgmtCostPerUnitLabel}: ${_money(b.purchaseCost!)}',
                                if (b.salePrice != null)
                                  '${l10n.purchaseBillMgmtSaleRateLabel}: ${_money(b.salePrice!)}',
                              ].join(' · ')),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text('${b.stock}',
                                      style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: b.stock < 0 ? Colors.red : null)),
                                  if (widget.canEdit) ...[
                                    IconButton(
                                      tooltip: l10n.productBatchesAdjustTitle,
                                      icon: const Icon(Icons.tune, size: 18),
                                      onPressed: () => _adjust(b),
                                    ),
                                    IconButton(
                                      tooltip: l10n.productBatchesEditTitle,
                                      icon: const Icon(Icons.edit_outlined, size: 18),
                                      onPressed: () => _editDetails(b),
                                    ),
                                    IconButton(
                                      tooltip: l10n.actionDelete,
                                      icon: const Icon(Icons.delete_outline, size: 18),
                                      onPressed: b.stock == 0 ? () => _delete(b) : null,
                                    ),
                                  ],
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
      ),
      actions: [
        if (widget.canEdit && batches != null)
          TextButton.icon(
            onPressed: () => _editDetails(null),
            icon: const Icon(Icons.add, size: 18),
            label: Text(l10n.productBatchesAddButton),
          ),
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.actionClose)),
      ],
    );
  }
}

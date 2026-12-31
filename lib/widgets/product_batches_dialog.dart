import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:invoiso/widgets/load_error.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/product_batch.dart';
import 'package:invoiso/providers/repositories.dart';
import 'package:invoiso/utils/formatters.dart';
import 'package:invoiso/widgets/purchase_batch_fields.dart';
import 'package:invoiso/utils/stock_qty.dart';

/// Batch-wise stock (BatchStockPlan.md P6): a product's batches — list, add,
/// edit, adjust stock (logged), remove an empty one, and the product's
/// "keep batches" opt-out (⋮ menu, confirmed when turned off). Changes apply
/// at once. Built for many batches: search, With stock / Expired / All
/// filter, fixed-height lazy table. [canEdit] false (stock editing is
/// admin-only) → view only; [showCost] false hides purchase cost.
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

enum _BatchFilter { withStock, expired, all }

class _ProductBatchesDialogState extends ConsumerState<_ProductBatchesDialog> {
  List<ProductBatch>? _batches; // null: product doesn't keep batches
  bool _tracking = true;
  bool _loading = true;
  // Null until the first load: With stock, or All when no batch holds stock
  // (an out-of-stock product must not open on an empty list).
  _BatchFilter? _filter;
  final _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Object? _loadError;

  Future<void> _load() async {
    if (_loadError != null) setState(() => _loadError = null);
    try {
      await _fetch();
    } catch (e) {
      if (mounted) setState(() => _loadError = e);
    }
  }

  Future<void> _fetch() async {
    final repo = ref.read(batchRepositoryProvider);
    final tracking = await repo.isTrackingOn(widget.product.id);
    final batches = await repo.batchesForSale(widget.product.id);
    if (!mounted) return;
    setState(() {
      _tracking = tracking;
      _batches = batches;
      _loading = false;
      _filter ??= (batches ?? const []).any((b) => b.stock != 0)
          ? _BatchFilter.withStock
          : _BatchFilter.all;
    });
  }

  // Search looks through every batch (a sold-out one too); otherwise the
  // filter. Expired = expired and still holding stock (like Near expiry).
  List<ProductBatch> _shown(List<ProductBatch> all, DateTime today) {
    final q = _search.text.trim().toLowerCase();
    if (q.isNotEmpty) {
      return [for (final b in all) if (b.batchNumber.toLowerCase().contains(q)) b];
    }
    return switch (_filter) {
      _BatchFilter.withStock => [for (final b in all) if (b.stock != 0) b],
      _BatchFilter.expired => [for (final b in all) if (b.stock != 0 && b.isExpired(today)) b],
      _ => all,
    };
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
              // A count: zero or more.
              TextField(
                controller: qty,
                autofocus: true,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: AppFormatters.stockInput,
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
                onPressed: () => parseStockQty(qty.text) == null
                    ? setDialogState(() => error = l10n.purchaseBillMgmtInvalidValueMessage)
                    : Navigator.pop(ctx, true),
                child: Text(l10n.actionSave)),
          ],
        ),
      ),
    );
    final n = parseStockQty(qty.text);
    if (ok == true && n != null) {
      await ref.read(batchRepositoryProvider).adjustBatch(b.id, n,
          reason: reason.text.trim().isEmpty ? null : reason.text.trim());
      await _load();
    }
    // Past the dialog's close animation, which still builds the fields.
    Future.delayed(const Duration(milliseconds: 300), () {
      qty.dispose();
      reason.dispose();
    });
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
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: AppFormatters.stockInput,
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
                final openingQty = parseStockQty(opening.text) ?? 0;
                final saved = b == null
                    ? await repo.addBatch(details, openingQty)
                    : await repo.updateBatch(details);
                if (!saved) {
                  setDialogState(() => error = l10n.productBatchesNumberTakenMessage);
                  return;
                }
                // A new batch must be visible: clear the search; an empty
                // one is hidden by With stock → show All.
                if (b == null && mounted) {
                  setState(() {
                    _search.clear();
                    if (openingQty == 0) _filter = _BatchFilter.all;
                  });
                }
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: Text(l10n.actionSave),
            ),
          ],
        ),
      ),
    );
    // Past the dialog's close animation, which still builds the fields.
    Future.delayed(const Duration(milliseconds: 300), () {
      cost.dispose();
      opening.dispose();
    });
    await _load();
  }

  Future<void> _delete(ProductBatch b) async {
    await ref.read(batchRepositoryProvider).deleteBatch(b.id);
    await _load();
  }

  Future<void> _setTracking(bool on) async {
    if (!on) {
      final l10n = AppLocalizations.of(context)!;
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l10n.productBatchesTrackOffTitle),
          content: Text(l10n.productBatchesTrackOffBody),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.actionCancel)),
            FilledButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(l10n.productBatchesTrackOffButton)),
          ],
        ),
      );
      if (ok != true) return;
    }
    await ref.read(batchRepositoryProvider).setTracking(widget.product.id, on);
    _filter = null; // re-pick for the reloaded list
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final batches = _batches;
    final today = DateTime.now();
    final screen = MediaQuery.sizeOf(context);
    const rowHeight = 48.0;
    // List height follows the product's batch count (so filtering doesn't
    // make the dialog jump), capped to the window.
    final maxList = math.max(160.0, screen.height - 380);
    final listHeight =
        math.min(maxList, math.max(3, batches?.length ?? 0) * rowHeight);
    final muted = TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant);
    Widget head(String t, int flex, {bool right = false}) => Expanded(
        flex: flex,
        child: Text(t,
            textAlign: right ? TextAlign.right : null,
            overflow: TextOverflow.ellipsis,
            style: muted.copyWith(fontWeight: FontWeight.w700)));
    Widget cell(String t, int flex, {bool right = false, TextStyle? style}) => Expanded(
        flex: flex,
        child: Text(t,
            textAlign: right ? TextAlign.right : null,
            overflow: TextOverflow.ellipsis,
            style: style ?? const TextStyle(fontSize: 13)));
    final actionsWidth = widget.canEdit ? 92.0 : 0.0;

    Widget table(List<ProductBatch> all) {
      final shown = _shown(all, today);
      final withStock = all.where((b) => b.stock != 0).length;
      final expired = all.where((b) => b.stock != 0 && b.isExpired(today)).length;
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Wraps on narrow windows / long translations.
          Wrap(
            spacing: 12,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              SizedBox(
                width: 260,
                child: TextField(
                  controller: _search,
                  decoration: InputDecoration(
                    isDense: true,
                    prefixIcon: const Icon(Icons.search, size: 18),
                    hintText: l10n.productBatchesSearchHint,
                    border: const OutlineInputBorder(),
                  ),
                  onChanged: (v) => setState(() {
                    if (v.trim().isNotEmpty) _filter = _BatchFilter.all;
                  }),
                ),
              ),
              SegmentedButton<_BatchFilter>(
                showSelectedIcon: false,
                style: const ButtonStyle(visualDensity: VisualDensity.compact),
                segments: [
                  ButtonSegment(
                      value: _BatchFilter.withStock,
                      label: Text(l10n.productBatchesFilterWithStock(withStock))),
                  ButtonSegment(
                      value: _BatchFilter.expired,
                      label: Text(l10n.productBatchesFilterExpired(expired))),
                  ButtonSegment(
                      value: _BatchFilter.all, label: Text(l10n.productBatchesFilterAll(all.length))),
                ],
                selected: {_filter ?? _BatchFilter.all},
                onSelectionChanged: (sel) => setState(() {
                  _filter = sel.first;
                  _search.clear();
                }),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            color: theme.colorScheme.surfaceContainerHighest,
            child: Row(
              children: [
                head(l10n.productMgmtBatchNumberLabel, 3),
                head(l10n.productMgmtExpiryDateLabel, 3),
                head(l10n.productMgmtMrpLabel, 2, right: true),
                head(l10n.purchaseBillMgmtSaleRateLabel, 2, right: true),
                if (widget.showCost) head(l10n.purchaseBillMgmtCostPerUnitLabel, 2, right: true),
                head(l10n.productColumnsStockLabel, 2, right: true),
                SizedBox(width: actionsWidth),
              ],
            ),
          ),
          SizedBox(
            height: listHeight,
            child: all.isEmpty || shown.isEmpty
                ? Center(
                    child: Text(all.isEmpty
                        ? l10n.productBatchesEmptyMessage
                        : l10n.productBatchesNoMatchMessage))
                : ListView.builder(
                    itemCount: shown.length,
                    itemExtent: rowHeight,
                    itemBuilder: (ctx, i) {
                      final b = shown[i];
                      final expiredRow = b.isExpired(today);
                      return Container(
                        key: ValueKey('batch-row-${b.id}'),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                            border: Border(
                                bottom: BorderSide(color: theme.colorScheme.outlineVariant))),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Row(
                                children: [
                                  if (b.stock < 0)
                                    Padding(
                                      padding: const EdgeInsets.only(right: 4),
                                      child: Tooltip(
                                        message: l10n.productBatchesNegativeTooltip,
                                        child: const Icon(Icons.warning_amber_rounded,
                                            color: Colors.red, size: 16),
                                      ),
                                    ),
                                  Flexible(
                                    child: Text(b.batchNumber,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                            fontSize: 13, fontWeight: FontWeight.w600)),
                                  ),
                                ],
                              ),
                            ),
                            cell(
                                b.expiryDate == null
                                    ? '—'
                                    : '${formatMonthYear(b.expiryDate)}'
                                        '${expiredRow ? ' · ${l10n.productMgmtExpiredLabel}' : ''}',
                                3,
                                style: TextStyle(
                                    fontSize: 13,
                                    color: expiredRow ? Colors.red : null,
                                    fontWeight: expiredRow ? FontWeight.w600 : null)),
                            cell(b.mrp == null ? '—' : _money(b.mrp!), 2, right: true),
                            // No rate: the line takes the product price.
                            cell(b.salePrice == null ? '—' : _money(b.salePrice!), 2, right: true),
                            if (widget.showCost)
                              cell(b.purchaseCost == null ? '—' : _money(b.purchaseCost!), 2,
                                  right: true),
                            cell('${b.stock}', 2,
                                right: true,
                                style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: b.stock < 0 ? Colors.red : null)),
                            if (widget.canEdit)
                              SizedBox(
                                width: actionsWidth,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    IconButton(
                                      tooltip: l10n.productBatchesAdjustTitle,
                                      visualDensity: VisualDensity.compact,
                                      icon: const Icon(Icons.tune, size: 18),
                                      onPressed: () => _adjust(b),
                                    ),
                                    PopupMenuButton<String>(
                                      tooltip: l10n.invoiceMgmtMoreActionsTooltip,
                                      icon: const Icon(Icons.more_vert, size: 18),
                                      onSelected: (v) =>
                                          v == 'edit' ? _editDetails(b) : _delete(b),
                                      itemBuilder: (_) => [
                                        PopupMenuItem(
                                            value: 'edit',
                                            child: Text(l10n.productBatchesEditTitle)),
                                        // Only an empty batch can go.
                                        PopupMenuItem(
                                            value: 'delete',
                                            enabled: b.stock == 0,
                                            child: Text(l10n.actionDelete)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      );
    }

    return AlertDialog(
      titlePadding: const EdgeInsets.fromLTRB(24, 16, 8, 0),
      title: Row(
        children: [
          Expanded(
            child: Text('${l10n.productBatchesTitle} · ${widget.product.name}',
                overflow: TextOverflow.ellipsis),
          ),
          // Per-product opt-out kept out of easy reach (confirmed when off).
          if (widget.canEdit && !_loading)
            PopupMenuButton<bool>(
              tooltip: l10n.invoiceMgmtMoreActionsTooltip,
              onSelected: _setTracking,
              itemBuilder: (_) => [
                CheckedPopupMenuItem(
                    value: !_tracking,
                    checked: _tracking,
                    child: Text(l10n.productBatchesTrackLabel)),
              ],
            ),
        ],
      ),
      content: SizedBox(
        width: math.min(780.0, screen.width - 96),
        child: _loadError != null
            ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [LoadError(error: _loadError!, onRetry: _load)])
            : _loading
            ? const SizedBox(height: 80, child: Center(child: CircularProgressIndicator()))
            : Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (batches == null)
                    Row(
                      children: [
                        Expanded(child: Text(l10n.productBatchesNotTrackedMessage)),
                        if (widget.canEdit)
                          FilledButton.tonal(
                              onPressed: () => _setTracking(true),
                              child: Text(l10n.productBatchesTrackOnButton)),
                      ],
                    )
                  else ...[
                    Text(
                        '${l10n.productColumnsStockLabel}: '
                        '${stockQty(batches.fold<num>(0, (s, b) => s + b.stock))}',
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 12),
                    table(batches),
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

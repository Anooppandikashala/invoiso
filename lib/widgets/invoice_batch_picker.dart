import 'package:flutter/material.dart';

import 'package:invoiso/utils/formatters.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/product_batch.dart';
import 'package:invoiso/widgets/purchase_batch_fields.dart';
import 'package:invoiso/utils/stock_qty.dart';

/// Batch-wise stock (BatchStockPlan.md P4): one part of a sale line split
/// across batches.
typedef BatchPart = ({ProductBatch batch, num qty});

/// Splits [qty] across [batches] (already earliest-expiry first), starting
/// with [first]: each takes what it still has after [used] (qty already on
/// other lines, by batch id); expired batches are skipped; what no batch
/// covers stays on the first part (its batch goes negative — D5 / D8).
List<BatchPart> splitAcrossBatches(
    List<ProductBatch> batches, num qty, ProductBatch first,
    {Map<String, num> used = const {}, DateTime? today}) {
  final now = today ?? DateTime.now();
  final order = [
    first,
    ...batches.where((b) => b.id != first.id && !b.isExpired(now)),
  ];
  final parts = <BatchPart>[];
  num left = qty;
  for (final b in order) {
    if (left <= 0) break;
    final free = stockQty(b.stock - (used[b.id] ?? 0));
    final take = free < left ? (free < 0 ? 0 : free) : left;
    if (take > 0) parts.add((batch: b, qty: take));
    left = stockQty(left - take);
  }
  if (left > 0) {
    if (parts.isNotEmpty && parts.first.batch.id == first.id) {
      parts[0] = (batch: first, qty: stockQty(parts.first.qty + left));
    } else {
      parts.insert(0, (batch: first, qty: left));
    }
  }
  return parts;
}

/// Picks the batch a sale line takes from. [batches] in earliest-expiry
/// order; the first row has focus, so Enter takes it (arrows move). An
/// expired batch asks first unless [confirmExpired] is false (a return of
/// expired goods is normal). Null when cancelled.
Future<ProductBatch?> showInvoiceBatchPicker(BuildContext context,
    {required String productName,
    required List<ProductBatch> batches,
    required String currencySymbol,
    bool confirmExpired = true,
    Future<ProductBatch?> Function()? onNewBatch}) {
  return showDialog<ProductBatch>(
    context: context,
    builder: (ctx) => _BatchPickerDialog(
        productName: productName,
        batches: batches,
        currencySymbol: currencySymbol,
        confirmExpired: confirmExpired,
        onNewBatch: onNewBatch),
  );
}

class _BatchPickerDialog extends StatelessWidget {
  final String productName;
  final List<ProductBatch> batches;
  final String currencySymbol;
  final bool confirmExpired;
  // Credit note: a return may be of a batch never entered here.
  final Future<ProductBatch?> Function()? onNewBatch;

  const _BatchPickerDialog(
      {required this.productName,
      required this.batches,
      required this.currencySymbol,
      required this.confirmExpired,
      this.onNewBatch});

  Future<void> _pick(BuildContext context, ProductBatch b) async {
    final l10n = AppLocalizations.of(context)!;
    if (confirmExpired && b.isExpired(DateTime.now())) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          title: Text(l10n.productMgmtExpiredLabel),
          content: Text(l10n.invoiceBatchExpiredConfirm(
              b.batchNumber, formatMonthYear(b.expiryDate))),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l10n.actionCancel)),
            ElevatedButton(
                onPressed: () => Navigator.pop(c, true),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                child: Text(l10n.createInvoiceAddAnywayButton)),
          ],
        ),
      );
      if (ok != true) return;
    }
    if (context.mounted) Navigator.pop(context, b);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final today = DateTime.now();
    return AlertDialog(
          title: Text('${l10n.invoiceBatchPickerTitle} · $productName'),
          content: SizedBox(
            width: 520,
            child: ListView(
              shrinkWrap: true,
              children: [
                for (final b in batches)
                  ListTile(
                    key: ValueKey('batch-${b.id}'),
                    dense: true,
                    autofocus: b == batches.first,
                    title: Text(b.batchNumber,
                        style: TextStyle(
                            color: b.isExpired(today) || b.stock <= 0 ? Colors.grey : null,
                            fontWeight: FontWeight.w600)),
                    subtitle: Text([
                      if (b.expiryDate != null)
                        '${l10n.productMgmtExpiryDateLabel}: ${formatMonthYear(b.expiryDate)}'
                            '${b.isExpired(today) ? ' (${l10n.productMgmtExpiredLabel})' : ''}',
                      if (b.mrp != null)
                        '${l10n.productMgmtMrpLabel}: $currencySymbol${AmountFormat.money(b.mrp!)}',
                      if (b.salePrice != null)
                        '${l10n.purchaseBillMgmtSaleRateLabel}: $currencySymbol${AmountFormat.money(b.salePrice!)}',
                    ].join(' · ')),
                    trailing: Text('${l10n.productColumnsStockLabel}: ${b.stock}',
                        style: TextStyle(color: b.stock <= 0 ? Colors.red : null)),
                    onTap: () => _pick(context, b),
                  ),
              ],
            ),
          ),
          actions: [
            if (onNewBatch != null)
              TextButton.icon(
                icon: const Icon(Icons.add, size: 18),
                label: Text(l10n.invoiceBatchNewButton),
                onPressed: () async {
                  final b = await onNewBatch!();
                  if (b != null && context.mounted) Navigator.pop(context, b);
                },
              ),
            TextButton(
                onPressed: () => Navigator.pop(context), child: Text(l10n.actionCancel)),
          ],
    );
  }
}

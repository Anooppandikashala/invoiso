import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/common/constants.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/providers/repositories.dart';
import 'package:invoiso/services/pdf/pdf_settings.dart';

/// Settings → Column Labels: custom item-table headings for the built-in PDF
/// templates and thermal receipts. Qty keeps its own setting (saved into each
/// new invoice); the rest are read when a PDF is made.
class ColumnLabelsSettingsScreen extends ConsumerStatefulWidget {
  const ColumnLabelsSettingsScreen({super.key});

  @override
  ConsumerState<ColumnLabelsSettingsScreen> createState() =>
      _ColumnLabelsSettingsScreenState();
}

class _ColumnLabelsSettingsScreenState
    extends ConsumerState<ColumnLabelsSettingsScreen> {
  static const _qtyKey = 'qty';
  static const _suggestions = {
    'slNo': ['Sl No', '#', 'S.No', 'No.'],
    'item': ['Item', 'Description', 'Service', 'Particulars', 'Product'],
    _qtyKey: ['Qty', 'Hours', 'Days', 'Units', 'Words', 'Nos'],
    'hsn': ['HSN/SAC', 'HSN', 'SAC', 'HS Code'],
    'price': ['Price', 'Rate', 'Unit Price', 'Fee', 'Charges'],
    'tax': ['Tax', 'Sales Tax', 'VAT', 'GST'],
    'discount': ['Discount', 'Disc.', 'Less'],
    'total': ['Total', 'Amount', 'Line Total'],
  };

  final Map<String, TextEditingController> _controllers = {
    for (final k in [...kColumnLabelKeys, _qtyKey]) k: TextEditingController(),
  };
  bool _isLoading = true;
  bool _isSaving = false;
  bool _isIndia = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _load() async {
    final settingsRepo = ref.read(settingsRepositoryProvider);
    final labels =
        parseColumnLabels(await settingsRepo.getSetting(SettingKey.columnLabels));
    final qty = await settingsRepo.getQuantityLabel();
    final company =
        await ref.read(companyInfoRepositoryProvider).getCompanyInfo();
    if (!mounted) return;
    setState(() {
      for (final k in kColumnLabelKeys) {
        _controllers[k]!.text = labels[k] ?? '';
      }
      _controllers[_qtyKey]!.text = qty;
      _isIndia = isIndiaCountry(company?.country);
      _isLoading = false;
    });
  }

  Future<void> _save() async {
    if (_isSaving) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isSaving = true);
    try {
      final settingsRepo = ref.read(settingsRepositoryProvider);
      final labels = {
        for (final k in kColumnLabelKeys)
          if (_controllers[k]!.text.trim().isNotEmpty)
            k: _controllers[k]!.text.trim(),
      };
      await Future.wait([
        settingsRepo.setSetting(SettingKey.columnLabels, jsonEncode(labels)),
        settingsRepo.setSetting(
            SettingKey.quantityLabel, _controllers[_qtyKey]!.text.trim()),
      ]);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.columnLabelsSavedMessage)),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Widget _field(String key, String label, String defaultName, IconData icon,
      {String? helper}) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: _controllers[key],
        maxLength: kColumnLabelMaxLength,
        decoration: InputDecoration(
          labelText: label,
          hintText: l10n.columnLabelsDefaultHint(defaultName),
          helperText: helper,
          helperMaxLines: 3,
          isDense: true,
          prefixIcon: Icon(icon),
          suffixIcon: PopupMenuButton<String>(
            tooltip: l10n.columnLabelsSuggestionsTooltip,
            icon: const Icon(Icons.arrow_drop_down),
            onSelected: (v) => setState(() => _controllers[key]!.text = v),
            itemBuilder: (_) => [
              for (final s in _suggestions[key]!)
                PopupMenuItem(value: s, child: Text(s)),
            ],
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppBorderRadius.xsmall),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final appBar = AppBar(
      title: Text(l10n.columnLabelsScreenTitle),
      backgroundColor: Theme.of(context).appBarTheme.backgroundColor ??
          Theme.of(context).primaryColor,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: false,
    );
    final background =
        Theme.of(context).brightness == Brightness.dark ? null : Colors.grey[50];
    if (_isLoading) {
      return Scaffold(
        backgroundColor: background,
        appBar: appBar,
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final mutedStyle =
        TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant);

    return Scaffold(
      backgroundColor: background,
      appBar: appBar,
      body: Row(
        children: [
          SizedBox(
            width: 240,
            child: Container(
              color: Theme.of(context).colorScheme.surfaceContainer,
              child: Column(
                children: [
                  const Spacer(),
                  // Save button pinned at bottom
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _isSaving ? null : _save,
                        icon: _isSaving
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2, color: Colors.white))
                            : const Icon(Icons.save_rounded),
                        label: Text(_isSaving
                            ? l10n.createInvoiceSavingEllipsisLabel
                            : l10n.actionSave),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).primaryColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(AppBorderRadius.small),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          VerticalDivider(
              width: 1, color: Theme.of(context).colorScheme.outlineVariant),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 28),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 900),
                  child: Card(
                    elevation: 4,
                    color: Theme.of(context).colorScheme.surfaceContainer,
                    shadowColor: Colors.black.withValues(alpha: 0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(l10n.columnLabelsIntro, style: mutedStyle),
                          const SizedBox(height: 12),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.orange.withValues(alpha: 0.12),
                              borderRadius:
                                  BorderRadius.circular(AppBorderRadius.xsmall),
                              border: Border.all(
                                  color: Colors.orange.withValues(alpha: 0.5)),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(Icons.warning_amber_rounded,
                                    color: Colors.orange),
                                const SizedBox(width: 8),
                                Expanded(child: Text(l10n.columnLabelsWarning)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(l10n.columnLabelsScopeNote, style: mutedStyle),
                          const SizedBox(height: 20),
                          _field('slNo', l10n.columnLabelsSlNoLabel, 'Sl No',
                              Icons.format_list_numbered),
                          _field('item', l10n.columnLabelsItemLabel,
                              'Item Name', Icons.inventory_2_outlined),
                          _field(_qtyKey, l10n.invoiceSettingsQuantityColumnLabel,
                              'Qty', Icons.tag,
                              helper: l10n.columnLabelsQtyNote),
                          _field('hsn', l10n.columnLabelsHsnLabel,
                              _isIndia ? 'HSN/SAC' : 'HS Code', Icons.qr_code_2),
                          _field('price', l10n.columnLabelsPriceLabel,
                              'Price / Rate', Icons.sell_outlined),
                          _field('tax', l10n.columnLabelsTaxLabel, 'Tax',
                              Icons.percent),
                          _field('discount', l10n.columnLabelsDiscountLabel,
                              'Discount', Icons.discount_outlined),
                          _field('total', l10n.columnLabelsTotalLabel, 'Total',
                              Icons.functions),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/common/constants.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/providers/attachments_settings_provider.dart';
import 'package:invoiso/providers/batch_stock_settings_provider.dart';
import 'package:invoiso/providers/cash_exchange_settings_provider.dart';
import 'package:invoiso/providers/delivery_notes_settings_provider.dart';
import 'package:invoiso/providers/markup_settings_provider.dart';
import 'package:invoiso/providers/purchase_bills_settings_provider.dart';
import 'package:invoiso/providers/repositories.dart';
import 'package:invoiso/providers/returns_settings_provider.dart';
import 'package:invoiso/utils/session_manager.dart';

class AccessibilityScreen extends ConsumerStatefulWidget {
  const AccessibilityScreen({super.key});

  @override
  ConsumerState<AccessibilityScreen> createState() =>
      _AccessibilityScreenState();
}

class _AccessibilityScreenState extends ConsumerState<AccessibilityScreen> {
  bool _cashExchangeEnabled = false;
  bool _reportsAdminOnly = false;
  bool _purchaseBillsAdminOnly = false;
  static const _idleLogoutOptions = [5, 10, 15, 20, 25, 30, 60, 0]; // 0 = none
  int _idleLogoutMinutes = SessionManager.defaultIdleMinutes;

  @override
  void initState() {
    super.initState();
    _loadCashExchangeEnabled();
    _loadReportsAdminOnly();
    _loadPurchaseBillsAdminOnly();
    _loadIdleLogoutMinutes();
  }

  // Saved immediately and pushed to the provider so the dashboard sidebar
  // shows/hides the Credit Notes / Debit Notes tabs without a restart.
  Future<void> _setReturnsEnabled(bool value) async {
    await ref
        .read(settingsRepositoryProvider)
        .setSetting(SettingKey.returnsEnabled, value.toString());
    ref.read(returnsEnabledProvider.notifier).state = value;
  }

  // Same pattern: the dashboard shows/hides the Delivery Notes tab live.
  Future<void> _setDeliveryNotesEnabled(bool value) async {
    await ref
        .read(settingsRepositoryProvider)
        .setSetting(SettingKey.deliveryNotesEnabled, value.toString());
    ref.read(deliveryNotesEnabledProvider.notifier).state = value;
  }

  Future<void> _loadReportsAdminOnly() async {
    final v = await ref
        .read(settingsRepositoryProvider)
        .getSetting(SettingKey.reportsAdminOnly);
    if (!mounted) return;
    setState(() => _reportsAdminOnly = v == 'true');
  }

  Future<void> _setReportsAdminOnly(bool value) async {
    await ref
        .read(settingsRepositoryProvider)
        .setSetting(SettingKey.reportsAdminOnly, value.toString());
    if (!mounted) return;
    setState(() => _reportsAdminOnly = value);
  }

  Future<void> _loadPurchaseBillsAdminOnly() async {
    final v = await ref
        .read(settingsRepositoryProvider)
        .getSetting(SettingKey.purchaseBillsAndSuppliersAdminOnly);
    if (!mounted) return;
    setState(() => _purchaseBillsAdminOnly = v == 'true');
  }

  Future<void> _setPurchaseBillsAdminOnly(bool value) async {
    await ref
        .read(settingsRepositoryProvider)
        .setSetting(SettingKey.purchaseBillsAndSuppliersAdminOnly, value.toString());
    if (!mounted) return;
    setState(() => _purchaseBillsAdminOnly = value);
  }

  Future<void> _loadIdleLogoutMinutes() async {
    final v = int.tryParse(await ref
            .read(settingsRepositoryProvider)
            .getSetting(SettingKey.idleLogoutMinutes) ??
        '');
    if (!mounted || !_idleLogoutOptions.contains(v)) return;
    setState(() => _idleLogoutMinutes = v!);
  }

  // Applies at once: the running idle timer restarts with the new time.
  Future<void> _setIdleLogoutMinutes(int? value) async {
    if (value == null) return;
    await ref
        .read(settingsRepositoryProvider)
        .setSetting(SettingKey.idleLogoutMinutes, value.toString());
    SessionManager.setIdleMinutes(value);
    if (!mounted) return;
    setState(() => _idleLogoutMinutes = value);
  }

  Future<void> _loadCashExchangeEnabled() async {
    final v = await ref
        .read(settingsRepositoryProvider)
        .getSetting(SettingKey.cashUpiExchangeEnabled);
    if (!mounted) return;
    setState(() => _cashExchangeEnabled = v == 'true');
  }

  Future<void> _setCashExchangeEnabled(bool value) async {
    await ref
        .read(settingsRepositoryProvider)
        .setSetting(SettingKey.cashUpiExchangeEnabled, value.toString());
    if (!mounted) return;
    setState(() => _cashExchangeEnabled = value);
    ref.read(cashUpiExchangeEnabledProvider.notifier).state = value;
  }

  // Turning on moves every product's stock into batches, so it asks first.
  Future<void> _setBatchStockMode(bool value) async {
    final repo = ref.read(batchRepositoryProvider);
    if (!value) {
      await repo.disableBatchStockMode();
      ref.read(batchStockModeProvider.notifier).state = false;
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.batchStockEnableDialogTitle),
        content: Text(l10n.batchStockEnableDialogMessage),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.actionCancel)),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l10n.batchStockEnableButton)),
        ],
      ),
    );
    if (ok != true) return;
    final count = await repo.enableBatchStockMode();
    if (!mounted) return;
    ref.read(batchStockModeProvider.notifier).state = true;
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.batchStockEnabledMessage(count))));
  }

  Future<void> _setAttachmentsEnabled(bool value) async {
    await ref
        .read(settingsRepositoryProvider)
        .setSetting(SettingKey.attachmentsEnabled, value.toString());
    ref.read(attachmentsEnabledProvider.notifier).state = value;
  }

  Future<void> _setMarkupEnabled(bool value) async {
    await ref
        .read(settingsRepositoryProvider)
        .setSetting(SettingKey.markupEnabled, value.toString());
    ref.read(markupEnabledProvider.notifier).state = value;
  }

  // Saved immediately and pushed to the provider so the dashboard sidebar
  // shows/hides the Purchase Bills / Suppliers tabs without a restart.
  Future<void> _setEnablePurchaseBills(bool value) async {
    await ref
        .read(settingsRepositoryProvider)
        .setSetting(SettingKey.enablePurchaseBillsAndSuppliers, value.toString());
    ref.read(enablePurchaseBillsAndSuppliersProvider.notifier).state = value;
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? null
          : Colors.grey[50],
      appBar: AppBar(
        title: Text(l10n.settingsNavAccessibilityLabel),
        backgroundColor:
            Theme.of(context).appBarTheme.backgroundColor ?? primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 820),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (!Platform.isAndroid) ...[
                  Text(l10n.dashboardKeyboardShortcutsTitle,
                      style: const TextStyle(
                          fontSize: AppFontSize.large,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(
                    l10n.accessibilityShortcutsSubtitle,
                    style: TextStyle(
                        fontSize: AppFontSize.small,
                        color: Theme.of(context).colorScheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    elevation: 0,
                    color: Theme.of(context).colorScheme.surfaceContainer,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(AppBorderRadius.medium),
                      side: BorderSide(
                          color: Theme.of(context).colorScheme.outlineVariant),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 8),
                      child: Column(
                        children: AppShortcuts.all(context)
                            .map((s) => Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 10),
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .surfaceContainerHighest,
                                          borderRadius:
                                              BorderRadius.circular(6),
                                          border: Border.all(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .outlineVariant),
                                        ),
                                        child: Text(s.$1,
                                            style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600)),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: Text(s.$2,
                                            style:
                                                const TextStyle(fontSize: 13)),
                                      ),
                                    ],
                                  ),
                                ))
                            .toList(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
                Text(l10n.accessibilityOptionalFeaturesSectionTitle,
                    style: const TextStyle(
                        fontSize: AppFontSize.large,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                Card(
                  elevation: 0,
                  color: Theme.of(context).colorScheme.surfaceContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppBorderRadius.medium),
                    side: BorderSide(
                        color: Theme.of(context).colorScheme.outlineVariant),
                  ),
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 8),
                    secondary: const Icon(Icons.currency_exchange),
                    title: Text(l10n.accessibilityCashExchangeLabel,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(l10n.accessibilityCashExchangeSubtitle,
                        style: TextStyle(
                            fontSize: AppFontSize.xsmall,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant)),
                    value: _cashExchangeEnabled,
                    onChanged: _setCashExchangeEnabled,
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  elevation: 0,
                  color: Theme.of(context).colorScheme.surfaceContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppBorderRadius.medium),
                    side: BorderSide(
                        color: Theme.of(context).colorScheme.outlineVariant),
                  ),
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 8),
                    secondary: const Icon(Icons.bar_chart_outlined),
                    title: Text(l10n.accessibilityReportsAdminOnlyLabel,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(l10n.accessibilityReportsAdminOnlySubtitle,
                        style: TextStyle(
                            fontSize: AppFontSize.xsmall,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant)),
                    value: _reportsAdminOnly,
                    onChanged: _setReportsAdminOnly,
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  elevation: 0,
                  color: Theme.of(context).colorScheme.surfaceContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppBorderRadius.medium),
                    side: BorderSide(
                        color: Theme.of(context).colorScheme.outlineVariant),
                  ),
                  child: Column(
                    children: [
                      SwitchListTile(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 8),
                        secondary: const Icon(Icons.local_shipping_outlined),
                        title: Text(
                            l10n.settingsEnablePurchaseBillsSuppliersLabel,
                            style: const TextStyle(fontWeight: FontWeight.w600)),
                        subtitle: Text(
                            l10n.settingsEnablePurchaseBillsSuppliersSubtitle,
                            style: TextStyle(
                                fontSize: AppFontSize.xsmall,
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant)),
                        value:
                            ref.watch(enablePurchaseBillsAndSuppliersProvider),
                        onChanged: _setEnablePurchaseBills,
                      ),
                      // Purchase costs / supplier dues are business data,
                      // like Reports.
                      if (ref.watch(enablePurchaseBillsAndSuppliersProvider)) ...[
                        Divider(
                            height: 1,
                            color:
                                Theme.of(context).colorScheme.outlineVariant),
                        SwitchListTile(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 8),
                          secondary:
                              const Icon(Icons.admin_panel_settings_outlined),
                          title: Text(
                              l10n.accessibilityPurchaseBillsAdminOnlyLabel,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w600)),
                          subtitle: Text(
                              l10n.accessibilityPurchaseBillsAdminOnlySubtitle,
                              style: TextStyle(
                                  fontSize: AppFontSize.xsmall,
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant)),
                          value: _purchaseBillsAdminOnly,
                          onChanged: _setPurchaseBillsAdminOnly,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  elevation: 0,
                  color: Theme.of(context).colorScheme.surfaceContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppBorderRadius.medium),
                    side: BorderSide(
                        color: Theme.of(context).colorScheme.outlineVariant),
                  ),
                  child: SwitchListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    secondary: const Icon(Icons.assignment_return_outlined),
                    title: Text(l10n.returnsSettingTitle,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(l10n.returnsSettingSubtitle,
                        style: TextStyle(
                            fontSize: AppFontSize.xsmall,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant)),
                    value: ref.watch(returnsEnabledProvider),
                    onChanged: _setReturnsEnabled,
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  elevation: 0,
                  color: Theme.of(context).colorScheme.surfaceContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppBorderRadius.medium),
                    side: BorderSide(
                        color: Theme.of(context).colorScheme.outlineVariant),
                  ),
                  child: SwitchListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    secondary: const Icon(Icons.outbox_outlined),
                    title: Text(l10n.deliveryNotesSettingTitle,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(l10n.deliveryNotesSettingSubtitle,
                        style: TextStyle(
                            fontSize: AppFontSize.xsmall,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant)),
                    value: ref.watch(deliveryNotesEnabledProvider),
                    onChanged: _setDeliveryNotesEnabled,
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  elevation: 0,
                  color: Theme.of(context).colorScheme.surfaceContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppBorderRadius.medium),
                    side: BorderSide(
                        color: Theme.of(context).colorScheme.outlineVariant),
                  ),
                  child: SwitchListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    secondary: const Icon(Icons.inventory_2_outlined),
                    title: Text(l10n.accessibilityBatchStockLabel,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(l10n.accessibilityBatchStockSubtitle,
                        style: TextStyle(
                            fontSize: AppFontSize.xsmall,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant)),
                    value: ref.watch(batchStockModeProvider),
                    onChanged: _setBatchStockMode,
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  elevation: 0,
                  color: Theme.of(context).colorScheme.surfaceContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppBorderRadius.medium),
                    side: BorderSide(
                        color: Theme.of(context).colorScheme.outlineVariant),
                  ),
                  child: SwitchListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    secondary: const Icon(Icons.attach_file),
                    title: Text(l10n.accessibilityAttachmentsLabel,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(l10n.accessibilityAttachmentsSubtitle,
                        style: TextStyle(
                            fontSize: AppFontSize.xsmall,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant)),
                    value: ref.watch(attachmentsEnabledProvider),
                    onChanged: _setAttachmentsEnabled,
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  elevation: 0,
                  color: Theme.of(context).colorScheme.surfaceContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppBorderRadius.medium),
                    side: BorderSide(
                        color: Theme.of(context).colorScheme.outlineVariant),
                  ),
                  child: SwitchListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    secondary: const Icon(Icons.trending_up),
                    title: Text(l10n.accessibilityMarkupLabel,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(l10n.accessibilityMarkupSubtitle,
                        style: TextStyle(
                            fontSize: AppFontSize.xsmall,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant)),
                    value: ref.watch(markupEnabledProvider),
                    onChanged: _setMarkupEnabled,
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  elevation: 0,
                  color: Theme.of(context).colorScheme.surfaceContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppBorderRadius.medium),
                    side: BorderSide(
                        color: Theme.of(context).colorScheme.outlineVariant),
                  ),
                  child: ListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    leading: const Icon(Icons.timer_outlined),
                    title: Text(l10n.accessibilityIdleLogoutLabel,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(l10n.accessibilityIdleLogoutSubtitle,
                        style: TextStyle(
                            fontSize: AppFontSize.xsmall,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant)),
                    trailing: DropdownButton<int>(
                      value: _idleLogoutMinutes,
                      underline: const SizedBox.shrink(),
                      items: [
                        for (final m in _idleLogoutOptions)
                          DropdownMenuItem(
                              value: m,
                              child: Text(m == 0
                                  ? l10n.commonNoneLabel
                                  : m == 60
                                      ? l10n.accessibilityIdleLogoutOneHour
                                      : l10n.accessibilityIdleLogoutMinutes(m))),
                      ],
                      onChanged: _setIdleLogoutMinutes,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

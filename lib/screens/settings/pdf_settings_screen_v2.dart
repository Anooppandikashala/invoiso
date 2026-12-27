import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:invoiso/database/settings_service.dart';
import 'package:invoiso/providers/attachments_settings_provider.dart';
import 'package:invoiso/providers/repositories.dart';

import 'package:invoiso/common/common.dart';
import 'package:invoiso/common/constants.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/widgets/template_list_tile.dart';
import 'package:invoiso/widgets/block_layout_sketch.dart';
import 'dart:async';
import 'dart:convert';
import 'package:pdf/pdf.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:invoiso/services/pdf/pdf_service.dart';
import 'package:invoiso/services/pdf/pdf_font_service.dart';
import 'package:invoiso/services/pdf/pdf_settings.dart';
import 'package:invoiso/services/pdf/pdf_preview_sample.dart';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:printing/printing.dart';
import 'package:invoiso/services/thermal_printer_service_v1.dart';
import 'package:invoiso/models/custom_invoice_layout.dart';
import 'package:invoiso/models/custom_field_def.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_attachment.dart';
import 'package:invoiso/screens/settings/template_store_dialog.dart';
import 'package:invoiso/services/templates/active_template_pack.dart';
import 'package:intl/intl.dart';
import 'package:invoiso/services/licensing/licence_service.dart';
import 'package:invoiso/services/licensing/template_catalog.dart';
import 'package:invoiso/services/templates/template_pack_store.dart';

typedef _PreviewExtras = ({
  List<CustomFieldDef> invoiceFields,
  bool extraCharge,
  CurrencyOption currency,
  String? title,
  String quantityLabel,
  String taxMode,
  double taxRate,
  bool hideInvoiceNumber,
  String? notes,
  List<PdfAttachmentImage> photos,
});

class PdfSettingsScreenV2 extends ConsumerStatefulWidget {
  final VoidCallback? onNavigateToCustomization;
  final VoidCallback? onEnterLicenceKey;
  // "Get more templates": the Marketplace screen when given, else the store dialog.
  final VoidCallback? onOpenMarketplace;

  const PdfSettingsScreenV2(
      {super.key, this.onNavigateToCustomization, this.onEnterLicenceKey, this.onOpenMarketplace});

  @override
  ConsumerState<PdfSettingsScreenV2> createState() =>
      _PdfSettingsScreenV2State();
}

class _PdfSettingsScreenV2State extends ConsumerState<PdfSettingsScreenV2> {
  Uint8List? _previewPdfBytes;
  PdfPageFormat _previewPaper = PdfPageFormat.a4; // the preview's own paper, for Print
  bool _previewIsLoading = true;
  bool _useLivePdfPreview = true;
  Timer? _previewDebounceTimer;
  PdfGenerationSettings? _basePdfSettings;
  // Invoice-form settings outside PdfGenerationSettings that the preview
  // sample fills with dummy values (see _loadPreviewExtras).
  _PreviewExtras? _previewExtras;
  int _previewVersion = 0;
  int _previewRequest = 0; // latest preview request; older results are dropped

  InvoiceTemplate _savedTemplate = InvoiceTemplate.classic;
  InvoiceTemplate _previewedTemplate = InvoiceTemplate.classic;
  List<CustomInvoiceLayout> _customLayouts = [];
  String? _selectedCustomLayoutId;
  Map<String, dynamic>? _savedBlockLayout;
  Map<String, dynamic>? _previewedBlockLayout;
  // Installed .invoiso templates (device-level). A pack's layout lives only in
  // _packInfo (memory) and never in _previewedBlockLayout, which feeds the
  // JSON editor, "save as layout" and the stored custom layout (§9.5b).
  final _packStore = TemplatePackStore();
  List<InstalledPack> _packs = [];
  Map<String, ActiveTemplatePack?> _packInfo = {}; // null = can't be used
  // Licence standing of each installed paid template (tile label, locked or not).
  Map<String, ({TemplateLicenceView view, DateTime? until})> _packViews = {};
  String? _savedPackId;
  String? _selectedPackId;
  // Marketplace list, for the "Get more templates" card (count of designs not installed).
  StoreCatalog? _storeCatalog;
  String? _savedThemeColorHex;
  String? _previewedThemeColorHex;
  final _themeColorController = TextEditingController();
  bool _themeColorInputValid = true;
  PageSize _savedPageSize = PageSize.a4;
  PageSize _previewedPageSize = PageSize.a4;
  // Installed template's own page size; the one above is the built-ins'.
  PageSize _savedPackPageSize = PageSize.a4;
  PageSize _previewedPackPageSize = PageSize.a4;
  bool _savedLandscape = false;
  bool _previewedLandscape = false;

  bool _savedShowTotalQuantity = false;
  bool _previewedShowTotalQuantity = false;
  String _savedAttachmentLayout = 'grid';
  String _previewedAttachmentLayout = 'grid';
  bool _savedRepeatTableHeader = false;
  bool _previewedRepeatTableHeader = false;
  final _thermalWidthMarginController = TextEditingController();
  String _savedThermalWidthMargin = '1';
  String _previewedThermalWidthMargin = '1';
  String _savedThermalItemLayout = 'table';
  String _previewedThermalItemLayout = 'table';
  String _savedThermalCompanyNameSize = 'medium';
  String _previewedThermalCompanyNameSize = 'medium';
  String _savedPdfFontSize = 'medium';
  String _previewedPdfFontSize = 'medium';
  // Page margins setting (preset + letterhead space at top).
  PdfPageMargins _savedPdfMargins = const PdfPageMargins();
  PdfPageMargins _previewedPdfMargins = const PdfPageMargins();
  final _letterheadTopController = TextEditingController(text: '0');
  // Per-section PDF text sizes; '' = same as overall (_previewedPdfFontSize).
  static const _pdfSectionSizeKeys = [
    SettingKey.pdfCompanyNameFontSize,
    SettingKey.pdfDocTitleFontSize,
    SettingKey.pdfTableHeaderFontSize,
    SettingKey.pdfTableItemsFontSize,
    SettingKey.pdfTotalsFontSize,
  ];
  Map<SettingKey, String> _savedPdfSectionSizes = {};
  Map<SettingKey, String> _previewedPdfSectionSizes = {};
  bool _showPdfSectionSizes = false;
  bool _isSaving = false;

  static const _presetThemeColors = [
    Color(0xFF002E78),
    Color(0xFF2563EB),
    Color(0xFF047857),
    Color(0xFF7C2D12),
    Color(0xFF6D28D9),
  ];

  @override
  void initState() {
    super.initState();
    _loadTemplate();
    _loadStoreCatalog();
  }

  /// Saved copy first, then one refresh (public catalog.json; offline → saved copy).
  Future<void> _loadStoreCatalog() async {
    final service = TemplateCatalogService();
    for (final load in [service.cached, service.refresh]) {
      final catalog = await load();
      if (!mounted) return;
      if (catalog != null) setState(() => _storeCatalog = catalog);
    }
  }

  /// Available marketplace templates not installed on this computer.
  int get _templatesToAdd => (_storeCatalog?.templates ?? const <StoreTemplate>[])
      .where((t) => t.status == 'available' && !_packs.any((p) => p.templateId == t.id))
      .length;

  Widget _getMoreTemplatesCard(AppLocalizations l10n) {
    final scheme = Theme.of(context).colorScheme;
    final count = _templatesToAdd;
    return Material(
      color: scheme.primaryContainer.withValues(alpha: 0.35),
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () async {
          if (widget.onOpenMarketplace != null) return widget.onOpenMarketplace!();
          await showTemplateStoreDialog(context);
          await _loadPacks();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
          child: Row(
            children: [
              Icon(Icons.storefront_outlined, size: 20, color: scheme.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.pdfStoreCardTitle,
                        style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600)),
                    Text(l10n.pdfStoreCardSubtitle(count),
                        style: TextStyle(fontSize: 11, color: scheme.onSurfaceVariant)),
                  ],
                ),
              ),
              if (count > 0)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(color: scheme.primary, borderRadius: BorderRadius.circular(10)),
                  child: Text('$count',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: scheme.onPrimary)),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _loadTemplate() async {
    final results = await Future.wait([
      ref.read(settingsRepositoryProvider).getInvoiceTemplate(),
      ref.read(settingsRepositoryProvider).getPdfThemeColor(),
      ref.read(settingsRepositoryProvider).getPageSize(),
      ref.read(settingsRepositoryProvider).getShowTotalQuantity(),
      ref
          .read(settingsRepositoryProvider)
          .getSetting(SettingKey.thermalWidthMargin),
      ref
          .read(settingsRepositoryProvider)
          .getSetting(SettingKey.thermalItemLayout),
      ref
          .read(settingsRepositoryProvider)
          .getSetting(SettingKey.thermalCompanyNameSize),
      ref.read(settingsRepositoryProvider).getPdfLandscape(),
      ref.read(settingsRepositoryProvider).getSetting(SettingKey.pdfFontSize),
      for (final key in _pdfSectionSizeKeys)
        ref.read(settingsRepositoryProvider).getSetting(key),
      ref
          .read(settingsRepositoryProvider)
          .getSetting(SettingKey.attachmentLayout),
      ref
          .read(settingsRepositoryProvider)
          .getSetting(SettingKey.pdfRepeatTableHeader),
      ref.read(settingsRepositoryProvider).getSetting(SettingKey.pdfMarginPreset),
      ref.read(settingsRepositoryProvider).getSetting(SettingKey.pdfLetterheadTopMm),
    ]);
    final saved = results[0] as InvoiceTemplate;
    final savedThemeColor = results[1] as String?;
    final savedPageSize = results[2] as PageSize;
    final savedShowTotalQty = results[3] as bool;
    final savedThermalWidthMargin = results[4] as String?;
    final savedThermalItemLayout = results[5] as String?;
    final savedThermalCompanyNameSize = results[6] as String?;
    final savedLandscape = results[7] as bool;
    final savedPdfFontSize = results[8] as String?;
    final savedPdfSectionSizes = {
      for (var i = 0; i < _pdfSectionSizeKeys.length; i++)
        _pdfSectionSizeKeys[i]: (results[9 + i] as String?) ?? '',
    };
    final savedAttachmentLayout =
        results[9 + _pdfSectionSizeKeys.length] == 'list' ? 'list' : 'grid';
    final savedRepeatTableHeader =
        results[10 + _pdfSectionSizeKeys.length] == 'true';
    final savedPdfMargins = PdfPageMargins.fromSettings(
        results[11 + _pdfSectionSizeKeys.length] as String?,
        results[12 + _pdfSectionSizeKeys.length] as String?);
    if (!mounted) return;
    final customLayouts =
        await ref.read(settingsRepositoryProvider).getCustomInvoiceLayouts();
    if (!mounted) return;
    final activeLayoutRaw =
        await ref.read(settingsRepositoryProvider).getSetting(
              SettingKey.activeCustomLayout,
            );
    final activeLayout = _parseStoredLayout(activeLayoutRaw);
    final activeStoredLayout = activeLayout != null &&
            customLayouts.any((layout) => layout.id == activeLayout.id)
        ? activeLayout
        : null;
    final previewedTemplate =
        effectiveInvoiceTemplateForPageSize(saved, savedPageSize);
    final activeThemeColor =
        activeStoredLayout?.effectiveThemeColorHex ?? savedThemeColor;
    if (!mounted) return;
    setState(() {
      _customLayouts = customLayouts;
      _selectedCustomLayoutId = activeStoredLayout?.id;
      _savedBlockLayout = activeStoredLayout?.blockLayout;
      _previewedBlockLayout = activeStoredLayout?.blockLayout;
      _savedTemplate = saved;
      _previewedTemplate = previewedTemplate;
      _savedThemeColorHex = activeThemeColor;
      _previewedThemeColorHex = activeThemeColor;
      _themeColorController.text = activeThemeColor ?? '';
      _savedPageSize = savedPageSize;
      _previewedPageSize = savedPageSize;
      _savedLandscape = savedLandscape;
      _previewedLandscape = savedLandscape;
      _savedShowTotalQuantity = savedShowTotalQty;
      _previewedShowTotalQuantity = savedShowTotalQty;
      _savedAttachmentLayout = savedAttachmentLayout;
      _previewedAttachmentLayout = savedAttachmentLayout;
      _savedRepeatTableHeader = savedRepeatTableHeader;
      _previewedRepeatTableHeader = savedRepeatTableHeader;
      _savedThermalWidthMargin = savedThermalWidthMargin ?? '1';
      _previewedThermalWidthMargin = _savedThermalWidthMargin;
      _thermalWidthMarginController.text = _savedThermalWidthMargin;
      _savedThermalItemLayout = savedThermalItemLayout ?? 'table';
      _previewedThermalItemLayout = _savedThermalItemLayout;
      _savedThermalCompanyNameSize = savedThermalCompanyNameSize ?? 'medium';
      _previewedThermalCompanyNameSize = _savedThermalCompanyNameSize;
      _savedPdfFontSize = savedPdfFontSize ?? 'medium';
      _previewedPdfFontSize = _savedPdfFontSize;
      _savedPdfMargins = savedPdfMargins;
      _previewedPdfMargins = savedPdfMargins;
      _letterheadTopController.text = '${savedPdfMargins.letterheadTopMm}';
      _savedPdfSectionSizes = savedPdfSectionSizes;
      _previewedPdfSectionSizes = Map.of(savedPdfSectionSizes);
    });
    final activePackId = await ref
        .read(settingsRepositoryProvider)
        .getSetting(SettingKey.activeTemplatePack);
    final packSizeKey = await ref
        .read(settingsRepositoryProvider)
        .getSetting(SettingKey.templatePackPageSize);
    _savedPackPageSize = _previewedPackPageSize =
        PageSize.values.where((s) => s.key == packSizeKey).firstOrNull ?? PageSize.a4;
    await _loadPacks();
    if (mounted &&
        activePackId != null &&
        _packs.any((p) => p.templateId == activePackId)) {
      setState(() {
        _savedPackId = activePackId;
        _selectedPackId = activePackId;
        _selectedCustomLayoutId = null;
        _previewedBlockLayout = null;
        _savedBlockLayout = null;
      });
    }
    try {
      _basePdfSettings = await PDFService.fetchPdfSettings();
    } catch (_) {}
    _schedulePdfPreviewUpdate(immediate: true);
  }

  /// Installed templates + whether each can be used and its licence watermark.
  Future<void> _loadPacks() async {
    final packs = await _packStore.list();
    final info = <String, ActiveTemplatePack?>{
      for (final p in packs)
        p.templateId: await loadActiveTemplatePack(p.templateId, store: _packStore),
    };
    final licences = LicenceService();
    final views = {
      for (final p in packs.where((p) => !p.free)) p.templateId: await licences.viewFor(p.templateId),
    };
    if (!mounted) return;
    setState(() {
      _packs = packs;
      _packInfo = info;
      _packViews = views;
    });
  }

  // Orientation switch: store / custom layouts and every built-in but
  // Compact (A6) and thermal.
  bool get _orientationAvailable =>
      _previewedPack != null ||
      _previewedBlockLayout != null ||
      _previewedTemplate.supportsLandscape;

  ActiveTemplatePack? get _previewedPack =>
      _selectedPackId == null ? null : _packInfo[_selectedPackId];

  /// Page size the selected template prints on: A4 when it has no layout for the chosen one.
  PageSize get _packPageSize =>
      _previewedPack?.pageSizes.contains(_previewedPackPageSize) ?? false
          ? _previewedPackPageSize
          : PageSize.a4;

  Map<String, dynamic>? get _previewedPackLayout =>
      _previewedPack?.layoutFor(_packPageSize.key);

  InstalledPack? get _selectedPack =>
      _packs.where((p) => p.templateId == _selectedPackId).firstOrNull;

  // Name / description / "Active" of what is previewed: installed template,
  // else custom layout, else built-in template.
  String _previewedName(BuildContext context) {
    final pack = _selectedPack;
    if (pack != null) return _withVersion(pack.name, pack.version);
    final custom = _activeCustomLayout;
    if (custom != null) return _withVersion(custom.name, custom.blockLayout?['version']);
    return templateName(context, _previewedTemplate);
  }

  /// "Harbor · v5": store template version (pack, or `version` in imported JSON).
  static String _withVersion(String name, Object? version) =>
      version == null ? name : '$name · v$version';

  String _previewedDescription(BuildContext context) {
    final pack = _selectedPack;
    if (pack != null) return _packDescription(pack, AppLocalizations.of(context)!);
    return _activeCustomLayout?.description ??
        templateDescription(context, _previewedTemplate);
  }

  // Version is in the name now, so the layout's own description when it has one.
  String _packDescription(InstalledPack pack, AppLocalizations l10n) =>
      _packInfo[pack.templateId]?.layout['description']?.toString() ??
      l10n.pdfPackVersion(pack.version);

  bool get _previewedIsSaved => _selectedPackId != null
      ? _selectedPackId == _savedPackId
      : _savedPackId == null && _savedTemplate == _previewedTemplate;

  void _applyPack(InstalledPack pack) {
    setState(() {
      _selectedPackId = pack.templateId;
      _previewedPackPageSize = _packPageSize;
      _selectedCustomLayoutId = null;
      _previewedBlockLayout = null;
    });
    _schedulePdfPreviewUpdate(immediate: true);
  }

  CustomInvoiceLayout? get _activeCustomLayout {
    final id = _selectedCustomLayoutId;
    if (id == null) return null;
    for (final layout in _customLayouts) {
      if (layout.id == id) return layout;
    }
    return null;
  }

  CustomInvoiceLayout? _parseStoredLayout(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return null;
      return CustomInvoiceLayout.fromMap(
        decoded.map((key, value) => MapEntry(key.toString(), value)),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> _saveTemplate({bool showSavedSnackBar = true}) async {
    if (_isSaving) return;
    setState(() => _isSaving = true);
    final activeLayout = _activeCustomLayout;
    final activeLayoutJson = activeLayout == null
        ? null
        : _layoutFromCurrentSettings(
            id: activeLayout.id,
            name: activeLayout.name,
            description: activeLayout.description,
            createdAt: activeLayout.createdAt,
            blockLayout: _previewedBlockLayout,
          ).toJson();
    try {
      await Future.wait([
        ref
            .read(settingsRepositoryProvider)
            .setInvoiceTemplate(_previewedTemplate),
        if (_previewedThemeColorHex == null)
          ref.read(settingsRepositoryProvider).clearPdfThemeColor()
        else
          ref
              .read(settingsRepositoryProvider)
              .setPdfThemeColor(_previewedThemeColorHex!),
        ref.read(settingsRepositoryProvider).setPageSize(_previewedPageSize),
        ref.read(settingsRepositoryProvider).setSetting(
            SettingKey.templatePackPageSize, _previewedPackPageSize.key),
        ref
            .read(settingsRepositoryProvider)
            .setPdfLandscape(_previewedLandscape),
        ref
            .read(settingsRepositoryProvider)
            .setShowTotalQuantity(_previewedShowTotalQuantity),
        ref.read(settingsRepositoryProvider).setSetting(
            SettingKey.thermalWidthMargin,
            (int.tryParse(_previewedThermalWidthMargin.trim()) ?? 1)
                .clamp(-10, 10)
                .toString()),
        ref.read(settingsRepositoryProvider).setSetting(
            SettingKey.thermalItemLayout, _previewedThermalItemLayout),
        ref.read(settingsRepositoryProvider).setSetting(
            SettingKey.thermalCompanyNameSize,
            _previewedThermalCompanyNameSize),
        ref
            .read(settingsRepositoryProvider)
            .setSetting(SettingKey.pdfFontSize, _previewedPdfFontSize),
        ref.read(settingsRepositoryProvider).setSetting(
            SettingKey.pdfMarginPreset, _previewedPdfMargins.preset),
        ref.read(settingsRepositoryProvider).setSetting(
            SettingKey.pdfLetterheadTopMm, '${_previewedPdfMargins.letterheadTopMm}'),
        for (final key in _pdfSectionSizeKeys)
          ref.read(settingsRepositoryProvider).setSetting(
              key, _previewedPdfSectionSizes[key] ?? ''),
        ref.read(settingsRepositoryProvider).setSetting(
            SettingKey.attachmentLayout, _previewedAttachmentLayout),
        ref.read(settingsRepositoryProvider).setSetting(
            SettingKey.pdfRepeatTableHeader,
            _previewedRepeatTableHeader.toString()),
        if (activeLayoutJson != null)
          ref
              .read(settingsRepositoryProvider)
              .setSetting(SettingKey.activeCustomLayout, activeLayoutJson)
        else
          ref
              .read(settingsRepositoryProvider)
              .deleteSetting(SettingKey.activeCustomLayout),
        // Installed template: only its id is stored, never its layout.
        if (_selectedPackId != null)
          ref
              .read(settingsRepositoryProvider)
              .setSetting(SettingKey.activeTemplatePack, _selectedPackId!)
        else
          ref
              .read(settingsRepositoryProvider)
              .deleteSetting(SettingKey.activeTemplatePack),
      ]);
      setState(() {
        _savedTemplate = _previewedTemplate;
        _savedThemeColorHex = _previewedThemeColorHex;
        _savedPageSize = _previewedPageSize;
        _savedPackPageSize = _previewedPackPageSize;
        _savedLandscape = _previewedLandscape;
        _savedShowTotalQuantity = _previewedShowTotalQuantity;
        _savedAttachmentLayout = _previewedAttachmentLayout;
        _savedRepeatTableHeader = _previewedRepeatTableHeader;
        _savedThermalWidthMargin = _previewedThermalWidthMargin;
        _savedThermalItemLayout = _previewedThermalItemLayout;
        _savedThermalCompanyNameSize = _previewedThermalCompanyNameSize;
        _savedPdfFontSize = _previewedPdfFontSize;
        _savedPdfMargins = _previewedPdfMargins;
        _savedPdfSectionSizes = Map.of(_previewedPdfSectionSizes);

        _savedBlockLayout = _previewedBlockLayout;
        _savedPackId = _selectedPackId;
      });
      if (!mounted) return;
      if (showSavedSnackBar) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content:
                Text(AppLocalizations.of(context)!.pdfSettingsSavedSnackbar),
          behavior: SnackBarBehavior.floating,
        ),
      );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  void dispose() {
    _previewDebounceTimer?.cancel();
    _themeColorController.dispose();
    _thermalWidthMarginController.dispose();
    _letterheadTopController.dispose();
    super.dispose();
  }

  void _schedulePdfPreviewUpdate({bool immediate = false}) {
    _previewDebounceTimer?.cancel();
    if (immediate) {
      _generatePdfPreview();
    } else {
      // 300 ms: typing (e.g. a hex colour) rebuilds once, not per keystroke.
      _previewDebounceTimer = Timer(const Duration(milliseconds: 300), () {
        _generatePdfPreview();
      });
    }
  }

  Future<void> _generatePdfPreview() async {
    if (!mounted) return;
    final request = ++_previewRequest;
    setState(() => _previewIsLoading = true);
    try {
      _basePdfSettings ??= await PDFService.fetchPdfSettings();
      _previewExtras ??= await _loadPreviewExtras();
      final base = _basePdfSettings!;

      final pageSize = _previewedPageSize;
      final pageFmt = PDFService.pageSizeToFormat(pageSize);
      final isLandscape = _previewedLandscape && _orientationAvailable;

      final fontSizeScale = pdfFontSizeFromKey(_previewedPdfFontSize).scale;

      final previewSettings = PdfGenerationSettings(
        company: base.company,
        template: _previewedTemplate,
        invoicePrefix: base.invoicePrefix,
        creditNotePrefix: base.creditNotePrefix,
        debitNotePrefix: base.debitNotePrefix,
        deliveryNotePrefix: base.deliveryNotePrefix,
        quotationPrefix: base.quotationPrefix,
        receiptPrefix: base.receiptPrefix,
        showGst: base.showGst,
        showTaxIdSetting: base.showTaxIdSetting,
        showHsnColumnSetting: base.showHsnColumnSetting,
        showQuantity: base.showQuantity,
        showDiscount: base.showDiscount,
        showTypeTag: base.showTypeTag,
        businessType: base.businessType,
        upiEntries: base.upiEntries,
        showQrStr: base.showQrStr,
        showBankDetails: base.showBankDetails,
        bankAccounts: base.bankAccounts,
        logoPosition: base.logoPosition,
        logoSizePx: base.logoSizePx,
        logoBytes: base.logoBytes,
        thankYouNote: base.thankYouNote,
        datePattern: base.datePattern,
        showFooterBranding: base.showFooterBranding,
        showComputerGeneratedNote: base.showComputerGeneratedNote,
        themeColor: _previewedThemeColorHex != null
            ? PdfColor.fromHex(_previewedThemeColorHex!)
            : null,
        signatureBytes: base.signatureBytes,
        signaturePosition: base.signaturePosition,
        signatureSizePx: base.signatureSizePx,
        showPreviousBalance: base.showPreviousBalance,
        // Portrait size + landscape flag: PDFService turns the page, as when printing.
        pageFormat: pageFmt,
        pageSize: pageSize,
        showTotalQuantity: _previewedShowTotalQuantity,
        pdfTheme: base.pdfTheme,
        thermalItemLayout: _previewedThermalItemLayout,
        showAliasName: base.showAliasName,
        watermarkBytes: base.watermarkBytes,
        watermarkOpacity: base.watermarkOpacity,
        showCgstSgst: base.showCgstSgst,
        showTaxColumn: base.showTaxColumn,
        showRoundOff: base.showRoundOff,
        showPhone: base.showPhone,
        showEmail: base.showEmail,
        showCompanyName: base.showCompanyName,
        showPan: base.showPan,
        showFssai: base.showFssai,
        companyRegistrations: base.companyRegistrations,
        showWebsite: base.showWebsite,
        showAddress: base.showAddress,
        showLogo: base.showLogo,
        thermalCompanyNameSize: _previewedThermalCompanyNameSize,
        showLeadingZeros: base.showLeadingZeros,
        showDescription: base.showDescription,
        descriptionNewLine: base.descriptionNewLine,
        showCustomerBusinessName: base.showCustomerBusinessName,
        showCustomerAddress: base.showCustomerAddress,
        showCustomerPhone: base.showCustomerPhone,
        showCustomerEmail: base.showCustomerEmail,
        showCustomerGstin: base.showCustomerGstin,
        showTimeInPdf: base.showTimeInPdf,
        pdfTimeFormat: base.pdfTimeFormat,
        showSlNo: base.showSlNo,
        landscape: isLandscape,
        watermarkFullPage: base.watermarkFullPage,
        metadataColumns: base.metadataColumns,
        columnLabels: base.columnLabels,
        fontSizeScale: fontSizeScale,
        pageMargins: _previewedPdfMargins,
        companyNameScale: pdfSectionScale(
            _previewedPdfSectionSizes[SettingKey.pdfCompanyNameFontSize],
            fontSizeScale),
        docTitleScale: pdfSectionScale(
            _previewedPdfSectionSizes[SettingKey.pdfDocTitleFontSize],
            fontSizeScale),
        tableHeaderScale: pdfSectionScale(
            _previewedPdfSectionSizes[SettingKey.pdfTableHeaderFontSize],
            fontSizeScale),
        tableItemsScale: pdfSectionScale(
            _previewedPdfSectionSizes[SettingKey.pdfTableItemsFontSize],
            fontSizeScale),
        totalsScale: pdfSectionScale(
            _previewedPdfSectionSizes[SettingKey.pdfTotalsFontSize],
            fontSizeScale),
        customerFields: base.customerFields,
        paymentQrFromImage: base.paymentQrFromImage,
        paymentQrEntries: base.paymentQrEntries,
        attachmentsAsList: _previewedAttachmentLayout == 'list',
        repeatTableHeader: _previewedRepeatTableHeader,
        blockLayout: _previewedPackLayout ?? _previewedBlockLayout,
        overlayText: _previewedPack?.overlayText,
        pdfMonoTheme: (_previewedPackLayout ?? _previewedBlockLayout)?['font'] == 'mono'
            ? await PdfFontService.loadMonoTheme()
            : null,
      );

      final sampleInvoice = _previewSampleInvoice(base);
      final doc = PDFService.generateInvoicePDFWithSettings(
        sampleInvoice,
        previewSettings,
        previousBalanceDue: PdfPreviewSample.previousBalance,
      );
      final bytes = await doc.save();
      if (mounted && request == _previewRequest) {
        setState(() {
          _previewPdfBytes = bytes;
          _previewPaper = doc.document.page(0)!.pageFormat;
          _previewIsLoading = false;
          _previewVersion++;
        });
      }
    } catch (e, st) {
      debugPrint('Error generating PDF preview: $e\n$st');
      if (mounted && request == _previewRequest) {
        setState(() => _previewIsLoading = false);
      }
    }
  }

  Future<_PreviewExtras> _loadPreviewExtras() async {
    final repo = ref.read(settingsRepositoryProvider);
    final results = await Future.wait([
      repo.getSetting(SettingKey.customFieldsEnabled),
      repo.getCustomFieldDefs(),
      repo.getProductColumnsConfig(),
      repo.getCurrency(),
      repo.getDefaultInvoiceTitle(),
      repo.getQuantityLabel(),
      repo.getDefaultTaxMode(),
      repo.getSetting(SettingKey.defaultTaxRate),
      repo.getHideInvoiceNumberByDefault(),
      repo.getSetting(SettingKey.additionalInfo),
    ]);
    // Attachments on: two sample photos, so the grid/list setting shows.
    final photos = <PdfAttachmentImage>[
      if (ref.read(attachmentsEnabledProvider))
        for (final (i, path) in ['assets/images/logo.png', 'assets/images/logo_v.png'].indexed)
          (
            bytes: (await rootBundle.load(path)).buffer.asUint8List(),
            caption: 'Sample photo ${i + 1}',
          ),
    ];
    return (
      invoiceFields: results[0] == 'true'
          ? results[1] as List<CustomFieldDef>
          : const <CustomFieldDef>[],
      extraCharge: (results[2] as ProductColumnsConfig).extraCost,
      currency: results[3] as CurrencyOption,
      title: results[4] as String?,
      quantityLabel: results[5] as String,
      taxMode: results[6] as String,
      taxRate: (double.tryParse(results[7] as String? ?? '') ?? 18.0) / 100.0,
      hideInvoiceNumber: results[8] as bool,
      notes: results[9] as String?,
      photos: photos,
    );
  }

  /// Sample invoice with dummy values for every enabled setting, and the
  /// defaults a new invoice gets from the invoice form.
  Invoice _previewSampleInvoice(PdfGenerationSettings? base) {
    final extras = _previewExtras;
    final invoice = PdfPreviewSample.createSampleInvoice(
      company: base?.company,
      settings: base,
      invoiceFields: extras?.invoiceFields ?? const [],
      extraCharge: extras?.extraCharge ?? false,
    );
    if (extras == null) return invoice;
    final perItem = extras.taxMode == 'perItem';
    return invoice
      ..currencyCode = extras.currency.code
      ..currencySymbol = extras.currency.symbol
      ..invoiceTitle = extras.title
      ..quantityLabel = extras.quantityLabel.trim().isEmpty ? null : extras.quantityLabel.trim()
      ..taxMode = perItem ? TaxMode.perItem : TaxMode.global
      ..taxRate = perItem ? 0.0 : extras.taxRate
      ..hideInvoiceNumber = extras.hideInvoiceNumber
      ..notes = (extras.notes?.trim().isNotEmpty ?? false) ? extras.notes : invoice.notes
      ..pdfAttachments = extras.photos;
  }

  void _setPreviewedThemeColor(String? hexColor) {
    setState(() {
      _previewedThemeColorHex = hexColor;
      _themeColorController.text = hexColor ?? '';
      _themeColorInputValid = true;
    });
    _schedulePdfPreviewUpdate();
  }

  void _setPreviewedTemplate(InvoiceTemplate template) {
    if (!template.supportsPageSize(_previewedPageSize)) return;
    setState(() {
      _previewedTemplate = template;
      // Choosing a built-in template must stop an imported block layout from
      // overriding the preview/rendered output.
      _previewedBlockLayout = null;
    });
    _schedulePdfPreviewUpdate(immediate: true);
  }

  void _setPreviewedPageSize(PageSize pageSize) {
    setState(() {
      _previewedPageSize = pageSize;
      _previewedTemplate = effectiveInvoiceTemplateForPageSize(
        _previewedTemplate,
        pageSize,
      );
    });
    _schedulePdfPreviewUpdate(immediate: true);
  }

  void _handleCustomThemeColor(String value) {
    if (value.trim().isEmpty) {
      setState(() {
        _previewedThemeColorHex = null;
        _themeColorInputValid = true;
      });
      _schedulePdfPreviewUpdate();
      return;
    }
    try {
      final normalized = SettingsService.normalizePdfThemeColor(value);
      setState(() {
        _previewedThemeColorHex = normalized;
        _themeColorInputValid = true;
      });
      _schedulePdfPreviewUpdate();
    } catch (_) {
      setState(() => _themeColorInputValid = false);
    }
  }

  Future<void> _openColorPicker() async {
    Color picked = _activePreviewColor;
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(l10n.pdfSettingsPickThemeColorDialogTitle),
          content: SizedBox(
            width: 300,
            child: ColorPicker(
              color: picked,
              onColorChanged: (c) => setDialogState(() => picked = c),
              pickersEnabled: const {
                ColorPickerType.primary: false,
                ColorPickerType.accent: false,
                ColorPickerType.wheel: true,
              },
              showColorCode: true,
              colorCodeHasColor: true,
              enableShadesSelection: false,
              wheelDiameter: 220,
              wheelWidth: 24,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.actionCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l10n.actionApply),
            ),
          ],
        ),
      ),
    );
    if (confirmed == true && mounted) {
      _setPreviewedThemeColor(_colorToHex(picked));
    }
  }

  Color get _activePreviewColor =>
      _colorFromHex(_previewedThemeColorHex) ??
      _defaultThemeColor(_previewedTemplate);

  @override
  Widget build(BuildContext context) => _buildV2(context);

  // ============================================================
  // V2 — flat / modern layout. Reuses all v1 state, controllers,
  // validation and repository calls untouched (_setPreviewedTemplate,
  // _setPreviewedPageSize, _setPreviewedThemeColor, _saveTemplate,
  // TemplateListTile (shared), _ThemeColorCard, _PreviewPanel are all reused
  // as-is). New pieces: a 3-column layout (templates | settings |
  // preview) instead of 2, a persistent top header with Save/Reset,
  // pill-style page size buttons, and a real preview zoom control.
  //
  // Honest scope note: the mockup's "Display Options" section shows six
  // toggles (logo, address, items header, total-in-words, signature, QR
  // code) that aren't backed by any setting in this codebase — only
  // "Show total quantity row" (and the thermal-only fields) are real.
  // Rather than fabricate the other five, this only shows what's real.
  // The mockup's "Data Example" preview tab also has no equivalent
  // functionality here, so it isn't included either.
  // ============================================================

  bool get _hasUnsavedChangeV2 =>
      _themeColorInputValid &&
      (_previewedTemplate != _savedTemplate ||
          _previewedThemeColorHex != _savedThemeColorHex ||
          _previewedPageSize != _savedPageSize ||
          _previewedPackPageSize != _savedPackPageSize ||
          _previewedLandscape != _savedLandscape ||
          _previewedShowTotalQuantity != _savedShowTotalQuantity ||
          _previewedAttachmentLayout != _savedAttachmentLayout ||
          _previewedRepeatTableHeader != _savedRepeatTableHeader ||
          _previewedThermalWidthMargin != _savedThermalWidthMargin ||
          _previewedThermalItemLayout != _savedThermalItemLayout ||
          _previewedThermalCompanyNameSize != _savedThermalCompanyNameSize ||
          _previewedPdfFontSize != _savedPdfFontSize ||
          _previewedPdfMargins != _savedPdfMargins ||
          _pdfSectionSizeKeys.any((k) =>
              _previewedPdfSectionSizes[k] != _savedPdfSectionSizes[k]) ||
          jsonEncode(_previewedBlockLayout) != jsonEncode(_savedBlockLayout) ||
          _selectedPackId != _savedPackId);

  Future<void> _handlePrintPreview() async {
    final l10n = AppLocalizations.of(context)!;
    if (_previewPdfBytes == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.pdfLayoutPreviewGenerating)),
      );
      return;
    }
    try {
      if (_previewedTemplate == InvoiceTemplate.thermal) {
        final sampleInvoice = _previewSampleInvoice(_basePdfSettings);
        await ThermalPrinterService.printInvoice(context, sampleInvoice);
      } else {
        await Printing.layoutPdf(
          format: _previewPaper,
          name: 'Invoiso_${_previewedTemplate.name}_preview',
          onLayout: (format) async => _previewPdfBytes!,
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(l10n.pdfLayoutPrintError(e.toString())),
            backgroundColor: Colors.red),
      );
    }
  }

  void _applyCustomLayout(CustomInvoiceLayout layout) {
    final effectiveTemplate = layout.effectiveBaseTemplate;
    final effectiveThemeColor = layout.effectiveThemeColorHex;
    setState(() {
      _selectedCustomLayoutId = layout.id;
      _selectedPackId = null;
      _previewedTemplate = effectiveTemplate;
      _previewedPageSize = layout.pageSize;
      _previewedLandscape = layout.landscape;
      _previewedThemeColorHex = effectiveThemeColor;
      _themeColorController.text = effectiveThemeColor ?? '';
      _themeColorInputValid = true;
      _previewedPdfFontSize = pdfFontSizeFromKey(layout.fontSize).key;
      _previewedPdfSectionSizes = {
        for (final entry in layout.sectionSizes.entries)
          if (SettingKey.values.asNameMap().containsKey(entry.key))
            SettingKey.values.asNameMap()[entry.key]!: entry.value,
      };
      _previewedShowTotalQuantity = layout.showTotalQuantity;
      _previewedThermalWidthMargin = layout.thermalWidthMargin;
      _thermalWidthMarginController.text = layout.thermalWidthMargin;
      _previewedThermalItemLayout = layout.thermalItemLayout;
      _previewedThermalCompanyNameSize = layout.thermalCompanyNameSize;
      _previewedBlockLayout = layout.blockLayout;
    });
    _schedulePdfPreviewUpdate(immediate: true);
  }

  /// Snapshot of the current preview state as a reusable layout. This is the
  /// same shape used by the JSON editor and by "Save Current Settings as
  /// Layout", so a JSON generated here can always be applied again.
  CustomInvoiceLayout _layoutFromCurrentSettings({
    String? id,
    required String name,
    required String description,
    DateTime? createdAt,
    Map<String, dynamic>? blockLayout,
  }) {
    return CustomInvoiceLayout(
      id: id ?? 'custom_layout_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      description: description,
      baseTemplate: _previewedTemplate,
      pageSize: _previewedPageSize,
      landscape: _previewedLandscape,
      themeColorHex: _previewedThemeColorHex,
      fontSize: pdfFontSizeFromKey(_previewedPdfFontSize).key,
      sectionSizes: {
        for (final entry in _previewedPdfSectionSizes.entries)
          if (entry.value.isEmpty ||
              PdfFontSize.values.any((size) => size.key == entry.value))
            entry.key.name: entry.value,
      },
      showTotalQuantity: _previewedShowTotalQuantity,
      thermalWidthMargin: (int.tryParse(_previewedThermalWidthMargin) ?? 1)
          .clamp(-10, 10)
          .toString(),
      thermalItemLayout:
          _previewedThermalItemLayout == 'detailed' ? 'detailed' : 'table',
      thermalCompanyNameSize: ThermalCompanyNameSize.values
              .any((size) => size.key == _previewedThermalCompanyNameSize)
          ? _previewedThermalCompanyNameSize
          : 'medium',
      blockLayout: blockLayout,
      createdAt: createdAt ?? DateTime.now(),
    );
  }

  /// Persist an added/edited layout without touching any other saved layout.
  Future<void> _upsertCustomLayout(CustomInvoiceLayout layout) async {
    final next = List<CustomInvoiceLayout>.of(_customLayouts);
    final index = next.indexWhere((l) => l.id == layout.id);
    if (index >= 0) {
      next[index] = layout;
    } else {
      next.add(layout);
    }
    await ref.read(settingsRepositoryProvider).saveCustomInvoiceLayouts(next);
    if (!mounted) return;
    setState(() {
      _customLayouts = next;
      _selectedCustomLayoutId = layout.id;
    });
  }

  Future<void> _removeCustomLayout(CustomInvoiceLayout layout) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.pdfLayoutRemoveTitle),
        content: Text(l10n.pdfLayoutRemoveConfirm(layout.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: Text(l10n.tooltipRemove),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final wasSelected = _selectedCustomLayoutId == layout.id;
    setState(() {
      _customLayouts.removeWhere((l) => l.id == layout.id);
      if (wasSelected) {
        _selectedCustomLayoutId = null;
        _savedBlockLayout = null;
        _previewedBlockLayout = null;
        _previewedTemplate = InvoiceTemplate.classic;
      }
    });
    await ref
        .read(settingsRepositoryProvider)
        .saveCustomInvoiceLayouts(_customLayouts);
    if (wasSelected) {
      await ref
          .read(settingsRepositoryProvider)
          .deleteSetting(SettingKey.activeCustomLayout);
    }
    _schedulePdfPreviewUpdate(immediate: true);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.pdfLayoutRemovedSnackbar(layout.name))),
      );
    }
  }

  Future<void> _showAddLayoutDialog() async {
    final l10n = AppLocalizations.of(context)!;
    final packSelected = _selectedPackId != null;
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.pdfLayoutAddTitle,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.pdfLayoutAddSubtitle,
                style: TextStyle(
                    fontSize: 12.5,
                    color: Theme.of(context).colorScheme.onSurfaceVariant),
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFF3E8FF),
                  child: Icon(Icons.code_rounded, color: Color(0xFF7E22CE)),
                ),
                title: Text(l10n.pdfLayoutCreateEditJsonTitle,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                // Off while an Invoiso Template is selected: the result would
                // look like a copy of it, but never contains its layout (§9.5b).
                subtitle: Text(packSelected
                    ? l10n.pdfPackNoJsonCopy
                    : l10n.pdfLayoutCreateEditJsonSubtitle),
                enabled: !packSelected,
                onTap: () {
                  Navigator.pop(ctx);
                  _showJsonLayoutDialog();
                },
              ),
              const Divider(),
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFE0E7FF),
                  child: Icon(Icons.file_upload_outlined,
                      color: Color(0xFF3730A3)),
                ),
                title: Text(l10n.pdfLayoutImportFileTitle,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text(l10n.pdfLayoutImportFileSubtitle),
                onTap: () {
                  Navigator.pop(ctx);
                  _importCustomLayoutFile();
                },
              ),
              const Divider(),
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFDCFCE7),
                  child: Icon(Icons.bookmark_add_outlined,
                      color: Color(0xFF166534)),
                ),
                title: Text(l10n.pdfLayoutSaveCurrentTitle,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text(packSelected
                    ? l10n.pdfPackNoJsonCopy
                    : l10n.pdfLayoutSaveCurrentSubtitle),
                enabled: !packSelected,
                onTap: () {
                  Navigator.pop(ctx);
                  _saveCurrentAsCustomLayout();
                },
              ),
              const Divider(),
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFFCE7F3),
                  child: Icon(Icons.download_for_offline_outlined,
                      color: Color(0xFF9D174D)),
                ),
                title: Text(l10n.pdfPackInstallTitle,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text(l10n.pdfPackInstallSubtitle),
                onTap: () {
                  Navigator.pop(ctx);
                  _installTemplatePack();
                },
              ),
              const Divider(),
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFFEF3C7),
                  child: Icon(Icons.storefront_outlined,
                      color: Color(0xFF92400E)),
                ),
                title: Text(l10n.pdfLayoutGetMoreTitle,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text(l10n.pdfLayoutGetMoreSubtitle),
                onTap: () {
                  Navigator.pop(ctx);
                  if (widget.onOpenMarketplace != null) return widget.onOpenMarketplace!();
                  showTemplateStoreDialog(context);
                },
              ),
              if (widget.onEnterLicenceKey != null) ...[
                const Divider(),
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFE0F2FE),
                    child: Icon(Icons.key_rounded, color: Color(0xFF075985)),
                  ),
                  title: Text(l10n.pdfLayoutEnterKeyTitle,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(l10n.pdfLayoutEnterKeySubtitle),
                  onTap: () {
                    Navigator.pop(ctx);
                    widget.onEnterLicenceKey!();
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showJsonLayoutDialog({CustomInvoiceLayout? existing}) async {
    final l10n = AppLocalizations.of(context)!;
    final seed = existing ??
        _layoutFromCurrentSettings(
          name: l10n.pdfLayoutDefaultName,
          description: l10n.pdfLayoutDefaultDescription,
          blockLayout: _previewedBlockLayout,
        );
    final controller = TextEditingController(text: seed.toPrettyJson());
    String? error;
    CustomInvoiceLayout? parsed = seed;

    final result = await showDialog<_JsonLayoutResult>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          void parseNow() {
            // Same cap as file import: layouts are stored and re-read per PDF.
            if (controller.text.length > 512 * 1024) {
              setDialogState(() {
                parsed = null;
                error = l10n.pdfLayoutTooLarge;
              });
              return;
            }
            try {
              final layout = CustomInvoiceLayout.fromJson(
                controller.text,
                fallbackId: existing?.id,
                fallbackCreatedAt: existing?.createdAt,
              );
              setDialogState(() {
                parsed = layout;
                error = null;
              });
            } catch (e) {
              setDialogState(() {
                parsed = null;
                error = _friendlyLayoutError(e);
              });
            }
          }

          return AlertDialog(
            title: Text(existing == null
                ? l10n.pdfLayoutCreateFromJsonTitle
                : l10n.pdfLayoutEditJsonTitle),
            content: SizedBox(
              width: 680,
              height: 540,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.pdfLayoutEditJsonHelp,
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(ctx).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: TextField(
                      controller: controller,
                      maxLines: null,
                      expands: true,
                      textAlignVertical: TextAlignVertical.top,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12.5,
                        height: 1.35,
                      ),
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(),
                        contentPadding: const EdgeInsets.all(12),
                        hintText: '{\n  "name": "My Layout",\n  ...\n}',
                      ),
                      onChanged: (_) => parseNow(),
                    ),
                  ),
                  if (error != null) ...[
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: Colors.red.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Text(
                        error!,
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(l10n.actionCancel),
              ),
              OutlinedButton.icon(
                onPressed: parsed == null
                    ? null
                    : () => Navigator.pop(
                          ctx,
                          _JsonLayoutResult(layout: parsed!, save: false),
                        ),
                icon: const Icon(Icons.visibility_outlined, size: 16),
                label: Text(l10n.pdfLayoutPreviewButton),
              ),
              FilledButton.icon(
                onPressed: parsed == null
                    ? null
                    : () => Navigator.pop(
                          ctx,
                          _JsonLayoutResult(layout: parsed!, save: true),
                        ),
                icon: const Icon(Icons.save_rounded, size: 16),
                label: Text(l10n.pdfLayoutSaveApplyButton),
              ),
            ],
          );
        },
      ),
    );
    controller.dispose();
    if (result == null || !mounted) return;

    var layout = result.layout;
    if (existing != null) {
      // Editing keeps the existing identity so it updates in place instead of
      // creating a duplicate layout or overwriting an unrelated one.
      layout = layout.copyWith(
        id: existing.id,
        createdAt: existing.createdAt,
        clearThemeColor: layout.themeColorHex == null,
      );
    }
    _applyCustomLayout(layout);

    if (!result.save) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.pdfLayoutAppliedToPreview)),
      );
      return;
    }

    try {
      await _upsertCustomLayout(layout);
      await _saveTemplate();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.pdfLayoutCouldNotSave(_friendlyLayoutError(e))),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  String _friendlyLayoutError(Object error) {
    if (error is FormatException) {
      return AppLocalizations.of(context)!.pdfLayoutJsonError;
    }
    return error.toString();
  }

  Future<void> _importCustomLayoutFile() async {
    final l10n = AppLocalizations.of(context)!;
    final FilePickerResult? result;
    try {
      // Debug builds: several files at once (template testing).
      result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
        allowMultiple: kDebugMode,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_friendlyLayoutError(e)),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    if (result == null || result.files.isEmpty) return;
    final imported = <String>[];
    for (final picked in result.files) {
      try {
        // Real layouts are a few KB; a huge file would be stored in settings
        // and re-parsed on every PDF, so reject it up front.
        if (picked.size > 512 * 1024) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.pdfLayoutTooLarge),
              backgroundColor: Colors.red,
            ),
          );
          continue;
        }
        // Prefer in-memory bytes (always available on web); fall back to the
        // path for desktop/mobile pickers that only provide a file path.
        String content;
        if (picked.bytes != null) {
          content = utf8.decode(picked.bytes!);
        } else if (picked.path != null) {
          content = await File(picked.path!).readAsString();
        } else {
          throw const FormatException('The selected layout file is empty.');
        }
        final layout = CustomInvoiceLayout.fromJson(content);

        // Apply the imported payload to the live layout state first. The
        // renderer reads the persisted settings (not this screen's fields), so
        // the layout must also be saved as the active settings below; otherwise
        // imported layouts silently fall back to the previously saved/default
        // theme when an invoice is previewed or generated.
        _applyCustomLayout(layout);

        // Validate first, persist second: an invalid file never mutates the
        // in-memory or stored layout list.
        await _upsertCustomLayout(layout);
        await _saveTemplate(showSavedSnackBar: false);
        imported.add(layout.name);
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result.files.length > 1
                ? '${picked.name}: ${_friendlyLayoutError(e)}'
                : _friendlyLayoutError(e)),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
    if (imported.isNotEmpty && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.pdfLayoutImportedSnackbar(imported.join(', '))),
        ),
      );
    }
  }

  Future<void> _saveCurrentAsCustomLayout() async {
    final l10n = AppLocalizations.of(context)!;
    final nameCtrl = TextEditingController(text: l10n.pdfLayoutDefaultName);
    final descCtrl =
        TextEditingController(text: l10n.pdfLayoutDefaultDescription);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.pdfLayoutSaveAsTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: InputDecoration(
                  labelText: l10n.pdfLayoutNameLabel,
                  border: const OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descCtrl,
              decoration: InputDecoration(
                  labelText: l10n.pdfLayoutDescriptionLabel,
                  border: const OutlineInputBorder()),
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.actionCancel)),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l10n.pdfLayoutSaveButton)),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final newLayout = _layoutFromCurrentSettings(
      name:
          nameCtrl.text.trim().isEmpty
              ? l10n.pdfLayoutFallbackName
              : nameCtrl.text.trim(),
      description: descCtrl.text.trim(),
      blockLayout: _previewedBlockLayout,
    );

    await _upsertCustomLayout(newLayout);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.pdfLayoutSavedSnackbar(newLayout.name))),
      );
    }
  }

  void _resetToDefaultV2() {
    setState(() {
      _selectedCustomLayoutId = null;
      _selectedPackId = null;
      _previewedBlockLayout = null;
      _previewedTemplate = InvoiceTemplate.classic;
      _previewedPageSize = PageSize.a4;
      _previewedPackPageSize = PageSize.a4;
      _previewedLandscape = false;
      _previewedThemeColorHex = null;
      _themeColorController.clear();
      _themeColorInputValid = true;
      _previewedShowTotalQuantity = false;
      _previewedAttachmentLayout = 'grid';
      _previewedRepeatTableHeader = false;
      _previewedThermalWidthMargin = '1';
      _thermalWidthMarginController.text = '1';
      _previewedThermalItemLayout = 'table';
      _previewedThermalCompanyNameSize = 'medium';
      _previewedPdfFontSize = 'medium';
      _previewedPdfSectionSizes = {for (final k in _pdfSectionSizeKeys) k: ''};
      _previewedPdfMargins = const PdfPageMargins();
      _letterheadTopController.text = '0';

    });
    _schedulePdfPreviewUpdate(immediate: true);
  }

  BoxDecoration _flatCardDecorationV2(BuildContext context) => BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      );

  Widget _headerBarV2() {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          bottom:
              BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.pdfSettingsTitle,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Theme.of(context).colorScheme.onSurface)),
                const SizedBox(height: 2),
                Text(l10n.pdfSettingsSubtitle,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: 12.5,
                        color: Theme.of(context).colorScheme.onSurfaceVariant)),
              ],
            ),
          ),
          Flexible(
            child: Wrap(
              alignment: WrapAlignment.end,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton(
                  onPressed: _isSaving ? null : _resetToDefaultV2,
                  child: Text(l10n.pdfSettingsResetToDefaultButton),
                ),
                FilledButton.icon(
                  onPressed: (_hasUnsavedChangeV2 && !_isSaving)
                      ? _saveTemplate
                      : null,
                  icon: _isSaving
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Colors.white))
                      : const Icon(Icons.save_rounded, size: 16),
                  label: Text(_isSaving
                      ? l10n.createInvoiceSavingEllipsisLabel
                      : l10n.pdfSettingsSaveSettingsButton),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(AppBorderRadius.xsmall)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _templatesColumnV2() {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      width: 260,
      padding: const EdgeInsets.all(12),
      decoration: _flatCardDecorationV2(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionLabel(l10n.onboardingPageSizeLabel),
          const SizedBox(height: 8),
          _pageSizeDropdownV2(),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
          _sectionLabel(l10n.pdfSettingsTemplatesLabel),
              TextButton.icon(
                onPressed: _showAddLayoutDialog,
                icon: const Icon(Icons.add_rounded, size: 15),
                label: Text(l10n.pdfLayoutAddButton,
                    style: const TextStyle(
                        fontSize: 11.5, fontWeight: FontWeight.w600)),
                style: TextButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  visualDensity: VisualDensity.compact,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Expanded(
            child: Builder(builder: (context) {
              // Only templates that actually support the selected page
              // size are shown — nothing greyed-out to browse past.
              final visibleTemplates = templateCatalog
                  .where((e) => (e["template"] as InvoiceTemplate)
                      .supportsPageSize(_previewedPageSize))
                  .toList();
              final matchingCustomLayouts = _customLayouts
                  .where((l) => l.pageSize == _previewedPageSize)
                  .toList();

              if (visibleTemplates.isEmpty &&
                  matchingCustomLayouts.isEmpty &&
                  _packs.isEmpty) {
                return Center(
                  child: Text(
                      l10n.pdfSettingsNoTemplatesForPageSizeMessage(
                          pageSizeLabel(context, _previewedPageSize)),
                      style: TextStyle(
                          fontSize: 12.5,
                          color:
                              Theme.of(context).colorScheme.onSurfaceVariant)),
                );
              }
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Installed Invoiso Templates: every paper size (each
                    // prints on its own); no Edit JSON / copy / export.
                    if (_packs.isNotEmpty) ...[
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Text(
                          l10n.storeTitle.toUpperCase(),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                      ),
                      for (final pack in _packs)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: _packTile(pack, l10n),
                        ),
                      if (matchingCustomLayouts.isEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          l10n.pdfLayoutDefaultSection,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 6),
                      ],
                    ],
                    if (matchingCustomLayouts.isNotEmpty) ...[
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Text(
                          l10n.pdfLayoutInsertedSection,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                      ),
                      for (final customLayout in matchingCustomLayouts)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: TemplateListTile(
                            template: customLayout.baseTemplate,
                            name: _withVersion(customLayout.name,
                                customLayout.blockLayout?['version']),
                            description: customLayout.description,
                            themeColor: customLayout.effectiveThemeColorHex !=
                                    null
                                ? (_colorFromHex(
                                        customLayout.effectiveThemeColorHex!) ??
                                    _activePreviewColor)
                                : _activePreviewColor,
                            isPreviewed:
                                _selectedCustomLayoutId == customLayout.id,
                            isSaved: false,
                            isDefault: false,
                            isInserted: true,
                            blockLayout: customLayout.blockLayout,
                            thermalDetailedTemplate:
                                customLayout.thermalItemLayout != "table",
                            onTap: () => _applyCustomLayout(customLayout),
                            onEdit: () =>
                                _showJsonLayoutDialog(existing: customLayout),
                            onDelete: () => _removeCustomLayout(customLayout),
                          ),
                        ),
                      const SizedBox(height: 6),
                      Text(
                        l10n.pdfLayoutDefaultSection,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 6),
                    ],
                    for (final entry in visibleTemplates)
                      Builder(builder: (context) {
                    final template = entry["template"] as InvoiceTemplate;
                    final name = templateName(context, template);
                        final description =
                            templateDescription(context, template);
                    return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                      child: TemplateListTile(
                          template: template,
                          name: name,
                          description: description,
                          themeColor: _activePreviewColor,
                            isPreviewed: _selectedCustomLayoutId == null &&
                                _selectedPackId == null &&
                                _previewedTemplate == template,
                          isSaved: _savedTemplate == template,
                          thermalDetailedTemplate:
                              _previewedThermalItemLayout != "table",
                          isDefault: template == InvoiceTemplate.classic,
                            isInserted: false,
                            onDelete: null,
                            onTap: () {
                              setState(() {
                                _selectedCustomLayoutId = null;
                                _selectedPackId = null;
                              });
                              _setPreviewedTemplate(template);
                            },
                          isDisabled: false,
                            disabledLabel: null,
                          ),
                    );
                      }),
                  ],
                ),
              );
            }),
          ),
          const SizedBox(height: 10),
          _getMoreTemplatesCard(l10n),
        ],
      ),
    );
  }

  Widget _packTile(InstalledPack pack, AppLocalizations l10n) {
    final info = _packInfo[pack.templateId];
    final standing = _packViews[pack.templateId];
    final locked = !pack.free && (standing?.view.locked ?? true);
    final (String label, Color color) = locked
        ? switch (standing?.view) {
            TemplateLicenceView.trialNeedsCheck => (l10n.licencesStatusTrialNeedsCheck, Colors.orange),
            TemplateLicenceView.trialEnded => (l10n.pdfPackStatusTrialEnded, Colors.red),
            _ => (l10n.pdfPackStatusNeedsLicence, Colors.red),
          }
        : info == null
            ? (l10n.pdfPackStatusUnavailable, Colors.red) // file can't be opened
            : pack.free
                ? (l10n.pdfPackStatusFree, Colors.green)
                : switch (standing!.view) {
                    TemplateLicenceView.trial => (
                        l10n.pdfPackStatusTrialUntil(standing.until == null
                            ? '—'
                            : DateFormat.MMMd(Localizations.localeOf(context).toString())
                                .format(standing.until!.toLocal())),
                        Colors.blue),
                    TemplateLicenceView.verificationPending => (l10n.pdfPackStatusPending, Colors.orange),
                    _ => (l10n.pdfPackStatusLicensed, Colors.green),
                  };
    return TemplateListTile(
      template: InvoiceTemplate.classic,
      name: _withVersion(pack.name, pack.version),
      // "A4, A5 · …": the page sizes it can print on.
      description: [
        if (info != null) info.pageSizes.map((s) => s.key.toUpperCase()).join(', '),
        _packDescription(pack, l10n),
      ].join(' · '),
      themeColor: _activePreviewColor,
      isPreviewed: _selectedPackId == pack.templateId,
      isSaved: false,
      isDefault: false,
      isInserted: true,
      insertedLabel: l10n.storeTitle,
      statusLabel: label,
      statusColor: color,
      deleteTooltip: l10n.pdfPackRemoveTooltip,
      // Thumbnail shows the look only (fine per §9.5b); layout stays in memory.
      blockLayout: info?.layout,
      thermalDetailedTemplate: false,
      isDisabled: locked || info == null,
      onTap: () => _applyPack(pack),
      onDelete: () => _removePack(pack),
    );
  }

  Future<void> _installTemplatePack() async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    PackInstallResult result;
    try {
      final picked = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['invoiso'],
        withData: true,
      );
      if (picked == null || picked.files.isEmpty) return;
      final file = picked.files.single;
      final bytes = file.bytes ??
          (file.path != null ? await File(file.path!).readAsBytes() : null);
      if (bytes == null) return;
      result = await _packStore.install(bytes);
    } catch (_) {
      result = const PackInstallResult(PackInstallStatus.notGenuine);
    }
    if (!mounted) return;
    final name = result.manifest?.name ?? '';
    final message = switch (result.status) {
      PackInstallStatus.installed => null,
      PackInstallStatus.updated => l10n.pdfPackUpdated(name, result.manifest!.version),
      PackInstallStatus.alreadyInstalled => l10n.pdfPackAlreadyInstalled(name),
      PackInstallStatus.olderThanInstalled => l10n.pdfPackOlderThanInstalled(name),
      PackInstallStatus.notSupported => l10n.pdfPackNotSupported,
      PackInstallStatus.notGenuine => l10n.pdfPackNotGenuine,
      PackInstallStatus.needsAppUpdate => l10n.pdfPackNeedsAppUpdate,
      PackInstallStatus.licenceNeededForUpdate => l10n.pdfPackLicenceNeeded(name),
    };
    if (result.status == PackInstallStatus.installed ||
        result.status == PackInstallStatus.updated) {
      await _loadPacks();
      if (!mounted) return;
    }
    if (message != null) {
      messenger.showSnackBar(SnackBar(content: Text(message)));
      if (result.status == PackInstallStatus.updated &&
          _selectedPackId == result.manifest!.templateId) {
        _schedulePdfPreviewUpdate(immediate: true);
      }
      return;
    }
    final use = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.pdfPackInstalledTitle),
        content: Text(l10n.pdfPackUseNow(name)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.pdfPackLaterButton)),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l10n.pdfPackUseButton)),
        ],
      ),
    );
    if (use == true && mounted) {
      final pack = _packs
          .where((p) => p.templateId == result.manifest!.templateId)
          .firstOrNull;
      if (pack != null) _applyPack(pack);
    }
  }

  Future<void> _removePack(InstalledPack pack) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.pdfPackRemoveTooltip),
        content: Text(l10n.pdfPackRemoveConfirm(pack.name)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.actionCancel)),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l10n.actionDelete)),
        ],
      ),
    );
    if (ok != true) return;
    await _packStore.remove(pack.templateId);
    if (_savedPackId == pack.templateId) {
      await ref
          .read(settingsRepositoryProvider)
          .deleteSetting(SettingKey.activeTemplatePack);
      _savedPackId = null;
    }
    if (_selectedPackId == pack.templateId) {
      setState(() => _selectedPackId = null);
      _schedulePdfPreviewUpdate(immediate: true);
    }
    await _loadPacks();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.pdfPackRemoved(pack.name))));
    }
  }

  Widget _pageSizeDropdownV2() {
    // A custom template prints on its own paper size, so the setting is
    // locked while one is selected. An installed template offers its own sizes.
    final sizes = _previewedPack?.pageSizes ?? PageSize.values;
    final locked = _previewedBlockLayout != null ||
        (_selectedPackId != null && (_previewedPack == null || sizes.length == 1));
    return DropdownButtonFormField<PageSize>(
      value: _previewedPack != null ? _packPageSize : _previewedPageSize,
      isExpanded: true,
      decoration: InputDecoration(
        isDense: true,
        helperText: locked
            ? AppLocalizations.of(context)!.pdfLayoutPaperSizeLocked
            : null,
        helperMaxLines: 2,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.xsmall),
          borderSide:
              BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.xsmall),
          borderSide:
              BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
        ),
      ),
      items: sizes
          .map((s) => DropdownMenuItem<PageSize>(
              value: s, child: Text(pageSizeLabel(context, s))))
          .toList(),
      onChanged: locked
          ? null
          : (val) {
              if (val == null) return;
              if (_previewedPack == null) return _setPreviewedPageSize(val);
              setState(() => _previewedPackPageSize = val);
              _schedulePdfPreviewUpdate(immediate: true);
            },
    );
  }

  Widget _settingsColumnV2() {
    final l10n = AppLocalizations.of(context)!;
    final name = _previewedName(context);
    final description = _previewedDescription(context);
    final isActive = _previewedIsSaved;

    return Container(
      width: 320,
      padding: const EdgeInsets.all(16),
      decoration: _flatCardDecorationV2(context),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(name,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                ),
                if (isActive)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color:
                          Theme.of(context).primaryColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check_circle_rounded,
                            color: Theme.of(context).primaryColor, size: 13),
                        const SizedBox(width: 4),
                        Text(l10n.commonActiveLabel,
                            style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: Theme.of(context).primaryColor)),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(description,
                style: TextStyle(
                    fontSize: 12.5,
                    color: Theme.of(context).colorScheme.onSurfaceVariant)),
            // Bordered store templates: signature cell can't follow the
            // Signature Position setting (SignaturePositionPlan.md).
            if ((_previewedPack?.layout ?? _previewedBlockLayout)?['fixedSignature'] == true) ...[
              const SizedBox(height: 6),
              Text(l10n.pdfFixedSignatureNote,
                  style: TextStyle(
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                      color: Theme.of(context).colorScheme.onSurfaceVariant)),
            ],
            const SizedBox(height: 18),
            _sectionLabel(l10n.pdfSettingsDisplayOptionsLabel),
            const SizedBox(height: 8),
            if (_previewedTemplate == InvoiceTemplate.compact ||
                _previewedTemplate == InvoiceTemplate.gridClassic ||
                _previewedTemplate == InvoiceTemplate.thermal)
              _buildTotalQuantityToggle(),
            if (_orientationAvailable) ...[
              const SizedBox(height: 8),
              _buildOrientationField(),
            ],
            if (_previewedTemplate == InvoiceTemplate.thermal) ...[
              const SizedBox(height: 8),
              _buildThermalItemLayoutField(),
              const SizedBox(height: 8),
              _buildThermalCompanyNameSizeField(),
            ] else ...[
              if (_previewedTemplate == InvoiceTemplate.compact ||
                  _previewedTemplate == InvoiceTemplate.gridClassic)
                const SizedBox(height: 8),
              _buildPdfFontSizeField(),
              const SizedBox(height: 8),
              _buildPdfMarginsField(),
              if (ref.watch(attachmentsEnabledProvider)) ...[
                const SizedBox(height: 8),
                _buildAttachmentLayoutField(),
              ],
              // Custom templates only for now (built-in tables can't repeat
              // their header yet).
              if (_previewedBlockLayout != null) ...[
                const SizedBox(height: 8),
                _buildRepeatTableHeaderToggle(),
              ],
            ],
            const SizedBox(height: 18),
            _sectionLabel(l10n.pdfSettingsThemeColorLabel),
            const SizedBox(height: 8),
            _ThemeColorCard(
              controller: _themeColorController,
              presetColors: _presetThemeColors,
              selectedHex: _previewedThemeColorHex,
              isValid: _themeColorInputValid,
              onPresetSelected: (color) =>
                  _setPreviewedThemeColor(_colorToHex(color)),
              onCustomChanged: _handleCustomThemeColor,
              onUseTemplateDefault: () => _setPreviewedThemeColor(null),
              onPickColor: _openColorPicker,
            ),
            const SizedBox(height: 12),
            _buildCustomTemplatePromo(),
          ],
        ),
      ),
    );
  }

  Widget _previewColumnV2() {
    final l10n = AppLocalizations.of(context)!;
    final previewPanel = _PreviewPanel(
      previewedTemplate: _previewedTemplate,
      savedTemplate: _savedTemplate,
      customLayout: _activeCustomLayout,
      name: _previewedName(context),
      description: _previewedDescription(context),
      isSaved: _previewedIsSaved,
      sketchLayout: _previewedPack?.layout,
      themeColor: _activePreviewColor,
      thermalDetailedTemplate: _previewedThermalItemLayout != "table",
      landscape: _previewedLandscape,
      pdfBytes: _previewPdfBytes,
      isLoading: _previewIsLoading,
      useLivePdf: _useLivePdfPreview,
      onToggleLivePdf: () =>
          setState(() => _useLivePdfPreview = !_useLivePdfPreview),
      previewVersion: _previewVersion,
      onPrint: _handlePrintPreview,
    );

    return Container(
      decoration: _flatCardDecorationV2(context),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                    color: Theme.of(context).colorScheme.outlineVariant),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.visibility_outlined,
                    size: 16,
                    color: Theme.of(context).colorScheme.onSurfaceVariant),
                const SizedBox(width: 6),
                Text(l10n.createInvoicePreviewLabel,
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.onSurface)),
              ],
            ),
          ),
          Expanded(child: previewPanel),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              border: Border(
                top: BorderSide(
                    color: Theme.of(context).colorScheme.outlineVariant),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline,
                    size: 14,
                    color: Theme.of(context).colorScheme.onSurfaceVariant),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(l10n.pdfSettingsPreviewDisclaimer,
                      style: TextStyle(
                          fontSize: 12,
                          color:
                              Theme.of(context).colorScheme.onSurfaceVariant)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildV2(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _headerBarV2(),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isNarrow = constraints.maxWidth < 900;
                  if (isNarrow) {
                    // Below the 3-column breakpoint, stack templates+settings
                    // above the preview and let the whole thing scroll,
                    // rather than force three squeezed columns.
                    return SingleChildScrollView(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          SizedBox(height: 400, child: _templatesColumnV2()),
                          const SizedBox(height: 12),
                          SizedBox(height: 520, child: _settingsColumnV2()),
                          const SizedBox(height: 12),
                          SizedBox(height: 520, child: _previewColumnV2()),
                        ],
                      ),
                    );
                  }
                  return Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _templatesColumnV2(),
                        const SizedBox(width: 12),
                        _settingsColumnV2(),
                        const SizedBox(width: 12),
                        Expanded(child: _previewColumnV2()),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontSize: AppFontSize.xsmall,
        fontWeight: FontWeight.w700,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
        letterSpacing: 0.9,
      ),
    );
  }

  Widget _buildOrientationField() {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppBorderRadius.small),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.pdfSettingsOrientationLabel,
            style: TextStyle(
              fontSize: AppFontSize.small,
              fontWeight: FontWeight.w500,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          SegmentedButton<bool>(
            segments: [
              ButtonSegment<bool>(
                  value: false,
                  label: Text(l10n.pdfSettingsOrientationPortrait)),
              ButtonSegment<bool>(
                  value: true,
                  label: Text(l10n.pdfSettingsOrientationLandscape)),
            ],
            selected: {_previewedLandscape},
            onSelectionChanged: (s) {
              setState(() => _previewedLandscape = s.first);
              _schedulePdfPreviewUpdate(immediate: true);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTotalQuantityToggle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppBorderRadius.small),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            AppLocalizations.of(context)!.pdfSettingsShowTotalQtyRowLabel,
            style: TextStyle(
              fontSize: AppFontSize.small,
              fontWeight: FontWeight.w500,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          Switch(
            value: _previewedShowTotalQuantity,
            onChanged: (v) {
              setState(() => _previewedShowTotalQuantity = v);
              _schedulePdfPreviewUpdate();
            },
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ],
      ),
    );
  }

  Widget _buildRepeatTableHeaderToggle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppBorderRadius.small),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              AppLocalizations.of(context)!.pdfSettingsRepeatTableHeaderLabel,
              style: TextStyle(
                fontSize: AppFontSize.small,
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
          Switch(
            value: _previewedRepeatTableHeader,
            onChanged: (v) {
              setState(() => _previewedRepeatTableHeader = v);
              _schedulePdfPreviewUpdate();
            },
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ],
      ),
    );
  }

  // Customer photos on the PDF's Attachments page(s). Not for thermal.
  Widget _buildAttachmentLayoutField() {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppBorderRadius.small),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.pdfSettingsAttachmentLayoutLabel,
            style: TextStyle(
              fontSize: AppFontSize.small,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          SegmentedButton<String>(
            segments: [
              ButtonSegment(
                value: 'grid',
                label: Text(l10n.pdfSettingsAttachmentLayoutGrid),
                icon: const Icon(Icons.grid_view_outlined, size: 16),
              ),
              ButtonSegment(
                value: 'list',
                label: Text(l10n.pdfSettingsAttachmentLayoutList),
                icon: const Icon(Icons.view_list_outlined, size: 16),
              ),
            ],
            selected: {_previewedAttachmentLayout},
            onSelectionChanged: (selection) {
              setState(() => _previewedAttachmentLayout = selection.first);
              _schedulePdfPreviewUpdate(immediate: true);
            },
          ),
          const SizedBox(height: 4),
          Text(
            l10n.pdfSettingsAttachmentLayoutHelpText,
            style: TextStyle(
                fontSize: 11,
                color: Theme.of(context).colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }

  Widget _buildThermalItemLayoutField() {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppBorderRadius.small),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.pdfSettingsItemLayoutLabel,
            style: TextStyle(
              fontSize: AppFontSize.small,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          SegmentedButton<String>(
            segments: [
              ButtonSegment(
                value: 'table',
                label: Text(l10n.pdfSettingsItemLayoutTableLabel),
                icon: const Icon(Icons.table_rows_outlined, size: 16),
              ),
              ButtonSegment(
                value: 'detailed',
                label: Text(l10n.pdfSettingsItemLayoutDetailedLabel),
                icon: const Icon(Icons.view_agenda_outlined, size: 16),
              ),
            ],
            selected: {_previewedThermalItemLayout},
            onSelectionChanged: (selection) {
              setState(() => _previewedThermalItemLayout = selection.first);
              _schedulePdfPreviewUpdate();
            },
          ),
          const SizedBox(height: 4),
          Text(
            l10n.pdfSettingsItemLayoutHelpText,
            style: TextStyle(
                fontSize: 11,
                color: Theme.of(context).colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }

  Widget _buildThermalCompanyNameSizeField() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppBorderRadius.small),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.pdfSettingsCompanyNameSizeLabel,
            style: TextStyle(
              fontSize: AppFontSize.small,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: _previewedThermalCompanyNameSize,
            isExpanded: true,
            decoration: InputDecoration(
              isDense: true,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppBorderRadius.xsmall),
              ),
            ),
            items: [
              for (final size in ThermalCompanyNameSize.values)
                DropdownMenuItem(
                    value: size.key,
                    child: Text(thermalCompanyNameSizeLabel(context, size))),
            ],
            onChanged: (value) {
              setState(() => _previewedThermalCompanyNameSize = value!);
              _schedulePdfPreviewUpdate();
            },
          ),
        ],
      ),
    );
  }

  /// Page margins: preset for all sides (or each template's own) + extra
  /// space at the top for pre-printed letterhead paper. Not for thermal.
  Widget _buildPdfMarginsField() {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final dense = InputDecoration(
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppBorderRadius.xsmall)),
    );
    final labels = {
      'template': l10n.pdfMarginTemplate,
      'narrow': l10n.pdfMarginNarrow,
      'normal': l10n.pdfMarginNormal,
      'wide': l10n.pdfMarginWide,
    };
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppBorderRadius.small),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.pdfMarginLabel,
              style: TextStyle(fontSize: AppFontSize.small, fontWeight: FontWeight.w600, color: scheme.onSurface)),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: _previewedPdfMargins.preset,
            isExpanded: true,
            decoration: dense,
            items: [
              for (final p in PdfPageMargins.presets)
                DropdownMenuItem(value: p, child: Text(labels[p]!)),
            ],
            onChanged: (value) {
              setState(() => _previewedPdfMargins = PdfPageMargins(
                  preset: value!, letterheadTopMm: _previewedPdfMargins.letterheadTopMm));
              _schedulePdfPreviewUpdate();
            },
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _letterheadTopController,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(2)],
            decoration: dense.copyWith(
              labelText: l10n.pdfLetterheadTopLabel,
              helperText: l10n.pdfLetterheadTopHelp(PdfPageMargins.maxLetterheadTopMm),
              helperMaxLines: 3,
              suffixText: 'mm',
            ),
            onChanged: (value) {
              final mm = (int.tryParse(value) ?? 0).clamp(0, PdfPageMargins.maxLetterheadTopMm);
              setState(() => _previewedPdfMargins =
                  PdfPageMargins(preset: _previewedPdfMargins.preset, letterheadTopMm: mm));
              _schedulePdfPreviewUpdate();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPdfFontSizeField() {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppBorderRadius.small),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.pdfSettingsFontSizeLabel,
            style: TextStyle(
              fontSize: AppFontSize.small,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: _previewedPdfFontSize,
                  isExpanded: true,
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(AppBorderRadius.xsmall),
                    ),
                  ),
                  items: [
                    for (final size in PdfFontSize.values)
                      DropdownMenuItem(
                          value: size.key,
                          child: Text(pdfFontSizeLabel(context, size))),
                  ],
                  onChanged: (value) {
                    setState(() => _previewedPdfFontSize = value!);
                    _schedulePdfPreviewUpdate();
                  },
                ),
              ),
              // Back to the default sizes (overall + sections) without
              // resetting the other options.
              if (_previewedPdfFontSize != PdfFontSize.medium.key ||
                  _previewedPdfSectionSizes.values
                      .any((v) => v.isNotEmpty)) ...[
                const SizedBox(width: 8),
                TextButton(
                  onPressed: () {
                    setState(() {
                    _previewedPdfFontSize = PdfFontSize.medium.key;
                    _previewedPdfSectionSizes = {
                      for (final k in _pdfSectionSizeKeys) k: ''
                    };
                    });
                    _schedulePdfPreviewUpdate();
                  },
                  child: Text(l10n.actionReset),
                ),
              ],
            ],
          ),
          const SizedBox(height: 4),
          InkWell(
            onTap: () =>
                setState(() => _showPdfSectionSizes = !_showPdfSectionSizes),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  Icon(
                      _showPdfSectionSizes
                          ? Icons.expand_more
                          : Icons.chevron_right,
                      size: 18,
                      color: Theme.of(context).colorScheme.onSurfaceVariant),
                  const SizedBox(width: 4),
                  Text(
                    l10n.pdfSettingsSectionSizesLabel,
                    style: TextStyle(
                      fontSize: AppFontSize.small,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_showPdfSectionSizes)
            for (final key in _pdfSectionSizeKeys) ...[
              const SizedBox(height: 8),
              _buildPdfSectionSizeRow(key),
            ],
        ],
      ),
    );
  }

  Widget _buildPdfSectionSizeRow(SettingKey key) {
    final l10n = AppLocalizations.of(context)!;
    final label = switch (key) {
      SettingKey.pdfCompanyNameFontSize => l10n.pdfSettingsCompanyNameSizeLabel,
      SettingKey.pdfDocTitleFontSize => l10n.pdfSettingsDocTitleSizeLabel,
      SettingKey.pdfTableHeaderFontSize => l10n.pdfSettingsTableHeaderSizeLabel,
      SettingKey.pdfTableItemsFontSize => l10n.pdfSettingsTableItemsSizeLabel,
      _ => l10n.pdfSettingsTotalsSizeLabel,
    };
    return Row(
      children: [
        Expanded(
          child: Text(label,
              style: TextStyle(
                  fontSize: AppFontSize.small,
                  color: Theme.of(context).colorScheme.onSurface)),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: DropdownButtonFormField<String>(
            value: _previewedPdfSectionSizes[key] ?? '',
            isExpanded: true,
            decoration: InputDecoration(
              isDense: true,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppBorderRadius.xsmall),
              ),
            ),
            items: [
              DropdownMenuItem(
                  value: '', child: Text(l10n.pdfFontSizeSameAsOverallLabel)),
              for (final size in PdfFontSize.values)
                DropdownMenuItem(
                    value: size.key,
                    child: Text(pdfFontSizeLabel(context, size))),
            ],
            onChanged: (value) {
              setState(() => _previewedPdfSectionSizes[key] = value!);
              _schedulePdfPreviewUpdate();
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCustomTemplatePromo() {
    final primaryColor = Theme.of(context).primaryColor;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: primaryColor.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(AppBorderRadius.small),
        border: Border.all(color: primaryColor.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.auto_fix_high_rounded, size: 14, color: primaryColor),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  l10n.pdfSettingsCustomTemplatePromoTitle,
                  style: TextStyle(
                    fontSize: AppFontSize.small,
                    fontWeight: FontWeight.w600,
                    color: primaryColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            l10n.pdfSettingsCustomTemplatePromoBody,
            style: TextStyle(
              fontSize: AppFontSize.xsmall,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _showAddLayoutDialog,
                  icon: const Icon(Icons.bookmark_add_outlined, size: 14),
                  label: Text(
                    l10n.pdfLayoutInsertButton,
                    style: const TextStyle(
                      fontSize: AppFontSize.xsmall,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: primaryColor,
                    side:
                        BorderSide(color: primaryColor.withValues(alpha: 0.5)),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(AppBorderRadius.small),
                    ),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
            child: OutlinedButton.icon(
              onPressed: widget.onNavigateToCustomization,
              icon: const Icon(Icons.arrow_forward_rounded, size: 14),
              label: Text(
                l10n.pdfSettingsCustomizationOptionsButton,
                style: const TextStyle(
                  fontSize: AppFontSize.xsmall,
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: primaryColor,
                    side:
                        BorderSide(color: primaryColor.withValues(alpha: 0.5)),
                padding: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(AppBorderRadius.small),
                ),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),
          ),
        ],
      ),
        ],
      ),
    );
  }
}

String _colorToHex(Color color) {
  final rgb = color.toARGB32() & 0xFFFFFF;
  return '#${rgb.toRadixString(16).padLeft(6, '0').toUpperCase()}';
}

Color? _colorFromHex(String? hexColor) {
  if (hexColor == null || hexColor.trim().isEmpty) return null;
  try {
    final normalized = SettingsService.normalizePdfThemeColor(hexColor);
    return Color(int.parse('FF${normalized.substring(1)}', radix: 16));
  } catch (_) {
    return null;
  }
}

Color _defaultThemeColor(InvoiceTemplate template) {
  return switch (template) {
    InvoiceTemplate.classic => const Color(0xFF1A237E),
    InvoiceTemplate.modern => const Color(0xFF1E88E5),
    InvoiceTemplate.minimal => const Color(0xFF616161),
    InvoiceTemplate.executive => const Color(0xFF37474F),
    InvoiceTemplate.compact => const Color(0xFF000000),
    InvoiceTemplate.thermal => const Color(0xFF000000),
    InvoiceTemplate.gridClassic => const Color(0xFF000000),
  };
}

// ── Right preview panel ──────────────────────────────────────────────────────

class _PreviewPanel extends StatelessWidget {
  final InvoiceTemplate previewedTemplate;
  final InvoiceTemplate savedTemplate;
  final CustomInvoiceLayout? customLayout;

  /// Shown in the header; null = from [customLayout] / the built-in template.
  final String? name;
  final String? description;
  final bool? isSaved;

  /// Installed template's layout for the sketch (memory only).
  final Map<String, dynamic>? sketchLayout;
  final Color themeColor;
  final bool thermalDetailedTemplate;
  final bool landscape;
  final Uint8List? pdfBytes;
  final bool isLoading;
  final bool useLivePdf;
  final VoidCallback onToggleLivePdf;
  final int previewVersion;
  final VoidCallback? onPrint;

  const _PreviewPanel({
    required this.previewedTemplate,
      required this.savedTemplate,
    this.customLayout,
    this.name,
    this.description,
    this.isSaved,
    this.sketchLayout,
      required this.themeColor,
      required this.thermalDetailedTemplate,
    this.landscape = false,
    this.pdfBytes,
    this.isLoading = false,
    this.useLivePdf = true,
    required this.onToggleLivePdf,
    this.previewVersion = 0,
    this.onPrint,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final name = this.name ??
        customLayout?.name ??
        templateName(context, previewedTemplate);
    final description = this.description ??
        customLayout?.description ??
        templateDescription(context, previewedTemplate);
    final isSaved = this.isSaved ?? savedTemplate == previewedTemplate;
    final sketch = sketchLayout ?? customLayout?.blockLayout;
    final hasBlockLayout = sketch?['layout'] is List;

    return Column(
      children: [
        // Header strip
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          color: Theme.of(context).colorScheme.surfaceContainer,
          child: LayoutBuilder(
            builder: (context, headerConstraints) {
              final isNarrow = headerConstraints.maxWidth < 420;
              final infoBlock = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                          fontSize: AppFontSize.medium,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                      if (isSaved)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Theme.of(context)
                                .primaryColor
                                .withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.check_circle_rounded,
                                  color: Theme.of(context).primaryColor,
                                  size: 12),
                              const SizedBox(width: 3),
                              Text(
                                l10n.commonActiveLabel,
                                style: TextStyle(
                                  color: Theme.of(context).primaryColor,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 10.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 2),
                    Text(
                      description,
                      style: TextStyle(
                      fontSize: 11.5,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    ),
                  ],
              );

              final actionButtons = Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (pdfBytes != null && onPrint != null) ...[
                    FilledButton.tonalIcon(
                      onPressed: onPrint,
                      icon: const Icon(Icons.print_outlined, size: 15),
                      label: Text(l10n.actionPrint,
                          style: const TextStyle(
                              fontSize: 11.5, fontWeight: FontWeight.w600)),
                      style: FilledButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                ),
              ),
                    const SizedBox(width: 6),
                  ],
                  SegmentedButton<bool>(
                    segments: [
                      ButtonSegment(
                        value: true,
                        icon: const Icon(Icons.picture_as_pdf_outlined, size: 13),
                        label: Text(l10n.pdfLayoutPreviewModePdf,
                            style: const TextStyle(fontSize: 11)),
                    ),
                      ButtonSegment(
                        value: false,
                        icon: const Icon(Icons.brush_outlined, size: 13),
                        label: Text(l10n.pdfLayoutPreviewModeMock,
                            style: const TextStyle(fontSize: 11)),
                      ),
                    ],
                    selected: {useLivePdf},
                    onSelectionChanged: (_) => onToggleLivePdf(),
                    style: const ButtonStyle(
                      visualDensity: VisualDensity.compact,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
            ],
              );

              if (isNarrow) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    infoBlock,
                    const SizedBox(height: 8),
                    actionButtons,
                  ],
                );
              }

              return Row(
                children: [
                  Expanded(child: infoBlock),
                  const SizedBox(width: 8),
                  actionButtons,
                ],
              );
            },
          ),
        ),
        Divider(height: 1, color: Theme.of(context).colorScheme.outlineVariant),
        // Preview content
        Expanded(
          child: useLivePdf
              ? Stack(
                  children: [
                    if (pdfBytes != null)
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surface,
                            borderRadius:
                                BorderRadius.circular(AppBorderRadius.small),
                            border: Border.all(
                              color:
                                  Theme.of(context).colorScheme.outlineVariant,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.10),
                                blurRadius: 16,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: SfPdfViewer.memory(
                            pdfBytes!,
                            key: ValueKey(previewVersion),
                            pageLayoutMode: PdfPageLayoutMode.continuous,
                            canShowPageLoadingIndicator: false,
                            canShowScrollStatus: false,
                          ),
                        ),
                      )
                    else
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const CircularProgressIndicator(),
                            const SizedBox(height: 12),
                            Text(
                              l10n.pdfLayoutGeneratingPreview,
                              style: TextStyle(
                                fontSize: AppFontSize.small,
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    if (isLoading && pdfBytes != null)
                      const Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        child: LinearProgressIndicator(minHeight: 2),
                      ),
                  ],
                )
              : LayoutBuilder(
            builder: (context, constraints) {
              final horizontalPadding =
                  constraints.maxWidth < 520 ? 16.0 : 32.0;
                    final verticalPadding =
                        constraints.maxHeight < 620 ? 16.0 : 32.0;

              return Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: verticalPadding,
                ),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: FittedBox(
                    key: ValueKey(
                              '${customLayout?.id ?? name}-${_colorToHex(themeColor)}-$landscape'),
                    fit: BoxFit.contain,
                    child: Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.15),
                            blurRadius: 24,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                            child: Stack(
                              children: [
                                if (hasBlockLayout)
                                  BlockLayoutSketch(
                                    document: sketch,
                                    themeColor: themeColor,
                                    width: landscape ? 520 : 390,
                                    height: landscape ? 390 : 520,
                                    showDetails: true,
                                  )
                                else
                                  TemplatePreviewSketch(
                        template: previewedTemplate,
                        themeColor: themeColor,
                        width: landscape ? 520 : 390,
                        height: landscape ? 390 : 520,
                        showDetails: true,
                                    thermalDetailedTemplate:
                                        thermalDetailedTemplate,
                                  ),
                              ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ThemeColorCard extends StatelessWidget {
  final TextEditingController controller;
  final List<Color> presetColors;
  final String? selectedHex;
  final bool isValid;
  final ValueChanged<Color> onPresetSelected;
  final ValueChanged<String> onCustomChanged;
  final VoidCallback onUseTemplateDefault;
  final VoidCallback onPickColor;

  const _ThemeColorCard({
    required this.controller,
    required this.presetColors,
    required this.selectedHex,
    required this.isValid,
    required this.onPresetSelected,
    required this.onCustomChanged,
    required this.onUseTemplateDefault,
    required this.onPickColor,
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppBorderRadius.small),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.pdfSettingsThemeColorLabel,
            style: TextStyle(
              fontSize: AppFontSize.small,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ...presetColors.map((color) {
                final hex = _colorToHex(color);
                final selected = selectedHex == hex;
                return Tooltip(
                  message: hex,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => onPresetSelected(color),
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: selected
                              ? Theme.of(context).colorScheme.onSurface
                              : Theme.of(context).colorScheme.surfaceContainer,
                          width: selected ? 2 : 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.12),
                            blurRadius: 4,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              TextButton(
                onPressed: onUseTemplateDefault,
                style: TextButton.styleFrom(
                  foregroundColor: primaryColor,
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  l10n.dashboardLayoutDefaultTitle,
                  style: const TextStyle(fontSize: AppFontSize.xsmall),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          TextField(
            controller: controller,
            maxLength: 7,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[#0-9a-fA-F]')),
            ],
            decoration: InputDecoration(
              hintText: '#002E78',
              errorText: isValid ? null : l10n.pdfSettingsHexErrorText,
              counterText: '',
              isDense: true,
              prefixIcon: GestureDetector(
                onTap: onPickColor,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: _colorFromHex(selectedHex) ??
                          Theme.of(context).colorScheme.outlineVariant,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.black.withValues(alpha: 0.15),
                        width: 0.5,
                      ),
                    ),
                  ),
                ),
              ),
              suffixIcon: Tooltip(
                message: l10n.pdfSettingsPickColorTooltip,
                child: IconButton(
                  icon: const Icon(Icons.palette_outlined, size: 18),
                  onPressed: onPickColor,
                  padding: EdgeInsets.zero,
                  constraints:
                      const BoxConstraints(minWidth: 36, minHeight: 36),
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppBorderRadius.xsmall),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppBorderRadius.xsmall),
                borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.outlineVariant),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppBorderRadius.xsmall),
                borderSide: BorderSide(color: primaryColor, width: 2),
              ),
            ),
            onChanged: onCustomChanged,
          ),
        ],
      ),
    );
  }
}

class _JsonLayoutResult {
  final CustomInvoiceLayout layout;
  final bool save;

  const _JsonLayoutResult({required this.layout, required this.save});
}

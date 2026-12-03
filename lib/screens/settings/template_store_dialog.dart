import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/providers/repositories.dart';
import 'package:invoiso/services/licensing/licence_service.dart';
import 'package:invoiso/services/licensing/template_catalog.dart';
import 'package:invoiso/services/templates/template_pack_store.dart';
import 'package:url_launcher/url_launcher.dart';

/// "Get more templates…": the marketplace catalogue with Buy (pre-filled
/// email request, no in-app payment) and View on website (PaidTemplatesPlan.md §17.6).
Future<void> showTemplateStoreDialog(BuildContext context) =>
    showDialog(context: context, builder: (_) => const _TemplateStoreDialog());

class _TemplateStoreDialog extends StatelessWidget {
  const _TemplateStoreDialog();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(l10n.storeTitle),
      content: const SizedBox(width: 640, height: 480, child: TemplateStoreView()),
      actions: [
        TextButton.icon(
          onPressed: () => launchUrl(Uri.parse(TemplateCatalogService.websiteUrl), mode: LaunchMode.externalApplication),
          icon: const Icon(Icons.open_in_new, size: 16),
          label: Text(l10n.storeOpenWebsite),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.actionClose),
        ),
      ],
    );
  }
}

/// The store catalogue: a list (the dialog) or a card grid (the Marketplace
/// screen). [catalogService] / [thumbnailCache] are for tests.
class TemplateStoreView extends ConsumerStatefulWidget {
  final bool grid;
  final TemplateCatalogService? catalogService;
  final StoreThumbnailCache? thumbnailCache;
  /// Grid only: My Templates (licensed or installed) instead of the whole catalogue.
  final bool mineOnly;
  /// Grid only: search text, and filter: '' (all), [filterFree], [filterPaid] or a category.
  final String query;
  final String filter;
  /// Grid only: the catalogue's categories, for the filter menu.
  final ValueChanged<List<String>>? onCategories;

  static const filterFree = ':free';
  static const filterPaid = ':paid';

  const TemplateStoreView({
    super.key,
    this.grid = false,
    this.catalogService,
    this.thumbnailCache,
    this.mineOnly = false,
    this.query = '',
    this.filter = '',
    this.onCategories,
  });

  @override
  ConsumerState<TemplateStoreView> createState() => _TemplateStoreViewState();
}

class _TemplateStoreViewState extends ConsumerState<TemplateStoreView> {
  late final _catalogService = widget.catalogService ?? TemplateCatalogService();
  late final _thumbnailCache = widget.thumbnailCache ?? StoreThumbnailCache();
  // One lookup/download per picture while this view is open (rebuilds reuse it).
  final _pictures = <String, Future<File?>>{};
  // Last refresh failed: showing the saved list.
  bool _offline = false;
  final _licenceService = LicenceService();
  StoreCatalog? _catalog;
  bool _loading = true;
  Set<String> _licensedIds = {};
  bool _allLicensed = false;
  Set<String> _installedIds = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    // Show the cached copy at once, then the fresh one.
    // Network first (slowest), while the saved copy, licences and installs load.
    final fresh = _catalogService.refresh();
    final cached = await _catalogService.cached();
    final held = (await _licenceService.licences()).where((l) =>
        l.status != LicenceStatus.revoked &&
        l.status != LicenceStatus.refunded &&
        l.status != LicenceStatus.expired &&
        l.status != LicenceStatus.moved);
    final installed = {for (final p in await TemplatePackStore().list()) p.templateId};
    if (mounted) {
      setState(() {
        _catalog = cached ?? _catalog;
        _installedIds = installed;
        _licensedIds = {for (final l in held) ...l.licence.templateIds};
        _allLicensed = _licensedIds.contains('ALL');
      });
      _reportCategories();
    }
    final latest = await fresh;
    if (!mounted) return;
    setState(() {
      _offline = _catalogService.lastRefreshFailed;
      _catalog = latest ?? _catalog;
      _loading = false;
    });
    _reportCategories();
  }

  void _reportCategories() => widget.onCategories?.call([
        ...{for (final t in _catalog?.templates ?? const <StoreTemplate>[]) if (t.category.isNotEmpty) t.category}
      ]);

  // Grid: My Templates, filter and search applied.
  List<StoreTemplate> _visible(List<StoreTemplate> all) {
    final q = widget.query.trim().toLowerCase();
    return all.where((t) {
      if (widget.mineOnly && !_licensed(t) && !_installedIds.contains(t.id)) return false;
      final inFilter = switch (widget.filter) {
        '' => true,
        TemplateStoreView.filterFree => t.free,
        TemplateStoreView.filterPaid => !t.free,
        final category => t.category == category,
      };
      return inFilter && (q.isEmpty || '${t.name} ${t.tagline} ${t.category}'.toLowerCase().contains(q));
    }).toList();
  }

  Future<void> _buy(StoreTemplate t) async {
    final l10n = AppLocalizations.of(context)!;
    final email = _catalog?.contactEmail ?? '';
    final company = await ref.read(companyInfoRepositoryProvider).getCompanyInfo();
    final code = await _licenceService.activationCode();
    // Preferred: the template's page with its "Request to buy" dialog open and
    // pre-filled. Details go after '#', so they never reach any server.
    if (t.page != null) {
      final details = Uri(queryParameters: {
        'code': code,
        if ((company?.name ?? '').isNotEmpty) 'business': company!.name,
        // Tax ID of any country (GSTIN, VAT, TRN…) and the country.
        if ((company?.gstin ?? '').isNotEmpty) 'taxid': company!.gstin,
        if ((company?.country ?? '').isNotEmpty) 'country': company!.country,
      }).query;
      _open('${t.page!.split('#').first}#buy?$details');
      return;
    }
    // No page: email us. Request goes to us (the seller), so it is in English.
    final body = [
      'Hello, I would like to buy this Invoiso template.',
      '',
      'Template: ${t.name} (${t.id})',
      if (t.priceLabel().isNotEmpty) 'Price: ${t.priceLabel()}',
      'Activation code: $code',
      'Business name: ${company?.name ?? ''}',
      'GSTIN: ${company?.gstin ?? ''}',
      '',
      'Please send me the payment details.',
    ].join('\n');
    final uri = Uri.parse('mailto:$email'
        '?subject=${Uri.encodeComponent('Buy Invoiso template: ${t.name}')}'
        '&body=${Uri.encodeComponent(body)}');
    final opened = await launchUrl(uri).catchError((_) => false);
    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.storeNoEmailApp(email))));
    }
  }

  void _open(String url) => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final all = _catalog?.templates ?? const <StoreTemplate>[];
    final templates = widget.grid ? _visible(all) : all;

    Widget body;
    if (all.isEmpty && _loading) {
      body = widget.grid ? _skeletonGrid(scheme) : const Center(child: CircularProgressIndicator());
    } else if (all.isEmpty) {
      body = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.wifi_off, size: 32, color: scheme.onSurfaceVariant),
            const SizedBox(height: 8),
            Text(l10n.storeOffline, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _retry,
              icon: const Icon(Icons.refresh, size: 18),
              label: Text(l10n.actionRetry),
            ),
          ],
        ),
      );
    } else if (templates.isEmpty) {
      // Catalogue loaded, nothing to show: empty My Templates or no search hits.
      final mineEmpty = widget.mineOnly && widget.query.trim().isEmpty && widget.filter.isEmpty;
      body = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(mineEmpty ? Icons.inventory_2_outlined : Icons.search_off, size: 40, color: scheme.onSurfaceVariant),
            const SizedBox(height: 10),
            Text(mineEmpty ? l10n.storeMineEmpty : l10n.storeNoMatches,
                textAlign: TextAlign.center, style: TextStyle(color: scheme.onSurfaceVariant)),
          ],
        ),
      );
    } else if (widget.grid) {
      // Cards of ~270 px or wider, up to 5 per row; cards in a row share
      // the tallest one's height, so their buttons line up at the bottom.
      body = LayoutBuilder(builder: (_, box) {
        const gap = 18.0;
        final columns = (box.maxWidth / 270).floor().clamp(1, 5);
        // Lazy: only rows on (or near) the screen are built, so only their
        // pictures load; fine for any catalogue size.
        final rows = (templates.length / columns).ceil();
        return ListView.builder(
          itemCount: rows,
          itemBuilder: (_, r) {
            final i = r * columns;
            return Padding(
              padding: const EdgeInsets.only(bottom: gap),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var j = 0; j < columns; j++) ...[
                      if (j > 0) const SizedBox(width: gap),
                      Expanded(
                          child: i + j < templates.length
                              ? _card(templates[i + j], l10n, scheme)
                              : const SizedBox()),
                    ],
                  ],
                ),
              ),
            );
          },
        );
      });
    } else {
      body = ListView.separated(
        itemCount: templates.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (_, i) => _tile(templates[i], l10n, scheme),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Grid: the how-to text is in the Preview; a thin bar while refreshing.
        if (widget.grid) ...[
          if (_loading && all.isNotEmpty) ...[
            const LinearProgressIndicator(minHeight: 2),
            const SizedBox(height: 10),
          ],
        ] else ...[
          Row(
            children: [
              Expanded(
                child: Text(l10n.storeSubtitle,
                    style: TextStyle(fontSize: 12.5, color: scheme.onSurfaceVariant)),
              ),
              if (_loading && all.isNotEmpty)
                const Padding(
                  padding: EdgeInsets.only(left: 12),
                  child: SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)),
                ),
            ],
          ),
          const SizedBox(height: 12),
        ],
        if (_offline && all.isNotEmpty && !_loading) ...[
          Container(
            padding: const EdgeInsets.fromLTRB(12, 4, 4, 4),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              children: [
                Icon(Icons.wifi_off, size: 18, color: scheme.onSurfaceVariant),
                const SizedBox(width: 10),
                Expanded(child: Text(l10n.storeOfflineCached, style: const TextStyle(fontSize: 12.5))),
                TextButton.icon(
                  onPressed: _retry,
                  icon: const Icon(Icons.refresh, size: 18),
                  label: Text(l10n.actionRetry),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
        Expanded(child: body),
      ],
    );
  }

  void _retry() {
    _pictures.clear(); // pictures that failed offline load again
    setState(() => _loading = true);
    _load();
  }

  // Store picture from the disk cache (downloaded once per template version),
  // or a document icon when there is none / it can't be loaded offline.
  // [page] 0: the card thumbnail; 1…: Preview pages.
  Widget _picture(StoreTemplate t, ColorScheme scheme, {required BoxFit fit, double iconSize = 40, int page = 0}) {
    final placeholder = Center(
        child: Icon(Icons.description_outlined, size: iconSize, color: Colors.grey));
    if (page == 0 && t.thumbnail == null) return placeholder;
    final load = _pictures.putIfAbsent('${t.id}-v${t.version}-p$page', () => _thumbnailCache.file(t, page: page));
    return FutureBuilder<File?>(
      future: load,
      builder: (_, snap) {
        final file = snap.data;
        if (file == null) {
          return snap.connectionState == ConnectionState.done
              ? placeholder
              : _SkeletonPulse(child: ColoredBox(color: Colors.grey.withValues(alpha: 0.18)));
        }
        return Image.file(file,
            fit: fit,
            alignment: Alignment.topCenter,
            gaplessPlayback: true,
            errorBuilder: (_, __, ___) => placeholder);
      },
    );
  }

  // Large card for the grid: page on a plate, name, tags, price, buttons.
  // Tapping the card opens the Preview.
  Widget _card(StoreTemplate t, AppLocalizations l10n, ColorScheme scheme) {
    return _HoverCard(
      onTap: () => _showPreview(t),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
            child: AspectRatio(aspectRatio: 0.92, child: _plate(t, scheme)),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15.5)),
                  if (t.tagline.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(t.tagline,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12.5, height: 1.35, color: scheme.onSurfaceVariant)),
                  ],
                  if (_stats(t, l10n, scheme) case final stats?) ...[
                    const SizedBox(height: 8),
                    stats,
                  ],
                  const SizedBox(height: 10),
                  _tags(t, l10n, scheme),
                  if (!t.free && t.priceLabel().isNotEmpty) ...[
                    const SizedBox(height: 10),
                    _price(t, scheme, size: 14),
                  ],
                  if (t.offerRunning()) ...[
                    const SizedBox(height: 6),
                    _offerChip(t, l10n),
                  ],
                  const Spacer(),
                  const SizedBox(height: 12),
                  _cardActions(t, l10n),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // First load (no saved list yet): pulsing placeholder cards in the grid's layout.
  Widget _skeletonGrid(ColorScheme scheme) => LayoutBuilder(
        key: const Key('store_skeleton'),
        builder: (_, box) {
          const gap = 18.0;
          final columns = (box.maxWidth / 270).floor().clamp(1, 5);
          Widget bar(double widthFactor, double height) => FractionallySizedBox(
                widthFactor: widthFactor,
                alignment: Alignment.centerLeft,
                child: Container(
                  height: height,
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              );
          final card = Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AspectRatio(
                  aspectRatio: 0.92,
                  child: Container(
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 14, 4, 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bar(0.55, 16),
                      const SizedBox(height: 10),
                      bar(0.95, 10),
                      const SizedBox(height: 6),
                      bar(0.7, 10),
                      const SizedBox(height: 14),
                      bar(0.4, 18),
                      const SizedBox(height: 18),
                      bar(1, 36),
                    ],
                  ),
                ),
              ],
            ),
          );
          return _SkeletonPulse(
            child: ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 2,
              itemBuilder: (_, __) => Padding(
                padding: const EdgeInsets.only(bottom: gap),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var j = 0; j < columns; j++) ...[
                      if (j > 0) const SizedBox(width: gap),
                      Expanded(child: card),
                    ],
                  ],
                ),
              ),
            ),
          );
        },
      );

  // Grey plate with the page on it like a sheet of paper (bottom cut off).
  Widget _plate(StoreTemplate t, ColorScheme scheme) => ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: ColoredBox(
          color: scheme.surfaceContainerHighest,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
            child: _paper(t, scheme),
          ),
        ),
      );

  Widget _paper(StoreTemplate t, ColorScheme scheme, {int page = 0}) => DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(3),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 10, offset: const Offset(0, 2))],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(3),
          child: _picture(t, scheme, fit: BoxFit.fitWidth, page: page),
        ),
      );

  // Shown on the site from this many downloads (small numbers look worse than none).
  static const _minDownloadsShown = 10;

  // "★ 4.8 (12)  ⬇ 1.2K downloads": only what the website has numbers for.
  Widget? _stats(StoreTemplate t, AppLocalizations l10n, ColorScheme scheme, {bool long = false}) {
    final style = TextStyle(fontSize: long ? 13.5 : 12.5, color: scheme.onSurfaceVariant);
    final rated = t.ratingAverage != null && t.ratingCount > 0;
    final downloaded = t.downloads >= _minDownloadsShown;
    if (!rated && !downloaded) return null;
    final locale = Localizations.localeOf(context).toString();
    return Wrap(
      spacing: 14,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        if (rated)
          Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.star_rounded, size: long ? 18 : 16, color: Colors.amber.shade700),
            const SizedBox(width: 3),
            Text(t.ratingAverage!.toStringAsFixed(1),
                style: style.copyWith(fontWeight: FontWeight.w700, color: scheme.onSurface)),
            const SizedBox(width: 4),
            Text(long ? '· ${l10n.storeReviewCount(t.ratingCount)}' : '(${t.ratingCount})', style: style),
          ]),
        if (downloaded)
          Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.download_outlined, size: long ? 17 : 15, color: scheme.onSurfaceVariant),
            const SizedBox(width: 3),
            Text(l10n.storeDownloadCount(NumberFormat.compact(locale: locale).format(t.downloads)), style: style),
          ]),
      ],
    );
  }

  // Featured / Free / category / (page sizes) / Licensed / Installed. Coming soon is a
  // disabled button in the action slot, not a tag.
  Widget _tags(StoreTemplate t, AppLocalizations l10n, ColorScheme scheme, {bool sizes = false}) => Wrap(
        spacing: 6,
        runSpacing: 6,
        children: [
          if (t.featured) _chip(l10n.storeFeatured, Colors.amber.shade800, pill: true, icon: Icons.star_rounded),
          if (t.free) _chip(l10n.storeFree, Colors.green, pill: true),
          if (t.category.isNotEmpty) _chip(t.category, scheme.primary, pill: true),
          if (sizes) for (final s in t.pageSizes) _chip(s, Colors.blueGrey, pill: true),
          if (_licensed(t)) _chip(l10n.storeLicensed, Colors.teal, pill: true),
          if (_installedIds.contains(t.id)) _chip(l10n.storeInstalled, Colors.blue, pill: true),
        ],
      );

  // Price to pay, then the MRP / regular price crossed out.
  Widget _price(StoreTemplate t, ColorScheme scheme, {required double size}) {
    final crossed = t.crossedPriceLabel();
    return Text.rich(TextSpan(children: [
      TextSpan(
          text: t.priceLabel(),
          style: TextStyle(fontSize: size, fontWeight: FontWeight.w700, color: scheme.onSurface)),
      if (crossed.isNotEmpty)
        TextSpan(
            text: '   $crossed',
            style: TextStyle(
                fontSize: size - 2,
                decoration: TextDecoration.lineThrough,
                color: scheme.onSurfaceVariant)),
    ]));
  }

  Widget _oneLine(String text) => Text(text, maxLines: 1, overflow: TextOverflow.ellipsis);

  // Buy / Get free / Download (owners, even when no longer listed), or null
  // (coming soon).
  Widget? _mainAction(StoreTemplate t, AppLocalizations l10n) {
    final available = t.status == 'available';
    if (!t.free && _licensed(t)) {
      return Tooltip(
        message: l10n.storeDownloadFromAccount,
        child: FilledButton.tonalIcon(
          onPressed: () => _open(TemplateCatalogService.accountUrl),
          icon: const Icon(Icons.download_outlined, size: 18),
          label: _oneLine(l10n.storeDownload),
        ),
      );
    }
    if (!t.free && available) {
      return FilledButton.icon(
        onPressed: () => _buy(t),
        icon: const Icon(Icons.shopping_cart_outlined, size: 18),
        label: _oneLine(l10n.storeBuy),
      );
    }
    if (t.free && available && t.page != null) {
      return FilledButton.tonalIcon(
        onPressed: () => _open(t.page!),
        icon: const Icon(Icons.download_outlined, size: 18),
        label: _oneLine(l10n.storeGetFree),
      );
    }
    return null;
  }

  // Main action, or a disabled "Coming soon" status button while not on sale.
  Widget? _actionOrStatus(StoreTemplate t, AppLocalizations l10n) =>
      _mainAction(t, l10n) ??
      (t.status == 'available'
          ? null
          : Tooltip(
              message: l10n.storeComingSoon, // the label can be cut off in narrow cards
              child: FilledButton.tonalIcon(
                onPressed: null,
                icon: const Icon(Icons.schedule, size: 18),
                label: _oneLine(l10n.storeComingSoon),
              ),
            ));

  // Card buttons: Preview + the main action (or the Coming soon status).
  Widget _cardActions(StoreTemplate t, AppLocalizations l10n) {
    final main = _actionOrStatus(t, l10n);
    final preview = TextButton.icon(
      onPressed: () => _showPreview(t),
      icon: const Icon(Icons.visibility_outlined, size: 18),
      label: _oneLine(l10n.storePreview),
    );
    if (main == null) return Align(alignment: Alignment.centerLeft, child: preview);
    return Row(
      children: [
        preview,
        const SizedBox(width: 8),
        Expanded(child: main),
      ],
    );
  }

  // Large page picture with the details, main action and View on website.
  void _showPreview(StoreTemplate t) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final screen = MediaQuery.sizeOf(context);
    // Page pictures 1…n from the catalogue, else the card thumbnail (0).
    final pages = t.images.isEmpty ? const [0] : [for (var i = 1; i <= t.images.length; i++) i];
    var shown = pages.first;
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(builder: (ctx, setPage) {
        final main = _actionOrStatus(t, l10n);
        final stats = _stats(t, l10n, scheme, long: true);
        final page = ColoredBox(
          color: scheme.surfaceContainerHighest,
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              children: [
                Expanded(
                  child: Center(
                      child: AspectRatio(aspectRatio: 1 / 1.4142, child: _paper(t, scheme, page: shown))),
                ),
                if (pages.length > 1) ...[
                  const SizedBox(height: 14),
                  // Page 1 / 2 / … buttons.
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final (i, n) in pages.indexed)
                        ChoiceChip(
                          label: Text('${i + 1}'),
                          selected: shown == n,
                          showCheckmark: false,
                          onSelected: (_) => setPage(() => shown = n),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        );
        final details = Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 32), // room for the close button
                        child: Text(t.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      ),
                      if (t.tagline.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(t.tagline,
                            style: TextStyle(fontSize: 14, height: 1.4, color: scheme.onSurfaceVariant)),
                      ],
                      if (stats != null) ...[
                        const SizedBox(height: 10),
                        stats,
                      ],
                      const SizedBox(height: 14),
                      _tags(t, l10n, scheme, sizes: true),
                      if (!t.free && t.priceLabel().isNotEmpty) ...[
                        const SizedBox(height: 18),
                        _price(t, scheme, size: 20),
                      ],
                      if (t.offerRunning()) ...[
                        const SizedBox(height: 8),
                        _offerChip(t, l10n),
                      ],
                      const SizedBox(height: 20),
                      Text(l10n.storeSubtitle,
                          style: TextStyle(fontSize: 12.5, height: 1.45, color: scheme.onSurfaceVariant)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              if (main != null) ...[
                SizedBox(height: 44, child: main),
                const SizedBox(height: 10),
              ],
              if (t.samplePdf != null) ...[
                SizedBox(
                  height: 44,
                  child: OutlinedButton.icon(
                    onPressed: () => _open(t.samplePdf!),
                    icon: const Icon(Icons.picture_as_pdf_outlined, size: 18),
                    label: _oneLine(l10n.storeSamplePdf),
                  ),
                ),
                const SizedBox(height: 10),
              ],
              if (t.page != null)
                SizedBox(
                  height: 44,
                  child: OutlinedButton.icon(
                    onPressed: () => _open(t.page!),
                    icon: const Icon(Icons.open_in_new, size: 18),
                    label: _oneLine(l10n.storeViewOnWebsite),
                  ),
                ),
            ],
          ),
        );
        return Dialog(
          insetPadding: const EdgeInsets.all(24),
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: SizedBox(
            width: math.min(960, screen.width - 48),
            height: math.min(780, screen.height - 48),
            child: Stack(
              children: [
                Positioned.fill(
                  child: LayoutBuilder(
                    builder: (_, box) => box.maxWidth >= 720
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [Expanded(child: page), SizedBox(width: 340, child: details)],
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [Expanded(flex: 3, child: page), Expanded(flex: 2, child: details)],
                          ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton(
                    onPressed: () => Navigator.pop(ctx),
                    icon: const Icon(Icons.close),
                    tooltip: l10n.actionClose,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  bool _licensed(StoreTemplate t) => _allLicensed || _licensedIds.contains(t.id);

  Widget _offerChip(StoreTemplate t, AppLocalizations l10n) => _chip(
      l10n.storeOfferUntil(DateFormat.yMMMd(Localizations.localeOf(context).toString())
          .format(DateTime.parse(t.offerUntil!))),
      Colors.green);

  // Buy / Get free / Download from Account / View on website.
  List<Widget> _actions(StoreTemplate t, AppLocalizations l10n) {
    final licensed = _licensed(t);
    final available = t.status == 'available';
    return [
      if (!t.free && !licensed && available)
        FilledButton(onPressed: () => _buy(t), child: Text(l10n.storeBuy)),
      // Free: the template's page has the download and install steps.
      if (t.free && available && t.page != null)
        FilledButton.tonal(onPressed: () => _open(t.page!), child: Text(l10n.storeGetFree)),
      // Owners can download even if the listing is no longer available.
      if (!t.free && licensed)
        FilledButton.tonal(
            onPressed: () => _open(TemplateCatalogService.accountUrl),
            child: Text(l10n.storeDownloadFromAccount)),
      if (t.page != null)
        TextButton(onPressed: () => _open(t.page!), child: Text(l10n.storeViewOnWebsite)),
    ];
  }

  Widget _tile(StoreTemplate t, AppLocalizations l10n, ColorScheme scheme) {
    final licensed = _licensed(t);
    final available = t.status == 'available';
    final price = t.free ? l10n.storeFree : t.priceLabel();
    final crossed = t.crossedPriceLabel();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: SizedBox(
              width: 72,
              height: 90,
              child: ColoredBox(
                color: scheme.surfaceContainerHighest,
                child: _picture(t, scheme, fit: BoxFit.cover, iconSize: 24),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(t.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                    if (licensed) _chip(l10n.storeLicensed, Colors.green),
                    if (_installedIds.contains(t.id)) _chip(l10n.storeInstalled, Colors.blue),
                    if (!available) _chip(l10n.storeComingSoon, Colors.blueGrey),
                  ],
                ),
                if (t.tagline.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(t.tagline, style: TextStyle(fontSize: 12.5, color: scheme.onSurfaceVariant)),
                ],
                const SizedBox(height: 4),
                Text.rich(
                  TextSpan(children: [
                    // MRP (or the regular price during an offer) crossed out before the price.
                    if (crossed.isNotEmpty)
                      TextSpan(
                          text: '$crossed  ',
                          style: TextStyle(
                              decoration: TextDecoration.lineThrough,
                              fontWeight: FontWeight.normal,
                              color: scheme.onSurfaceVariant)),
                    TextSpan(text: [price, t.pageSizes.join(' / ')].where((s) => s.isNotEmpty).join('  ·  ')),
                  ]),
                  style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w500),
                ),
                if (t.offerRunning()) ...[
                  const SizedBox(height: 4),
                  _offerChip(t, l10n),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: _actions(t, l10n),
          ),
        ],
      ),
    );
  }

  Widget _chip(String text, Color color, {bool pill = false, IconData? icon}) {
    // Lighter text on dark backgrounds, so it stays readable.
    final fg = Theme.of(context).brightness == Brightness.dark ? Color.lerp(color, Colors.white, 0.35)! : color;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: pill ? 9 : 6, vertical: pill ? 3 : 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: pill ? 0.16 : 0.12),
        borderRadius: BorderRadius.circular(pill ? 20 : 4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: fg),
            const SizedBox(width: 3),
          ],
          Text(text, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: fg)),
        ],
      ),
    );
  }
}

// Loading placeholder: [child] fades softly in and out.
class _SkeletonPulse extends StatefulWidget {
  final Widget child;

  const _SkeletonPulse({required this.child});

  @override
  State<_SkeletonPulse> createState() => _SkeletonPulseState();
}

class _SkeletonPulseState extends State<_SkeletonPulse> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))
    ..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
        opacity: Tween(begin: 0.45, end: 1.0).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut)),
        child: widget.child,
      );
}

// Grid card frame: rounded, thin border that turns primary and lifts on hover.
class _HoverCard extends StatefulWidget {
  final VoidCallback onTap;
  final Widget child;

  const _HoverCard({required this.onTap, required this.child});

  @override
  State<_HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<_HoverCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _hover ? scheme.primary : scheme.outlineVariant),
        boxShadow: [
          if (_hover)
            BoxShadow(color: Colors.black.withValues(alpha: 0.14), blurRadius: 18, offset: const Offset(0, 6)),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: BorderRadius.circular(14),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: widget.onTap,
          onHover: (h) => setState(() => _hover = h),
          child: widget.child,
        ),
      ),
    );
  }
}

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/screens/settings/template_store_dialog.dart';
import 'package:invoiso/services/licensing/template_catalog.dart';
import 'package:url_launcher/url_launcher.dart';

/// Main-navigation Marketplace: Templates / My Templates with search and a
/// filter (more sections can be added later).
class MarketplaceScreen extends StatefulWidget {
  /// For tests.
  final TemplateCatalogService? catalogService;
  final StoreThumbnailCache? thumbnailCache;

  const MarketplaceScreen({super.key, this.catalogService, this.thumbnailCache});

  @override
  State<MarketplaceScreen> createState() => _MarketplaceScreenState();
}

class _MarketplaceScreenState extends State<MarketplaceScreen> {
  final _search = TextEditingController();
  bool _mine = false;
  String _filter = '';
  List<String> _categories = const [];

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final fieldBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: scheme.outlineVariant),
    );

    final title = Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(color: scheme.primaryContainer, borderRadius: BorderRadius.circular(12)),
          child: Icon(Icons.storefront, size: 26, color: scheme.onPrimaryContainer),
        ),
        const SizedBox(width: 16),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.navMarketplace, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 2),
              Text(l10n.marketplaceSubtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
            ],
          ),
        ),
      ],
    );

    final website = IconButton.outlined(
      onPressed: () => launchUrl(Uri.parse(TemplateCatalogService.websiteUrl), mode: LaunchMode.externalApplication),
      icon: const Icon(Icons.open_in_new, size: 20),
      tooltip: l10n.storeOpenWebsite,
    );

    final search = SizedBox(
      height: 42,
      child: TextField(
        controller: _search,
        onChanged: (_) => setState(() {}),
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          hintText: l10n.storeSearchHint,
          prefixIcon: const Icon(Icons.search, size: 20),
          suffixIcon: _search.text.isEmpty
              ? null
              : IconButton(icon: const Icon(Icons.close, size: 18), onPressed: () => setState(_search.clear)),
          filled: true,
          fillColor: scheme.surfaceContainerLow,
          contentPadding: EdgeInsets.zero,
          border: fieldBorder,
          enabledBorder: fieldBorder,
        ),
      ),
    );

    final filterLabel = switch (_filter) {
      '' => l10n.storeFilterAll,
      TemplateStoreView.filterFree => l10n.storeFree,
      TemplateStoreView.filterPaid => l10n.storeFilterPaid,
      final category => category,
    };
    final filter = PopupMenuButton<String>(
      tooltip: '',
      initialValue: _filter,
      position: PopupMenuPosition.under,
      onSelected: (v) => setState(() => _filter = v),
      itemBuilder: (_) => [
        PopupMenuItem(value: '', child: Text(l10n.storeFilterAll)),
        PopupMenuItem(value: TemplateStoreView.filterFree, child: Text(l10n.storeFree)),
        PopupMenuItem(value: TemplateStoreView.filterPaid, child: Text(l10n.storeFilterPaid)),
        if (_categories.isNotEmpty) const PopupMenuDivider(),
        for (final c in _categories) PopupMenuItem(value: c, child: Text(c)),
      ],
      child: Container(
        height: 42,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: _filter.isEmpty ? scheme.outlineVariant : scheme.primary),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.filter_list, size: 18, color: scheme.onSurfaceVariant),
            const SizedBox(width: 8),
            Text(filterLabel, style: const TextStyle(fontWeight: FontWeight.w500)),
            const SizedBox(width: 4),
            Icon(Icons.expand_more, size: 18, color: scheme.onSurfaceVariant),
          ],
        ),
      ),
    );

    Widget pill(bool mine, IconData icon, String label) {
      final selected = _mine == mine;
      return Material(
        color: selected ? scheme.primary : Colors.transparent,
        shape: StadiumBorder(side: BorderSide(color: selected ? scheme.primary : scheme.outlineVariant)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => setState(() => _mine = mine),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 18, color: selected ? scheme.onPrimary : scheme.onSurfaceVariant),
                const SizedBox(width: 8),
                Text(label,
                    style: TextStyle(
                        fontWeight: FontWeight.w600, color: selected ? scheme.onPrimary : scheme.onSurface)),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Wide: title left, search + filter right. Narrow: search below.
            LayoutBuilder(
              builder: (_, box) => box.maxWidth >= 820
                  ? Row(
                      children: [
                        Expanded(child: title),
                        const SizedBox(width: 16),
                        SizedBox(width: 300, child: search),
                        const SizedBox(width: 10),
                        filter,
                        const SizedBox(width: 10),
                        website,
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(children: [Expanded(child: title), website]),
                        const SizedBox(height: 14),
                        Row(children: [Expanded(child: search), const SizedBox(width: 10), filter]),
                      ],
                    ),
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                pill(false, Icons.grid_view_rounded, l10n.marketplaceTabTemplates),
                pill(true, Icons.inventory_2_outlined, l10n.marketplaceTabMine),
              ],
            ),
            const SizedBox(height: 14),
            Divider(height: 1, color: scheme.outlineVariant),
            const SizedBox(height: 16),
            Expanded(
              child: TemplateStoreView(
                grid: true,
                mineOnly: _mine,
                query: _search.text,
                filter: _filter,
                catalogService: widget.catalogService,
                thumbnailCache: widget.thumbnailCache,
                onCategories: (c) {
                  if (mounted && !listEquals(c, _categories)) setState(() => _categories = c);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

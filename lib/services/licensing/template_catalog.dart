import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// One template listed on the marketplace (catalog.json, PaidTemplatesPlan.md §17.6).
class StoreTemplate {
  final String id;
  final String name;
  final String tagline;
  /// Marketplace category ("GST", "Business"…), shown as-is.
  final String category;
  final List<String> pageSizes;
  final bool free;
  final bool featured;
  final String status; // available / coming-soon / unavailable
  final int? priceInr;
  final int? priceUsd;
  /// MRP, shown crossed out (higher than the price).
  final int? mrpInr;
  final int? mrpUsd;
  /// Season offer: [offerInr]/[offerUsd] through [offerUntil] (last day,
  /// YYYY-MM-DD), then the regular price again.
  final int? offerInr;
  final int? offerUsd;
  final String? offerUntil;
  final String? page;
  final String? thumbnail;
  /// Template version on the marketplace (new version = new preview pictures).
  final int version;
  /// Page pictures for the Preview (page 1, 2…); empty → the thumbnail.
  final List<String> images;
  /// Sample PDF with made-up data.
  final String? samplePdf;
  /// Approved reviews: average 1–5 (null when none) and how many.
  final double? ratingAverage;
  final int ratingCount;
  /// Downloads counted by the website (free + paid), 0 when unknown.
  final int downloads;

  const StoreTemplate({
    required this.id,
    required this.name,
    this.tagline = '',
    this.category = '',
    this.pageSizes = const [],
    this.free = false,
    this.featured = false,
    this.status = 'available',
    this.priceInr,
    this.priceUsd,
    this.mrpInr,
    this.mrpUsd,
    this.offerInr,
    this.offerUsd,
    this.offerUntil,
    this.page,
    this.thumbnail,
    this.version = 0,
    this.images = const [],
    this.samplePdf,
    this.ratingAverage,
    this.ratingCount = 0,
    this.downloads = 0,
  });

  factory StoreTemplate.fromJson(Map<String, dynamic> j) {
    final price = j['price'] is Map ? j['price'] as Map : const {};
    final offer = j['offer'] is Map ? j['offer'] as Map : const {};
    final offerPrice = offer['price'] is Map ? offer['price'] as Map : const {};
    final mrp = j['mrp'] is Map ? j['mrp'] as Map : const {};
    final until = offer['until'];
    final rating = j['rating'] is Map ? j['rating'] as Map : const {};
    return StoreTemplate(
      id: '${j['id']}',
      name: '${j['name'] ?? j['id']}',
      tagline: '${j['tagline'] ?? ''}',
      category: '${j['category'] ?? ''}',
      pageSizes: (j['pageSizes'] as List?)?.whereType<String>().toList() ?? const [],
      free: j['free'] == true,
      featured: j['featured'] == true,
      status: '${j['status'] ?? 'available'}',
      priceInr: (price['INR'] as num?)?.toInt(),
      priceUsd: (price['USD'] as num?)?.toInt(),
      mrpInr: (mrp['INR'] as num?)?.toInt(),
      mrpUsd: (mrp['USD'] as num?)?.toInt(),
      offerInr: (offerPrice['INR'] as num?)?.toInt(),
      offerUsd: (offerPrice['USD'] as num?)?.toInt(),
      offerUntil: until is String && RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(until) ? until : null,
      page: j['page'] as String?,
      thumbnail: j['thumbnail'] as String?,
      version: (j['version'] as num?)?.toInt() ?? 0,
      images: (j['images'] as List?)?.whereType<String>().toList() ?? const [],
      samplePdf: j['samplePdf'] as String?,
      ratingAverage: (rating['average'] as num?)?.toDouble(),
      ratingCount: (rating['count'] as num?)?.toInt() ?? 0,
      downloads: (j['downloads'] as num?)?.toInt() ?? 0,
    );
  }

  bool get _hasPrice => !free && priceInr != null && priceUsd != null;

  /// Season offer still running ([now] defaults to today, compared in UTC like the website).
  bool offerRunning([DateTime? now]) =>
      _hasPrice && offerUntil != null && offerInr != null && offerUsd != null &&
      (now ?? DateTime.now()).toUtc().toIso8601String().substring(0, 10).compareTo(offerUntil!) <= 0;

  /// Price to pay now: "₹499 · $9" (the offer price while an offer runs), or
  /// "" when free / no price yet.
  String priceLabel([DateTime? now]) {
    if (!_hasPrice) return '';
    return offerRunning(now) ? '₹$offerInr · \$$offerUsd' : '₹$priceInr · \$$priceUsd';
  }

  /// Shown crossed out before the price: "MRP ₹999 · $15" when an MRP is set,
  /// else the regular price while an offer runs, else "".
  String crossedPriceLabel([DateTime? now]) {
    if (!_hasPrice) return '';
    if (mrpInr != null && mrpUsd != null) return 'MRP ₹$mrpInr · \$$mrpUsd';
    return offerRunning(now) ? '₹$priceInr · \$$priceUsd' : '';
  }
}

class StoreCatalog {
  final String contactEmail;
  final List<StoreTemplate> templates;

  const StoreCatalog({this.contactEmail = '', this.templates = const []});

  factory StoreCatalog.fromJson(Map<String, dynamic> j) {
    final list = (j['templates'] as List?)?.whereType<Map<String, dynamic>>().map(StoreTemplate.fromJson).toList() ?? [];
    // Featured first, otherwise the website's order.
    final ordered = [...list.where((t) => t.featured), ...list.where((t) => !t.featured)];
    return StoreCatalog(
      contactEmail: '${(j['contact'] as Map?)?['email'] ?? ''}',
      templates: ordered,
    );
  }

  String nameOf(String templateId) =>
      templates.where((t) => t.id == templateId).map((t) => t.name).firstOrNull ?? templateId;
}

/// Marketplace catalogue: last good copy cached on this computer
/// (shared_prefs, like the licences), never bundled in the app.
class TemplateCatalogService {
  static const url = 'https://marketplace.invoiso.co.in/catalog.json';
  static const websiteUrl = 'https://marketplace.invoiso.co.in/';
  // Bought templates are downloaded here (licence-checked; paid files are never public).
  static const accountUrl = 'https://marketplace.invoiso.co.in/account/';
  static const _cacheKey = 'store_catalog_cache';
  static const _timeout = Duration(seconds: 8);
  // Pages followed through `next` at most (a broken link loop can't run forever).
  static const _maxPages = 50;

  final http.Client _client;

  /// True when the last [refresh] couldn't get a fresh copy (offline, server
  /// trouble) and returned the cached one.
  bool lastRefreshFailed = false;

  TemplateCatalogService({http.Client? client}) : _client = client ?? http.Client();

  /// Last good copy, or null if it was never fetched.
  Future<StoreCatalog?> cached() async {
    final raw = (await SharedPreferences.getInstance()).getString(_cacheKey);
    return raw == null ? null : _parse(raw);
  }

  /// Fetch the current catalogue (all pages); on any failure returns the cached copy.
  Future<StoreCatalog?> refresh() async {
    try {
      final body = await _fetchAllPages();
      final parsed = body == null ? null : _parse(body);
      if (parsed != null) {
        await (await SharedPreferences.getInstance()).setString(_cacheKey, body!);
        lastRefreshFailed = false;
        return parsed;
      }
    } catch (_) {
      // Offline / timeout: fall back to the cache.
    }
    lastRefreshFailed = true;
    return cached();
  }

  /// catalog.json plus every page its `next` links lead to (absolute or relative,
  /// this website only), merged into one catalogue JSON. Null when any page
  /// fails, so a partial list never replaces the saved one.
  Future<String?> _fetchAllPages() async {
    Map<String, dynamic>? first;
    final templates = <Map<String, dynamic>>[];
    final ids = <String>{};
    final visited = <String>{};
    String? next = url;
    while (next != null) {
      if (visited.length >= _maxPages || !visited.add(next) || !next.startsWith(websiteUrl)) return null;
      final res = await _client.get(Uri.parse(next)).timeout(_timeout);
      if (res.statusCode != 200) return null;
      final j = jsonDecode(res.body);
      if (j is! Map<String, dynamic> || j['templates'] is! List) return null;
      first ??= j;
      // A template repeated on a later page: the first one counts.
      for (final t in (j['templates'] as List).whereType<Map<String, dynamic>>()) {
        if (ids.add('${t['id']}')) templates.add(t);
      }
      final link = j['next'];
      next = link is String && link.isNotEmpty ? Uri.parse(next).resolve(link).toString() : null;
    }
    return jsonEncode({...first!, 'templates': templates}..remove('next'));
  }

  static StoreCatalog? _parse(String raw) {
    try {
      final j = jsonDecode(raw);
      return j is Map<String, dynamic> ? StoreCatalog.fromJson(j) : null;
    } catch (_) {
      return null;
    }
  }
}

/// Store card pictures kept on disk, so the Marketplace looks complete offline.
/// Files per template version (card picture + Preview pages): a new version (new
/// previews) downloads again and replaces the old version's pictures.
class StoreThumbnailCache {
  static const _timeout = Duration(seconds: 8);
  static final _safeId = RegExp(r'^[a-z0-9]+(-[a-z0-9]+)*$');

  final http.Client _client;
  final Future<Directory> Function() _baseDir;

  StoreThumbnailCache({http.Client? client, Future<Directory> Function()? baseDir})
      : _client = client ?? http.Client(),
        _baseDir = baseDir ?? getApplicationSupportDirectory;

  /// [t]'s picture file — [page] 0: the card thumbnail, 1…: `images[page - 1]` —
  /// downloaded and saved first when needed. The screen shows it with Image.file,
  /// so decoded pictures live in Flutter's size-limited image cache, not in memory
  /// for as long as the screen is open. Null when there is none, or it isn't saved
  /// and can't be downloaded (offline).
  Future<File?> file(StoreTemplate t, {int page = 0}) async {
    final url = page == 0 ? t.thumbnail : (page <= t.images.length ? t.images[page - 1] : null);
    // The id becomes a file name: only the marketplace's id format.
    if (url == null || !_safeId.hasMatch(t.id)) return null;
    try {
      final dir = Directory(p.join((await _baseDir()).path, 'store_thumbnails'));
      final file = File(p.join(dir.path, '${t.id}-v${t.version}${page == 0 ? '' : '-p$page'}.img'));
      if (await file.exists()) return file;
      final res = await _client.get(Uri.parse(url)).timeout(_timeout);
      if (res.statusCode != 200 || res.bodyBytes.isEmpty) return null;
      await dir.create(recursive: true);
      // A new version's card picture: remove the other versions' pictures of this
      // template (this version's pages stay). Only then, not for every page.
      if (page == 0) {
        final mine = RegExp('^${RegExp.escape(t.id)}-v(\\d+)(-p\\d+)?\\.img\$');
        await for (final f in dir.list()) {
          final m = f is File ? mine.firstMatch(p.basename(f.path)) : null;
          if (m != null && m.group(1) != '${t.version}') await f.delete();
        }
      }
      final tmp = File('${file.path}.tmp');
      await tmp.writeAsBytes(res.bodyBytes, flush: true);
      return await tmp.rename(file.path);
    } catch (_) {
      return null;
    }
  }
}

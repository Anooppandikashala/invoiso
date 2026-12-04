import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:invoiso/services/licensing/template_catalog.dart';

final _body = jsonEncode({
  'version': 1,
  'contact': {'email': 'shop@example.com'},
  'templates': [
    {'id': 'teal', 'name': 'Teal', 'free': true, 'featured': false, 'status': 'available'},
    {'id': 'gst', 'name': 'GST Tax Invoice', 'free': false, 'featured': true, 'status': 'available', 'price': {'INR': 499, 'USD': 9}},
  ],
});

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('parses contact, prices and puts featured first', () async {
    final c = await TemplateCatalogService(client: MockClient((_) async => http.Response(_body, 200))).refresh();
    expect(c!.contactEmail, 'shop@example.com');
    expect(c.templates.map((t) => t.id), ['gst', 'teal']);
    expect(c.templates.first.priceLabel(), '₹499 · \$9');
    expect(c.templates.last.priceLabel(), '');
    expect(c.nameOf('gst'), 'GST Tax Invoice');
    expect(c.nameOf('unknown'), 'unknown');
  });

  test('MRP and season offer: offer price through the last day, then the regular price', () {
    final t = StoreTemplate.fromJson({
      'id': 'gst', 'name': 'GST', 'free': false, 'price': {'INR': 799, 'USD': 12}, 'mrp': {'INR': 999, 'USD': 15},
      'offer': {'price': {'INR': 499, 'USD': 7}, 'until': '2026-12-31'},
    });
    final lastDay = DateTime.utc(2026, 12, 31, 23, 59);
    expect(t.offerRunning(lastDay), isTrue);
    expect(t.priceLabel(lastDay), '₹499 · \$7');
    expect(t.crossedPriceLabel(lastDay), 'MRP ₹999 · \$15');
    final after = DateTime.utc(2027, 1, 1);
    expect(t.offerRunning(after), isFalse);
    expect(t.priceLabel(after), '₹799 · \$12');
    expect(t.crossedPriceLabel(after), 'MRP ₹999 · \$15');
    // No MRP: the regular price is crossed out only during the offer.
    final noMrp = StoreTemplate.fromJson({
      'id': 'x', 'free': false, 'price': {'INR': 799, 'USD': 12},
      'offer': {'price': {'INR': 499, 'USD': 7}, 'until': '2026-12-31'},
    });
    expect(noMrp.crossedPriceLabel(lastDay), '₹799 · \$12');
    expect(noMrp.crossedPriceLabel(after), '');
    // Broken offer → plain price.
    final plain = StoreTemplate.fromJson({'id': 'y', 'free': false, 'price': {'INR': 799, 'USD': 12}, 'offer': {'until': 'soon'}});
    expect(plain.priceLabel(), '₹799 · \$12');
    expect(plain.crossedPriceLabel(), '');
  });

  test('offline or bad reply falls back to the last good copy', () async {
    await TemplateCatalogService(client: MockClient((_) async => http.Response(_body, 200))).refresh();
    final offline = TemplateCatalogService(client: MockClient((_) async => throw Exception('offline')));
    expect((await offline.refresh())!.templates.length, 2);
    final broken = TemplateCatalogService(client: MockClient((_) async => http.Response('<html>', 200)));
    expect((await broken.refresh())!.templates.length, 2);
  });

  test('reads the template version; says when a refresh fell back to the saved copy', () async {
    final online = TemplateCatalogService(client: MockClient((_) async => http.Response(
        jsonEncode({'templates': [{
          'id': 'harbor', 'name': 'Harbor', 'version': 6, 'category': 'Business',
          'images': ['https://x/p1.webp', 'https://x/p2.webp'], 'samplePdf': 'https://x/sample.pdf',
          'rating': {'average': 4.5, 'count': 2}, 'downloads': 37,
        }]}), 200)));
    final harbor = (await online.refresh())!.templates.single;
    expect(harbor.version, 6);
    expect(harbor.category, 'Business');
    expect(harbor.images, ['https://x/p1.webp', 'https://x/p2.webp']);
    expect(harbor.samplePdf, 'https://x/sample.pdf');
    expect(harbor.ratingAverage, 4.5);
    expect(harbor.ratingCount, 2);
    expect(harbor.downloads, 37);
    // All optional: an older catalogue still parses.
    final plain = StoreTemplate.fromJson({'id': 'x'});
    expect([plain.images, plain.samplePdf, plain.ratingAverage, plain.ratingCount, plain.downloads], [[], null, null, 0, 0]);
    expect(online.lastRefreshFailed, isFalse);
    final offline = TemplateCatalogService(client: MockClient((_) async => throw Exception('offline')));
    expect((await offline.refresh())!.templates.single.version, 6); // saved copy
    expect(offline.lastRefreshFailed, isTrue);
  });

  group('store pictures on disk', () {
    late Directory dir;
    var calls = 0;
    var online = true;
    StoreThumbnailCache cache() => StoreThumbnailCache(
        baseDir: () async => dir,
        client: MockClient((_) async {
          calls++;
          if (!online) throw Exception('offline');
          return http.Response.bytes([1, 2, 3], 200);
        }));
    StoreTemplate t(int v, {String id = 'harbor'}) => StoreTemplate(
        id: id,
        name: 'Harbor',
        version: v,
        thumbnail: 'https://example.com/$id/thumb.png',
        images: ['https://example.com/$id/page1.webp', 'https://example.com/$id/page2.webp']);

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('store_thumbs');
      calls = 0;
      online = true;
    });
    tearDown(() => dir.delete(recursive: true));

    test('downloaded once, then shown offline from disk', () async {
      expect(await (await cache().file(t(6)))!.readAsBytes(), [1, 2, 3]);
      online = false;
      expect(await (await cache().file(t(6)))!.readAsBytes(), [1, 2, 3]);
      expect(calls, 1);
    });

    test('a new template version downloads again and replaces the old pictures; its own pages stay', () async {
      await cache().file(t(6));
      await cache().file(t(6), page: 2);
      await cache().file(t(6, id: 'harbor-two')); // other template with a similar id: kept
      await cache().file(t(7));
      await cache().file(t(7), page: 1);
      await cache().file(t(7), page: 2);
      final names = Directory('${dir.path}/store_thumbnails').listSync().map((f) => f.uri.pathSegments.last).toSet();
      expect(names, {'harbor-v7.img', 'harbor-v7-p1.img', 'harbor-v7-p2.img', 'harbor-two-v6.img'});
      expect(await cache().file(t(7), page: 3), isNull); // no such page
    });

    test('offline and never saved → null (the card shows an icon)', () async {
      online = false;
      expect(await cache().file(t(6)), isNull);
      expect(await cache().file(t(6, id: '../evil')), isNull); // never a file path outside the cache
    });
  });

  group('pages through next', () {
    const base = 'https://marketplace.invoiso.co.in';
    String page(List<String> ids, [String? next]) => jsonEncode({
          'version': 1,
          'contact': {'email': 'a@b.c'},
          'templates': [for (final id in ids) {'id': id, 'name': id}],
          if (next != null) 'next': next,
        });

    test('follows next links (absolute and relative) and merges every page', () async {
      final service = TemplateCatalogService(client: MockClient((r) async => http.Response(switch (r.url.path) {
            '/catalog.json' => page(['a', 'b'], '$base/catalog/2.json'),
            '/catalog/2.json' => page(['c', 'a'], '3.json'), // 'a' again: first one kept
            '/catalog/3.json' => page(['d']),
            _ => 'missing',
          }, r.url.path.startsWith('/catalog') ? 200 : 404)));
      final catalog = (await service.refresh())!;
      expect(catalog.templates.map((t) => t.id), ['a', 'b', 'c', 'd']);
      expect(catalog.contactEmail, 'a@b.c');
      expect((await service.cached())!.templates.length, 4); // the merged list is saved
      expect(service.lastRefreshFailed, isFalse);
    });

    test('a failing page, a link to another site or a loop keeps the saved list', () async {
      await TemplateCatalogService(client: MockClient((_) async => http.Response(page(['saved']), 200))).refresh();
      for (final second in [
        (String p) => p == '/catalog.json' ? http.Response(page(['a'], '/catalog/2.json'), 200) : http.Response('', 503),
        (String p) => http.Response(page(['a'], 'https://evil.example/catalog.json'), 200),
        (String p) => http.Response(page(['a'], '$base/catalog.json'), 200), // points back to itself
      ]) {
        final service = TemplateCatalogService(client: MockClient((r) async => second(r.url.path)));
        expect((await service.refresh())!.templates.single.id, 'saved');
        expect(service.lastRefreshFailed, isTrue);
      }
    });
  });

  test('never fetched and offline → null', () async {
    final offline = TemplateCatalogService(client: MockClient((_) async => http.Response('', 503)));
    expect(await offline.refresh(), isNull);
    expect(await offline.cached(), isNull);
  });
}

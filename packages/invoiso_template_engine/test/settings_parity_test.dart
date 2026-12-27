import 'dart:convert';
import 'dart:typed_data';

import 'package:invoiso_template_engine/invoiso_template_engine.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:test/test.dart';

Future<String> _raw(Map<String, dynamic> document, Map<String, dynamic> data,
    TemplateOptions options, {TemplateAssets assets = const TemplateAssets()}) async {
  final pdf = pw.Document(compress: false)
    ..addPage(buildBlockLayoutPage(
        document: document, data: data, options: options, assets: assets));
  return latin1.decode(await pdf.save());
}

String _words(String raw) =>
    RegExp(r'\[\((.*?)\)\]TJ').allMatches(raw).map((m) => m.group(1)).join(' ');

void main() {
  final data = {
    'company': {'name': 'Sample Co'},
    'invoice': {'date': '2026-11-21T14:05:00.000', 'status': 'declined'},
    'items': [
      {'name': 'Bolt', 'qty': 1},
    ],
    'totals': {'total': 10},
  };

  test('text-size settings: roles use section sizes, others the overall size',
      () async {
    final raw = await _raw({
      'engine': 2,
      'layout': [
        {'type': 'text', 'role': 'companyName', 'size': 10, 'value': 'A'},
        {'type': 'text', 'size': 10, 'value': 'B'},
        {
          'type': 'table',
          'size': 9,
          'columns': [
            {'id': 'n', 'label': 'Item', 'value': '{{row.name}}'},
          ],
          'footerRows': [
            {'cells': {'n': 'Total'}},
          ],
        },
      ],
    }, data, const TemplateOptions(
        fontScale: 1.5,
        companyNameScale: 2,
        tableHeaderScale: 3,
        tableItemsScale: 1.2,
        totalsScale: 0.5));
    expect(raw, contains(' 20 Tf')); // company name 10 × 2
    expect(raw, contains(' 15 Tf')); // plain text 10 × 1.5
    expect(raw, contains(' 27 Tf')); // table header 9 × 3
    expect(raw, contains(' 10.8 Tf')); // table rows 9 × 1.2
    expect(raw, contains(' 4.5 Tf')); // totals rows 9 × 0.5
  });

  test('v1 header block uses company-name and title sizes', () async {
    final raw = await _raw({
      'layout': [
        {
          'type': 'header',
          'left': {'companyName': '{{company.name}}'},
          'right': {'title': 'INVOICE'},
        },
      ],
    }, data, const TemplateOptions(companyNameScale: 2, docTitleScale: 3));
    expect(raw, contains(' 34 Tf')); // 17 × 2
    expect(raw, contains(' 48 Tf')); // 16 × 3
  });

  test('"show time" off prints the date only', () async {
    final doc = {
      'engine': 2,
      'layout': [
        {'type': 'text', 'value': 'D {{invoice.datetime}}'},
      ],
    };
    expect(_words(await _raw(doc, data, const TemplateOptions())),
        contains('D 21/11/2026 14:05'));
    final off = _words(await _raw(doc, data, const TemplateOptions(showTime: false)));
    expect(off, contains('D 21/11/2026'));
    expect(off, isNot(contains('14:05')));
  });

  test('declined quotations get the DECLINED stamp; watermark draws', () async {
    final raw = await _raw({
      'layout': [
        {'type': 'text', 'content': 'Body'},
      ],
    }, data, const TemplateOptions(watermarkFullPage: true),
        assets: TemplateAssets(watermark: _png1x1));
    expect(_words(raw), contains('DECLINED'));
    expect(raw, matches(RegExp(r'/Subtype\s*/Image')));
  });

  test('items-table watermark also draws in goods / services tables', () async {
    Future<String> table(String source) => _raw({
          'engine': 2,
          'layout': [
            {
              'type': 'table',
              'source': source,
              'columns': [
                {'id': 'n', 'label': 'Item', 'value': '{{row.name}}'},
              ],
            },
          ],
        }, {
          ...data,
          'goods': data['items'],
          'taxSummary': data['items'],
        }, const TemplateOptions(watermarkFullPage: false),
            assets: TemplateAssets(watermark: _png1x1));
    final image = RegExp(r'/Subtype\s*/Image');
    expect(await table('goods'), matches(image));
    expect(await table('taxSummary'), isNot(matches(image)));
  });

  test('overlay text (licence watermark) is drawn on every page', () async {
    final document = {
      'engine': 2,
      'layout': [
        {
          'type': 'table',
          'columns': [
            {'id': 'n', 'label': 'Item', 'value': '{{row.name}}'},
          ],
        },
      ],
    };
    final long = {
      ...data,
      'invoice': {'date': '2026-11-21T14:05:00.000'},
      'items': [for (var i = 0; i < 120; i++) {'name': 'Item $i', 'qty': 1}],
    };
    final none = await _raw(document, long, const TemplateOptions());
    expect(_words(none), isNot(contains('PREVIEW')));

    final pdf = pw.Document(compress: false)
      ..addPage(buildBlockLayoutPage(
          document: document,
          data: long,
          options: const TemplateOptions(overlayText: 'PREVIEW')));
    final raw = latin1.decode(await pdf.save());
    final pages = RegExp(r'/Type\s*/Page\b').allMatches(raw).length;
    expect(pages, greaterThan(1));
    expect(RegExp(r'\(PREVIEW\)').allMatches(raw).length, pages);
  });

  test('signature block align (v2) wins over the Signature position setting',
      () async {
    Future<String> x(int engine, String? align, String setting) async {
      final raw = await _raw({
        'engine': engine,
        'layout': [
          {'type': 'signature', if (align != null) 'align': align},
        ],
      }, data, TemplateOptions(signaturePosition: setting),
          assets: TemplateAssets(signature: _png1x1));
      // Image x inside the signature column (label is wider than the image).
      return RegExp(r'50 0 0 50 ([\d.]+) [\d.]+ cm\s*/I\d+ Do').firstMatch(raw)!.group(1)!;
    }

    expect(await x(2, 'right', 'left'), '29.373');
    expect(await x(2, 'center', 'right'), '14.6865');
    expect(await x(2, null, 'right'), '29.373'); // no align → setting
    expect(await x(2, null, 'left'), '0');
    expect(await x(1, 'right', 'left'), '0'); // v1 keeps the setting
  });

  test('qr title / caption and signature label sizes: fixed defaults, block can set them', () async {
    Future<Iterable<String>> sizes(Map<String, dynamic> qr, Map<String, dynamic> signature) async {
      final raw = await _raw({
        'engine': 2,
        'layout': [
          {'type': 'qr', 'title': 'Pay', 'caption': 'sample@upi', ...qr},
          {'type': 'signature', ...signature},
        ],
      }, {...data, 'payment': {'upiPayload': 'upi://pay?pa=sample@upi'}}, const TemplateOptions(),
          assets: TemplateAssets(signature: _png1x1));
      return RegExp(r'/F\d+ ([\d.]+) Tf').allMatches(raw).map((m) => m.group(1)!);
    }

    expect(await sizes({}, {}), containsAllInOrder(['10', '7.5', '8.5']));
    expect(await sizes({'titleSize': 8, 'captionSize': 6}, {'labelSize': 6.6}), containsAllInOrder(['8', '6', '6.6']));
  });

  test('a logo image block never shows the signature when there is no logo',
      () async {
    final raw = await _raw({
      'engine': 2,
      'layout': [
        {'type': 'image', 'source': 'logo'},
        {'type': 'text', 'value': 'Body'},
      ],
    }, data, const TemplateOptions(),
        assets: TemplateAssets(signature: _png1x1));
    expect(raw, isNot(matches(RegExp(r'/Subtype\s*/Image'))));
  });

  test('margins setting: preset replaces the layout margin, letterhead space adds to the top', () {
    const doc = {'engine': 2, 'page': {'size': 'a4', 'margin': 24}, 'layout': []};
    pw.EdgeInsets marginOf(TemplateOptions o) => buildBlockLayoutPage(
            document: doc, data: const {}, options: o, assets: const TemplateAssets())
        .margin! as pw.EdgeInsets;
    final own = marginOf(const TemplateOptions());
    expect(own.left, closeTo(24 * PdfPageFormat.mm, 0.01)); // layout margin, in mm
    final preset = marginOf(const TemplateOptions(pageMarginOverride: 20));
    expect([preset.left, preset.top, preset.right, preset.bottom], [20, 20, 20, 20]);
    final letterhead = marginOf(const TemplateOptions(pageMarginOverride: 20, extraTopMargin: 100));
    expect([letterhead.top, letterhead.bottom], [120, 20]);
    final ownPlusTop = marginOf(const TemplateOptions(extraTopMargin: 50));
    expect(ownPlusTop.top, closeTo(24 * PdfPageFormat.mm + 50, 0.01));
  });
}

// 1×1 transparent PNG.
final _png1x1 = Uint8List.fromList(base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNkYAAAAAYAAjCB0C8AAAAASUVORK5CYII='));

import 'dart:convert';

import 'package:invoiso_template_engine/invoiso_template_engine.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:test/test.dart';

Future<({String text, int pages})> _render(Map<String, dynamic> document,
    {int items = 1}) async {
  final pdf = pw.Document(compress: false)
    ..addPage(buildBlockLayoutPage(
      document: document,
      data: {
        'company': {'name': 'Sample Co', 'gstin': '00AAAAA0000A0Z0'},
        'items': [
          for (var i = 0; i < items; i++) {'name': 'Item', 'qty': 1, 'amount': 10},
        ],
      },
      options: const TemplateOptions(currencySymbol: 'Rs'),
    ));
  final raw = latin1.decode(await pdf.save());
  final words = RegExp(r'\[\((.*?)\)\]TJ').allMatches(raw).map((m) => m.group(1));
  return (text: words.join(' '), pages: pdf.document.pdfPageList.pages.length);
}

void main() {
  test('box, row, column and styled text render', () async {
    final r = await _render({
      'engine': 2,
      'gap': 0,
      'styles': {
        'h': {'size': 14, 'bold': true},
      },
      'layout': [
        {
          'type': 'row',
          'border': 0.8,
          'children': [
            {
              'type': 'box',
              'width': '60%',
              'padding': 4,
              'child': {
                'type': 'column',
                'children': [
                  {'type': 'text', 'style': 'h', 'value': '{{company.name}}'},
                  {'type': 'text', 'uppercase': true, 'value': 'gstin {{company.gstin}}'},
                ],
              },
            },
            {
              'type': 'box',
              'border': {'width': 1, 'top': true, 'bottom': true},
              'background': '#F3F4F6',
              'radius': 4,
              'child': {'type': 'text', 'italic': true, 'value': 'Right cell'},
            },
          ],
        },
        {'type': 'divider', 'thickness': 2, 'color': '#FF0000'},
      ],
    });
    expect(r.text, contains('Sample Co'));
    expect(r.text, contains('GSTIN 00AAAAA0000A0Z0'));
    expect(r.text, contains('Right cell'));
  });

  test('pageHeader / pageFooter repeat with page numbers; frame draws', () async {
    final r = await _render({
      'engine': 2,
      'page': {
        'size': 'a4',
        'frame': {'width': 1, 'color': '#000000'},
      },
      'pageHeader': [
        {'type': 'text', 'value': 'HDR {{company.name}}'},
      ],
      'pageFooter': [
        {'type': 'pageNumber', 'value': 'Sheet {{page}}/{{pages}}'},
      ],
      'layout': [
        {'type': 'table'},
      ],
    }, items: 120);
    expect(r.pages, greaterThan(1));
    expect(RegExp('HDR Sample Co').allMatches(r.text).length, r.pages);
    expect(r.text, contains('Sheet 1/${r.pages}'));
    expect(r.text, contains('Sheet ${r.pages}/${r.pages}'));
  });

  test('frame fill paints a band at the paper edge, thinner on narrow margins',
      () async {
    Future<String> raw(Map<String, dynamic> frame, {double? margin, double letterhead = 0}) async {
      final pdf = pw.Document(compress: false)
        ..addPage(buildBlockLayoutPage(
          document: {
            'engine': 2,
            'page': {'size': 'a4', 'margin': 8, 'frame': frame},
            'layout': [
              {'type': 'text', 'value': 'Hi'},
            ],
          },
          data: const {},
          options: TemplateOptions(pageMarginOverride: margin, extraTopMargin: letterhead),
        ));
      return latin1.decode(await pdf.save());
    }

    const navy = '0.06275 0.12549 0.18824 rg f';
    final band = await raw({'width': 10, 'color': '#102030', 'fill': true});
    expect(band, contains(navy));
    expect(band, contains('1 0 0 1 10 10 cm')); // white sheet starts 10pt in
    // Narrow 5 mm margin (14.17pt): band capped at 60% of it.
    final narrow = await raw({'width': 10, 'color': '#102030', 'fill': true},
        margin: 5 * 72 / 25.4);
    expect(narrow, contains('1 0 0 1 8.50394 8.50394 cm'));
    // Letterhead space: no band on the top edge (sheet runs to the paper top).
    final letterhead = await raw({'width': 10, 'color': '#102030', 'fill': true}, letterhead: 60);
    expect(letterhead, contains('0 0 575.27559 831.88976 re'));
    // Without fill: the old thin line, no band.
    expect(await raw({'width': 10, 'color': '#102030'}), isNot(contains(navy)));
  });

  test('box bleed top grows to the paper edge, not with letterhead space',
      () async {
    Future<String> raw(TemplateOptions options) async {
      final pdf = pw.Document(compress: false)
        ..addPage(buildBlockLayoutPage(
          document: {
            'engine': 2,
            'page': {'size': 'a4', 'margin': 8},
            'layout': [
              {'type': 'box', 'bleed': 'top', 'background': '#102030', 'padding': 6,
               'width': 100, 'child': {'type': 'text', 'value': 'Tab'}},
            ],
          },
          data: const {},
          options: options,
        ));
      return latin1.decode(await pdf.save());
    }

    // Box (text 10.98 + padding 12 = 22.98) + the whole top margin.
    final own = await raw(const TemplateOptions());
    expect(own, contains('0 0 100 45.65917 re')); // + 8 mm
    expect(own, contains('1 0 0 1 22.67717 796.2306 cm')); // top at 841.89
    expect(await raw(const TemplateOptions(pageMarginOverride: 20)),
        contains('0 0 100 42.982 re'));
    expect(await raw(const TemplateOptions(extraTopMargin: 60)),
        contains('0 0 100 22.982 re'));
  });

  test('without "engine": 2 the old meanings stay (row stacks, box = note)',
      () async {
    final r = await _render({
      'layout': [
        {
          'type': 'row',
          'children': [
            {'type': 'text', 'content': 'First'},
            {'type': 'text', 'content': 'Second'},
          ],
        },
        {'type': 'box', 'title': 'Terms', 'content': 'Old note box'},
      ],
    });
    expect(r.text, contains('First'));
    expect(r.text, contains('Second'));
    expect(r.text, contains('TERMS'));
    expect(r.text, contains('Old note box'));
  });
}

import 'dart:convert';

import 'package:invoiso_template_engine/invoiso_template_engine.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:test/test.dart';

Map<String, dynamic> _data({bool interState = false, String upi = ''}) => {
      'invoice': {'isInterState': interState},
      'items': [
        {'slNo': 1, 'name': 'Bolt', 'description': 'M8 zinc', 'typeTag': 'product', 'qty': 2, 'amount': 1200},
        {'slNo': 2, 'name': 'Nut', 'description': '', 'typeTag': 'product', 'qty': 3, 'amount': 300},
      ],
      'taxSummary': [
        {'hsn': '7318', 'taxable': 1500, 'cgstRate': 9, 'cgst': 135, 'sgstRate': 9, 'sgst': 135, 'igstRate': 18, 'igst': 270, 'totalTax': 270},
      ],
      'charges': [
        {'label': 'Freight', 'amount': 50},
        {'label': 'Packing', 'amount': 20},
      ],
      'totals': {'taxable': 1500, 'tax': 270, 'totalQty': 5, 'previousBalanceDue': 0},
      'payment': {'upiPayload': upi},
    };

Future<({String text, String raw})> _render(List<Map<String, dynamic>> layout,
    Map<String, dynamic> data,
    {TemplateOptions options =
        const TemplateOptions(currencySymbol: 'Rs', amountSeparator: 'international', showDescription: true)}) async {
  final pdf = pw.Document(compress: false)
    ..addPage(buildBlockLayoutPage(
        document: {'engine': 2, 'layout': layout}, data: data, options: options));
  final raw = latin1.decode(await pdf.save());
  final words = RegExp(r'\[\((.*?)\)\]TJ').allMatches(raw).map((m) => m.group(1));
  return (text: words.join(' '), raw: raw);
}

Map<String, dynamic> _taxTable() => {
      'type': 'table',
      'source': 'taxSummary',
      'border': 'grid',
      'header': {'background': '#E5E7EB', 'color': '#111111'},
      'columns': [
        {'id': 'hsn', 'label': 'HSN', 'value': '{{row.hsn}}'},
        {'id': 'tv', 'label': 'Taxable', 'value': '{{row.taxable|number}}'},
        {'if': '!invoice.isInterState', 'id': 'cg', 'label': 'CGST', 'value': '{{row.cgstRate|percent}} {{row.cgst|money}}'},
        {'if': 'invoice.isInterState', 'id': 'ig', 'label': 'IGST', 'value': '{{row.igstRate|percent}} {{row.igst|money}}'},
      ],
      'footerRows': [
        {'bold': true, 'cells': {'hsn': 'Total', 'tv': '{{totals.taxable|number}}'}},
        {'if': 'totals.previousBalanceDue', 'cells': {'hsn': 'Previous balance'}},
      ],
    };

void main() {
  test('table over taxSummary with filters, footer rows and conditional columns',
      () async {
    final intra = await _render([_taxTable()], _data());
    expect(intra.text, contains('7318 1,500.00 9% Rs 135.00'));
    expect(intra.text, contains('Total 1,500.00'));
    expect(intra.text, isNot(contains('IGST')));
    expect(intra.text, isNot(contains('Previous balance')));

    final inter = await _render([_taxTable()], _data(interState: true));
    expect(inter.text, contains('18% Rs 270.00'));
    expect(inter.text, isNot(contains('CGST')));
  });

  test('items table: multi-line cells, display name, description setting',
      () async {
    final table = {
      'type': 'table',
      'columns': [
        {'id': 'd', 'label': 'Item', 'cell': [
          {'value': '{{row.displayName}}'},
          {'value': '{{row.description}}', 'italic': true},
          {'value': '{{row.typeTag|capitalize}}'},
        ]},
        {'id': 'q', 'label': 'Qty', 'value': '{{row.qty|qty}}'},
      ],
      'footerRows': [
        {'cells': {'d': 'Total', 'q': '{{totals.totalQty|qty}}'}},
      ],
    };
    final shown = await _render([table], _data());
    expect(shown.text, contains('Bolt M8 zinc Product'));
    expect(shown.text, contains('Total 5'));

    final hidden = await _render([table], _data(),
        options: const TemplateOptions(showDescription: false));
    expect(hidden.text, isNot(contains('M8 zinc')));
  });

  test('if block, if on any block, and repeat', () async {
    final r = await _render([
      {'type': 'if', 'when': 'invoice.isInterState',
       'then': {'type': 'text', 'value': 'INTER'},
       'else': {'type': 'text', 'value': 'INTRA'}},
      {'type': 'text', 'if': 'totals.previousBalanceDue', 'value': 'HIDDEN'},
      {'type': 'repeat', 'source': 'charges',
       'child': {'type': 'text', 'value': 'C {{row.label}} {{row.amount|money}}'}},
    ], _data());
    expect(r.text, contains('INTRA'));
    expect(r.text, isNot(contains('INTER ')));
    expect(r.text, isNot(contains('HIDDEN')));
    expect(r.text, contains('C Freight Rs 50.00'));
    expect(r.text, contains('C Packing Rs 20.00'));
  });

  test('footer rows can repeat over a list (charges); none when it is empty', () async {
    final layout = [
      {
        'type': 'table',
        'columns': [
          {'id': 'desc', 'label': 'Item', 'value': '{{row.name}}'},
          {'id': 'amt', 'label': 'Amount', 'value': '{{row.amount|number}}'},
        ],
        'footerRows': [
          {'repeat': 'chargesTaxed', 'cells': {'desc': '{{row.label}} ({{row.hsn}})', 'amt': '{{row.amount|number}}'}},
          {'cells': {'desc': 'TAX ROW', 'amt': '{{totals.tax|number}}'}},
          {'repeat': 'chargesUntaxed', 'cells': {'desc': '{{row.label}}', 'amt': '{{row.amount|number}}'}},
          {'cells': {'desc': 'Total', 'amt': '{{row.name}}'}},
        ],
      },
    ];
    final data = {
      ..._data(),
      'chargesTaxed': [
        {'label': 'Freight', 'amount': 350, 'hsn': '9965'},
      ],
      'chargesUntaxed': [
        {'label': 'Packing', 'amount': 120},
        {'label': 'Courier', 'amount': 80},
      ],
    };
    final r = await _render(layout, data);
    // Order: taxed charge, tax row, untaxed charges, total.
    final text = r.text;
    expect(text.indexOf('Freight (9965)'), lessThan(text.indexOf('TAX ROW')));
    expect(text.indexOf('TAX ROW'), lessThan(text.indexOf('Packing')));
    expect(text.indexOf('Courier'), lessThan(text.indexOf('Total')));
    expect(text, contains('350.00'));
    // {{row.x}} is cleared after the repeated rows (no leaked charge data).
    expect(text, isNot(contains('Total Courier')));

    final none = await _render(layout, {..._data(), 'chargesTaxed': [], 'chargesUntaxed': []});
    expect(none.text, isNot(contains('Freight')));
    expect(none.text, contains('TAX ROW'));
  });

  test('qr draws only when there is a UPI payload or payment QR image', () async {
    final layout = [
      {'type': 'qr', 'title': 'Pay via UPI'},
      {'type': 'text', 'value': 'END'},
    ];
    final none = await _render(layout, _data());
    expect(none.text, isNot(contains('Pay via UPI')));

    final upi = await _render(layout, _data(upi: 'upi://pay?pa=sample@upi&am=10.00'));
    expect(upi.text, contains('Pay via UPI'));
    expect(upi.raw.length, greaterThan(none.raw.length));
    // No caption under the QR, so the built-in Courier font is never pulled in.
    expect(upi.raw, isNot(contains('/Courier')));
  });

  test('grid: one cell per item, bold label parts, odd cell blank or spanning',
      () async {
    final data = {
      'invoice': {
        'headerFields': [
          {'label': 'Invoice No.', 'value': 'INV-1'},
          {'label': 'Dated', 'value': '21/11/2026'},
          {'label': 'Due Date', 'value': '06/12/2026'},
        ],
      },
    };
    Map<String, dynamic> grid(bool span) => {
          'type': 'grid',
          'source': 'invoice.headerFields',
          'columns': 2,
          'border': 0.8,
          'spanLast': span,
          'cell': {'type': 'text', 'value': '**{{row.label}}:** {{row.value}}'},
        };
    for (final span in [false, true]) {
      final r = await _render([grid(span)], data);
      expect(r.text, contains('Invoice No.: INV-1'));
      expect(r.text, contains('Dated: 21/11/2026'));
      expect(r.text, contains('Due Date: 06/12/2026'));
      expect(r.raw, isNot(contains('**')));
    }
  });

  test('table header repeat follows the user setting; template can override',
      () async {
    final data = {
      'items': [
        for (var i = 0; i < 120; i++) {'name': 'Item $i', 'qty': 1},
      ],
    };
    Future<({int headers, int pages})> render(
        {bool? repeat, bool setting = false, bool v1 = false,
        bool detail = false}) async {
      final table = v1
          ? {
              'type': 'table',
              'columns': [
                {'key': 'item', 'label': 'COLHEAD'},
              ],
            }
          : {
              'type': 'table',
              if (repeat != null) 'repeatHeader': repeat,
              'columns': [
                {'id': 'n', 'label': 'COLHEAD', 'value': '{{row.name}}'},
              ],
              if (detail) 'detailRow': {'value': 'note {{row.name}}'},
            };
      final pdf = pw.Document(compress: false)
        ..addPage(buildBlockLayoutPage(
            document: {
              if (!v1) 'engine': 2,
              'layout': [table],
            },
            data: data,
            options: TemplateOptions(repeatTableHeader: setting)));
      final raw = latin1.decode(await pdf.save());
      return (
        headers: RegExp(r'\(COLHEAD\)').allMatches(raw).length,
        pages: pdf.document.pdfPageList.pages.length,
      );
    }

    final off = await render();
    expect(off.pages, greaterThan(1));
    expect(off.headers, 1); // setting off (default) → first page only
    final on = await render(setting: true);
    expect(on.headers, on.pages); // setting on → every page
    expect((await render(setting: true, repeat: false)).headers, 1);
    final forced = await render(repeat: true);
    expect(forced.headers, forced.pages);
    // Description-on-new-line mode (row-by-row) still repeats / doesn't.
    final detailOn = await render(setting: true, detail: true);
    expect(detailOn.pages, greaterThan(1));
    expect(detailOn.headers, detailOn.pages);
    expect((await render(detail: true)).headers, 1);
    final v1On = await render(setting: true, v1: true);
    expect(v1On.headers, v1On.pages); // old-style tables follow it too
  });

  test('table heading never sits alone at a page bottom (plain + detail-row tables)', () async {
    final data = {
      ..._data(),
      'items': [for (var i = 0; i < 3; i++) {'name': 'Row$i', 'qty': 1}],
    };
    for (final detail in [false, true]) {
      // Push the table down point by point: at some height only the heading
      // would fit on page 1.
      for (var gap = 640; gap <= 820; gap += 2) {
        final r = await _render([
          {'type': 'spacer', 'height': 400}, // spacers stop at 400 pt
          {'type': 'spacer', 'height': gap - 400},
          {
            'type': 'table',
            'columns': [
              {'id': 'n', 'label': 'COLHEAD', 'value': '{{row.name}}'},
            ],
            if (detail) 'detailRow': {'value': 'note {{row.name}}'},
          },
        ], data);
        final streams = r.raw.split('endstream');
        final withHead = streams.where((p) => p.contains('(COLHEAD)')).toList();
        expect(withHead, hasLength(1), reason: 'gap $gap detail $detail');
        expect(withHead.single, contains('(Row0)'),
            reason: 'gap $gap detail $detail: heading without its first row');
      }
    }
  });

  test('headerGroups: one label over its columns; hidden columns drop out; minRows pads', () async {
    Map<String, dynamic> table({int minRows = 0}) => {
          'type': 'table',
          'border': 'grid',
          'minRows': minRows,
          'headerGroups': [
            {'label': 'CGST', 'columns': ['cr', 'ca']},
            {'label': 'IGST', 'columns': ['ir', 'ia']},
          ],
          'columns': [
            {'id': 'n', 'label': 'Item', 'value': '{{row.name}}', 'width': '40%'},
            {'id': 'cr', 'if': '!invoice.isInterState', 'label': 'Rate', 'value': '9%', 'width': '15%'},
            {'id': 'ca', 'if': '!invoice.isInterState', 'label': 'Amt', 'value': '{{row.amount|number}}', 'width': '15%'},
            {'id': 'ir', 'if': 'invoice.isInterState', 'label': 'Rate', 'value': '18%', 'width': '15%'},
            {'id': 'ia', 'if': 'invoice.isInterState', 'label': 'Amt', 'value': '{{row.amount|number}}', 'width': '15%'},
          ],
        };
    final intra = await _render([table()], _data());
    expect(intra.text, contains('Item CGST Rate Amt Bolt 9% 1,200.00 Nut 9% 300.00'));
    expect(intra.text, isNot(contains('IGST')));
    final inter = await _render([table()], _data(interState: true));
    expect(inter.text, contains('Item IGST Rate Amt Bolt 18%'));
    expect(inter.text, isNot(contains('CGST')));

    // Blank rows have height: 60 of them run onto a second page.
    int pages(String raw) => RegExp(r'/Type\s*/Page\b').allMatches(raw).length;
    expect(pages(intra.raw), 1);
    expect(pages((await _render([table(minRows: 60)], _data())).raw), 2);
    expect(pages((await _render([table(minRows: 2)], _data())).raw), 1, reason: 'enough rows → no filler');
  });

  test('column background shades body, filler and footer cells of that column only', () async {
    Map<String, dynamic> table({String? bg}) => {
          'type': 'table',
          'border': 'grid',
          'minRows': 3,
          'header': {'background': '#E5E7EB', 'color': '#111111'},
          'columns': [
            {'id': 'n', 'label': 'Item', 'value': '{{row.name}}'},
            {'id': 'a', 'label': 'Amount', 'value': '{{row.amount|number}}', if (bg != null) 'background': bg},
          ],
          'footerRows': [
            {'cells': {'n': 'Total', 'a': '1,500.00'}},
            {'background': '#00FF00', 'cells': {'n': 'Own background'}},
          ],
        };
    // Fill operators in the red of the column background.
    int red(String raw) => RegExp(r'(^|\s)1(\.0+)? 0(\.0+)? 0(\.0+)? rg').allMatches(raw).length;
    final plain = await _render([table()], _data());
    expect(red(plain.raw), 0);
    final shaded = await _render([table(bg: '#FF0000')], _data());
    expect(shaded.text, contains('Bolt 1,200.00 Nut 300.00'));
    // 2 item rows + 1 filler row + the plain footer row; not the header, not
    // the footer row that has its own background.
    expect(red(shaded.raw), 4);
  });

  test('stretched cells never drop their last line (bordered stretch rows, shaded columns)', () async {
    final missing = <String>[];
    for (var pad = 3; pad <= 12; pad++) {
      for (var lines = 2; lines <= 9; lines++) {
        final texts = [for (var i = 1; i <= lines; i++) {'type': 'text', 'value': 'L$i of $lines p$pad', 'size': 8.5}];
        final layout = [
          {'type': 'row', 'border': 0.8, 'align': 'stretch', 'children': [
            {'type': 'box', 'padding': [pad, pad], 'child': {'type': 'column', 'gap': 1.8, 'children': texts}},
            {'type': 'box', 'background': '#123456', 'padding': 4, 'child': {'type': 'text', 'value': 'Panel'}},
          ]},
          {'type': 'table', 'border': 'grid', 'cellPadding': [pad / 2, 3], 'columns': [
            {'id': 'n', 'label': 'Item', 'cell': [for (var i = 1; i <= lines; i++) {'value': 'C$i of $lines p$pad'}]},
            {'id': 'a', 'label': 'Amount', 'value': '{{row.amount|number}}', 'background': '#EEEEEE'},
          ]},
        ];
        final text = (await _render(layout, _data())).text;
        for (final want in ['L$lines of $lines p$pad', 'C$lines of $lines p$pad']) {
          if (!text.contains(want)) missing.add(want);
        }
      }
    }
    expect(missing, isEmpty);
  });

  test('label placeholders alone do not keep a value line visible', () async {
    final layout = [
      {'type': 'text', 'value': 'A {{company.taxLabel}}: {{customer.gstin}}'},
      {'type': 'text', 'value': 'B {{company.taxLabel}}'},
      {'type': 'repeat', 'source': 'charges', 'child': {'type': 'text', 'value': 'C {{row.label}}'}},
    ];
    final data = {
      ..._data(),
      'company': {'taxLabel': 'GSTIN'},
      'customer': {'gstin': ''},
    };
    final none = await _render(layout, data);
    expect(none.text, isNot(contains('A GSTIN')));
    expect(none.text, contains('B GSTIN'), reason: 'labels only → shown');
    expect(none.text, contains('C Freight'));
    final set = await _render(layout, {...data, 'customer': {'gstin': '32ABC'}});
    expect(set.text, contains('A GSTIN: 32ABC'));
  });

  test('detailRow: full-width line under each row only when its if holds',
      () async {
    Map<String, dynamic> table(String border) => {
          'type': 'table',
          'border': border,
          'columns': [
            {'id': 'd', 'label': 'Item', 'cell': [
              {'value': '{{row.name}}'},
              {'value': 'IN {{row.description}}', 'if': '!settings.newLine'},
            ]},
            {'id': 'q', 'label': 'Qty', 'value': '{{row.qty|qty}}'},
          ],
          'detailRow': {'value': 'DL {{row.description}}', 'if': 'settings.newLine'},
          'footerRows': [
            {'cells': {'d': 'Total'}},
          ],
        };
    Map<String, dynamic> data(bool newLine) => {
          'settings': {'newLine': newLine},
          'items': [
            {'name': 'Bolt', 'description': 'zinc', 'qty': 2},
            {'name': 'Nut', 'description': '', 'qty': 3},
          ],
        };
    for (final border in ['grid', 'horizontal', 'outer', 'none']) {
      final on = await _render([table(border)], data(true),
          options: const TemplateOptions(showDescription: true));
      expect(on.text, contains('DL zinc'));
      expect(on.text, isNot(contains('IN zinc')));
      expect(on.text, contains('Total'));
      final off = await _render([table(border)], data(false),
          options: const TemplateOptions(showDescription: true));
      expect(off.text, contains('IN zinc'));
      expect(off.text, isNot(contains('DL zinc')));
    }
  });

  test('detailRow background fills the full-width line', () async {
    Future<String> raw(Map<String, dynamic> detail) async => (await _render([
          {
            'type': 'table',
            'columns': [
              {'id': 'd', 'label': 'Item', 'value': '{{row.name}}'},
            ],
            'detailRow': detail,
          },
        ], {
          'items': [
            {'name': 'Bolt', 'description': 'zinc'},
          ],
        })).raw;
    const lilac = '0.92549 0.92157 0.99216 rg f';
    expect(await raw({'value': '{{row.description}}', 'background': '#ECEBFD'}), contains(lilac));
    expect(await raw({'value': '{{row.description}}'}), isNot(contains(lilac)));
  });
  test('single-word cells (HSN, dates) take room from wrapping columns instead of breaking', () async {
    Map<String, dynamic> table(String hsnWidth) => {
          'type': 'table',
          'headerGroups': [{'label': 'Codes', 'columns': ['hsn', 'exp']}],
          'columns': [
            {'id': 'name', 'label': 'Item', 'width': '60%', 'value': '{{row.name}}'},
            {'id': 'hsn', 'label': 'HSN', 'width': hsnWidth, 'value': '{{row.hsn}}'},
            {'id': 'exp', 'label': 'Expiry', 'width': '4%', 'value': '{{row.meta.expiryDate}}'},
            {'id': 'amt', 'label': 'Amount', 'width': '20%', 'value': '{{row.amount|money}}'},
          ],
        };
    final data = {
      'items': [
        {'name': 'Door lock, stainless steel, 4 inch', 'hsn': '83011090', 'amount': 1620,
            'meta': {'expiryDate': '31/12/2027'}},
      ],
    };
    final out = await _render([table('4%')], data);
    expect(out.raw, contains('[(83011090)]TJ'));
    expect(out.raw, contains('[(31/12/2027)]TJ'));
    expect(out.text, contains('Codes'));
    // A table that already fits keeps its widths: same output as before.
    final wide = await _render([table('16%')], data);
    expect(wide.raw, contains('[(83011090)]TJ'));
  });

  test('crowded table: smallest single-word shortfalls fixed first', () async {
    // Item can give up to 2/3 of its 12% — enough for HSN + Expiry, never for
    // the long Lot code. All-or-nothing used to fix none of them.
    final table = {
      'type': 'table',
      'columns': [
        {'id': 'name', 'label': 'Item', 'width': '12%', 'value': '{{row.name}}'},
        {'id': 'hsn', 'label': 'HSN', 'width': '3%', 'value': '{{row.hsn}}'},
        {'id': 'exp', 'label': 'Expiry', 'width': '4%', 'value': '{{row.exp}}'},
        {'id': 'lot', 'label': 'Lot', 'width': '1%', 'value': '{{row.lot}}'},
        {'id': 'amt', 'label': 'Amount', 'width': '80%', 'value': '{{row.amount|money}}'},
      ],
    };
    final out = await _render([table], {
      'items': [
        {'name': 'Door lock, stainless steel, 4 inch', 'hsn': '83011090', 'exp': '31/12/2027',
            'lot': 'LOT-2026-ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'amount': 1620},
      ],
    });
    expect(out.raw, contains('[(83011090)]TJ'));
    expect(out.raw, contains('[(31/12/2027)]TJ'));
  });

  test('item tables: user column labels by id, GST → Tax name when GST off, caps stay caps', () async {
    Map<String, dynamic> table({String source = 'items', bool caps = false}) => {
          'type': 'table',
          'source': source,
          'headerGroups': [{'label': 'GST', 'columns': ['gst']}],
          'columns': [
            {'id': 'sl', 'label': '#', 'value': '{{row.slNo}}'},
            {'id': 'item', 'label': caps ? 'ITEM' : 'Item', 'value': '{{row.name}}'},
            {'id': 'qty', 'label': caps ? 'QTY' : 'Qty', 'value': '{{row.qty}}'},
            {'id': 'rate', 'label': caps ? 'RATE' : 'Rate', 'value': '1'},
            {'id': 'gst', 'label': caps ? 'GST' : 'GST Rate', 'value': '9%'},
            {'id': 'amt', 'label': caps ? 'AMOUNT' : 'Amount', 'value': '{{row.amount|number}}'},
          ],
        };
    Map<String, dynamic> data({bool gst = true, Map<String, String> labels = const {}}) =>
        {..._data(), 'settings': {'showGst': gst}, 'labels': labels};

    // No labels, GST on: the layout's own headings.
    expect((await _render([table()], data())).text, contains('# Item Qty Rate GST GST Rate Amount 1 Bolt'));
    // Set labels replace by column id; GST headings stay while GST is on.
    final named = await _render([table()],
        data(labels: {'slNo': 'No', 'item': 'Service', 'qty': 'Hours', 'price': 'Price', 'total': 'Total'}));
    expect(named.text, contains('No Service Hours Price GST GST Rate Total 1 Bolt'));
    // GST off: "GST" → the Tax name, else "Tax" (CGST etc. untouched by the word match).
    expect((await _render([table()], data(gst: false, labels: {'tax': 'Sales'}))).text,
        contains('# Item Qty Rate Sales Sales Rate Amount'));
    expect((await _render([table()], data(gst: false))).text, contains('Tax Tax Rate'));
    // All-caps layout keeps capitals for user labels too.
    expect((await _render([table(caps: true)], data(gst: false, labels: {'price': 'Price'}))).text,
        contains('# ITEM QTY PRICE TAX TAX AMOUNT'));
    // Only item tables (items / goods / services) are renamed.
    // Goods / services tables: other labels apply, the item heading stays the layout's.
    expect((await _render([table(source: 'goods')], data(labels: {'item': 'Service', 'price': 'Price'}))).text,
        contains('# Item Qty Price'));
    expect((await _render([table(source: 'charges')], data(labels: {'price': 'Price'}))).text,
        contains('# Item Qty Rate GST GST Rate Amount'));
  });

  test('an amount or heading wider than its cell shrinks onto one line', () async {
    final table = {
      'type': 'table',
      'source': 'items',
      'header': {},
      'columns': [
        for (var i = 0; i < 9; i++) {'id': 'c$i', 'label': 'Amount', 'value': '1234567.89'},
      ],
    };
    List<double> sizes(String raw) =>
        [for (final m in RegExp(r'/F\d+ ([\d.]+) Tf').allMatches(raw)) double.parse(m.group(1)!)];
    TemplateOptions scaled(double s) => TemplateOptions(
        currencySymbol: 'Rs', fontScale: s, tableHeaderScale: s, tableItemsScale: s);

    final big = await _render([table], _data(), options: scaled(1.4));
    expect('1234567.89'.allMatches(big.text), hasLength(18)); // 9 columns × 2 items, none split
    expect('Amount'.allMatches(big.text), hasLength(9));

    // Text that fits keeps its size.
    final small = await _render([table], _data(), options: scaled(0.7));
    expect(sizes(small.raw), everyElement(greaterThan(8 * 0.7 - 0.01)));
  });
}

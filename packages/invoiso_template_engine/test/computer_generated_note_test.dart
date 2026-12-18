import 'dart:convert';

import 'package:invoiso_template_engine/invoiso_template_engine.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:test/test.dart';

/// Renders [layout] and returns the page text (words joined by space).
Future<String> _render(List<Map<String, dynamic>> layout, String note) async {
  final pdf = pw.Document(compress: false)
    ..addPage(buildBlockLayoutPage(
      document: {'layout': layout},
      data: {
        'settings': {'computerGeneratedNote': note},
      },
    ));
  final raw = latin1.decode(await pdf.save());
  return RegExp(r'\[\((.*?)\)\]TJ').allMatches(raw).map((m) => m.group(1)).join(' ');
}

void main() {
  const note = 'This is a computer-generated tax invoice.';

  test('app line is printed once, in the page footer', () async {
    final text = await _render([
      {'type': 'text', 'content': 'Body'},
    ], note);
    expect(RegExp('computer-generated').allMatches(text).length, 1);
  });

  test('empty note (setting off) prints nothing', () async {
    final text = await _render([
      {'type': 'text', 'content': 'Body'},
    ], '');
    expect(text, isNot(contains('computer')));
  });

  test('layouts with their own line are not given a second one', () async {
    final fixed = await _render([
      {'type': 'text', 'content': 'This is a Computer Generated Invoice'},
    ], note);
    expect(fixed, isNot(contains('computer-generated')));
    final placed = await _render([
      {'type': 'text', 'content': 'Body'},
      {'type': 'text', 'content': '{{settings.computerGeneratedNote}}'},
    ], note);
    expect(RegExp('computer-generated').allMatches(placed).length, 1);
  });
}

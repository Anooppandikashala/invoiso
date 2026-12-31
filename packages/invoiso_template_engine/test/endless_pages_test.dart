// A block taller than a page would make MultiPage add pages for ever in a
// release build (Issues.md #94): stopEndlessPages in the footer ends it.
import 'package:invoiso_template_engine/invoiso_template_engine.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:test/test.dart';

void main() {
  test('stops at 500 pages', () {
    var pages = 0;
    expect(
      () => pw.Document().addPage(pw.MultiPage(
        pageFormat: PdfPageFormat.a5,
        maxPages: 10000, // the package's own check runs in debug builds only
        footer: (context) {
          pages++;
          stopEndlessPages(context);
          return pw.SizedBox();
        },
        build: (_) => [
          pw.Column(children: [
            pw.Row(children: [pw.Expanded(child: pw.Text('line\n' * 200))]),
          ]),
        ],
      )),
      throwsA(predicate((e) => '$e'.contains('500 pages'))),
    );
    expect(pages, 501);
  });
}

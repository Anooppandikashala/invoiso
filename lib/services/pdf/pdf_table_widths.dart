import 'package:pdf/widgets.dart' as pw;

/// Same column widths as the default [pw.IntrinsicColumnWidth], but each cell
/// is measured once. The pdf package measures every cell of the table again on
/// every page, so a 2,000-row report took 16 s (Issues.md #148).
/// Use a new instance per table.
class MeasuredOnceColumnWidth extends pw.IntrinsicColumnWidth {
  MeasuredOnceColumnWidth();

  final _measured = Map<pw.Widget, pw.ColumnLayout>.identity();

  @override
  pw.ColumnLayout layout(
          pw.Widget child, pw.Context context, pw.BoxConstraints constraints) =>
      _measured[child] ??= super.layout(child, context, constraints);
}

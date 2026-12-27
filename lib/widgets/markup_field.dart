import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:invoiso/common/constants.dart';
import 'package:invoiso/domain/markup_calculator.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/utils/formatters.dart';

/// Markup % beside a cost and a sale price field (MarkupPlan.md). Never
/// stored: worked out from the two. Whichever of markup / price was typed
/// last stays and the other follows, so a cost change moves the price only
/// after a markup was typed.
class MarkupField extends StatefulWidget {
  final TextEditingController cost;
  final TextEditingController price;
  final TextEditingController taxRate;
  final bool priceIncludesTax;
  final bool readOnly;

  const MarkupField({
    super.key,
    required this.cost,
    required this.price,
    required this.taxRate,
    required this.priceIncludesTax,
    this.readOnly = false,
  });

  @override
  State<MarkupField> createState() => _MarkupFieldState();
}

class _MarkupFieldState extends State<MarkupField> {
  final _markup = TextEditingController();
  bool _markupTyped = false;
  bool _settingPrice = false;
  // Controllers also notify on cursor moves; only text changes count.
  String _lastCost = '';
  String _lastPrice = '';
  String _lastTax = '';

  @override
  void initState() {
    super.initState();
    _remember();
    widget.cost.addListener(_onChanged);
    widget.price.addListener(_onChanged);
    widget.taxRate.addListener(_onChanged);
    _showMarkup();
  }

  @override
  void didUpdateWidget(MarkupField old) {
    super.didUpdateWidget(old);
    if (old.priceIncludesTax == widget.priceIncludesTax) return;
    // The price field may already be built this frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _follow();
    });
  }

  @override
  void dispose() {
    widget.cost.removeListener(_onChanged);
    widget.price.removeListener(_onChanged);
    widget.taxRate.removeListener(_onChanged);
    _markup.dispose();
    super.dispose();
  }

  void _remember() {
    _lastCost = widget.cost.text;
    _lastPrice = widget.price.text;
    _lastTax = widget.taxRate.text;
  }

  double _num(TextEditingController c) => double.tryParse(c.text.trim()) ?? 0;

  void _onChanged() {
    if (_settingPrice) return;
    final priceChanged = widget.price.text != _lastPrice;
    if (!priceChanged &&
        widget.cost.text == _lastCost &&
        widget.taxRate.text == _lastTax) {
      return;
    }
    _remember();
    if (priceChanged) _markupTyped = false;
    _follow();
  }

  void _follow() => _markupTyped ? _setPrice() : _showMarkup();

  void _onMarkupTyped(String text) {
    _markupTyped = double.tryParse(text) != null;
    if (_markupTyped) _setPrice();
  }

  void _setPrice() {
    final price = MarkupCalculator.price(
      cost: _num(widget.cost),
      markupPercent: _num(_markup),
      taxRatePercent: _num(widget.taxRate),
      priceIncludesTax: widget.priceIncludesTax,
    );
    // Same 10-digit cap as typed amounts.
    if (price == null || price >= 1e10) return;
    _settingPrice = true;
    widget.price.text = price.toStringAsFixed(2);
    _settingPrice = false;
    _lastPrice = widget.price.text;
  }

  void _showMarkup() {
    final price = double.tryParse(widget.price.text.trim());
    final percent = price == null
        ? null
        : MarkupCalculator.percent(
            cost: _num(widget.cost),
            price: price,
            taxRatePercent: _num(widget.taxRate),
            priceIncludesTax: widget.priceIncludesTax,
          );
    _markup.text = percent == null
        ? ''
        : percent.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _markup,
      readOnly: widget.readOnly,
      keyboardType:
          const TextInputType.numberWithOptions(decimal: true, signed: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'^-?\d*\.?\d{0,2}$')),
        AppFormatters.amountInputCap,
      ],
      onChanged: _onMarkupTyped,
      onSubmitted: (_) => FocusScope.of(context).nextFocus(),
      decoration: InputDecoration(
        labelText: AppLocalizations.of(context)!.fieldMarkupPercentLabel,
        suffixText: '%',
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppBorderRadius.xsmall)),
        filled: widget.readOnly,
        fillColor: widget.readOnly
            ? Theme.of(context).colorScheme.surfaceContainerHighest
            : null,
      ),
    );
  }
}

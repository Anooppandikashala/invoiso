import 'dart:convert';

import 'package:invoiso/common/common.dart';

/// The Payment section's choice kept on a draft invoice until it's finalized;
/// no payment is recorded before that.
class DraftPayment {
  final PaymentStatus status;
  final String method;
  final String amount; // as typed; used when partial
  final bool applyCredit;

  const DraftPayment({
    required this.status,
    required this.method,
    this.amount = '',
    this.applyCredit = false,
  });

  String toJson() => jsonEncode({
        'status': status.name,
        'method': method,
        'amount': amount,
        'applyCredit': applyCredit,
      });

  static DraftPayment? fromJson(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      return DraftPayment(
        status: PaymentStatus.values.byName(m['status'] as String),
        method: m['method'] as String,
        amount: m['amount'] as String? ?? '',
        applyCredit: m['applyCredit'] == true,
      );
    } catch (_) {
      return null;
    }
  }
}

// Refund dialog: Record pressed again after a lost connection (cloud) sends
// the same request id, so the server returns the refund it already made
// instead of paying out twice; any other error starts a new one.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/refund.dart';
import 'package:invoiso/providers/repositories.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/repositories/sqlite/sqlite_return_repository.dart';
import 'package:invoiso/widgets/record_refund_dialog.dart';

/// Records the request ids; fails each call while [failWith] has errors.
class _Returns extends SqliteReturnRepository {
  final requestIds = <String?>[];
  final failWith = <Object>[];

  @override
  Future<double> getRemainingCustomerCredit({
    required String customerId,
    String? customerName,
    required String currencyCode,
  }) async => 100;

  @override
  Future<Refund> recordRefund({
    required Invoice creditNote,
    required double amount,
    required DateTime date,
    String? method,
    String? notes,
    String? requestId,
  }) async {
    requestIds.add(requestId);
    if (failWith.isNotEmpty) throw failWith.removeAt(0);
    return Refund(id: requestId!, creditNoteId: creditNote.id,
        creditNoteNumber: 'CN1', receiptNumber: 'R1', amount: amount,
        dateRefunded: date);
  }
}

void main() {
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 10; i++) {
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 10)));
      await tester.pump();
    }
  }

  testWidgets('same request id after a lost connection, new one otherwise',
      (tester) async {
    final cn = Invoice(
      id: 'cn1',
      invoiceNumber: 'CN1',
      customer: Customer(id: 'c1', name: 'Ravi', email: '', phone: '', address: '', gstin: ''),
      items: const [],
      date: DateTime(2026, 12, 19),
      type: 'Credit Note',
    );
    final returns = _Returns();
    await tester.pumpWidget(ProviderScope(
      overrides: [
        ...sqliteRepositoryOverrides,
        returnRepositoryProvider.overrideWithValue(returns),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showDialog<void>(
                  context: context,
                  builder: (_) => RecordRefundDialog(creditNote: cn, onRefunded: () {})),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ));

    Future<void> record() async {
      await tester.tap(find.widgetWithText(FilledButton, 'Record'));
      await settle(tester);
    }

    await tester.tap(find.text('open'));
    await settle(tester);

    // Lost connection twice, then it goes through: one id throughout.
    returns.failWith.addAll([
      http.ClientException('Connection lost'),
      http.ClientException('Connection lost'),
    ]);
    await record();
    await record();
    await record();
    expect(returns.requestIds, hasLength(3));
    expect(returns.requestIds.toSet(), hasLength(1));
    expect(returns.requestIds.first, isNotNull);
    expect(find.byType(RecordRefundDialog), findsNothing); // saved, closed

    // A new dialog is a new refund; another error isn't held either.
    await tester.tap(find.text('open'));
    await settle(tester);
    returns.failWith.add(Exception('over the credit'));
    await record();
    await record();
    expect(returns.requestIds, hasLength(5));
    expect(returns.requestIds[3], isNot(returns.requestIds[0]));
    expect(returns.requestIds[4], isNot(returns.requestIds[3]));
  });
}

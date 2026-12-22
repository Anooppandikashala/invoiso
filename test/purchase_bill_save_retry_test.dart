// Purchase bill form: Save pressed again after a lost connection (cloud) —
// the new bill keeps its id, and if the earlier try was saved this Save
// updates it instead of adding a second bill (stock twice). Any other error
// starts fresh.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/purchase_bill_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/purchase_bill.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/providers/repositories.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/repositories/sqlite/sqlite_purchase_bill_repository.dart';
import 'package:invoiso/screens/purchase_bill_management_screen.dart';

/// Saves for real then fails like a lost reply ([saveFirst]), or fails
/// before saving — once. Records what was called with which id.
class _FlakyBills extends SqlitePurchaseBillRepository {
  Object? failWith;
  bool saveFirst = true;
  final calls = <String>[];

  @override
  Future<void> insertPurchaseBill(PurchaseBill bill) async {
    calls.add('insert ${bill.id}');
    final e = failWith;
    failWith = null;
    if (e != null && !saveFirst) throw e;
    await super.insertPurchaseBill(bill);
    if (e != null) throw e;
  }

  @override
  Future<void> updatePurchaseBill(PurchaseBill bill) {
    calls.add('update ${bill.id}');
    return super.updatePurchaseBill(bill);
  }
}

void main() {
  late Database db;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 20)));
      await tester.pump();
    }
  }

  Future<_FlakyBills> open(WidgetTester tester) async {
    await tester.runAsync(() async {
      db = await databaseFactory.openDatabase(inMemoryDatabasePath,
          options: OpenDatabaseOptions(
            version: DatabaseHelper().dbVersion,
            onCreate: (d, v) => DatabaseHelper().createDbForTest(d, v),
          ));
      DatabaseHelper.setTestDatabase(db);
    });
    addTearDown(() async {
      DatabaseHelper.setTestDatabase(null);
      await tester.runAsync(db.close);
    });
    tester.view.physicalSize = const Size(1600, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final bills = _FlakyBills();
    await tester.pumpWidget(ProviderScope(
      overrides: [
        ...sqliteRepositoryOverrides,
        purchaseBillRepositoryProvider.overrideWithValue(bills),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
            body: PurchaseBillManagementScreen(
                user: User(id: 'u', username: 'admin', password: '', userType: 'admin'))),
      ),
    ));
    await settle(tester);
    await tester.tap(find.text('New Purchase Bill').first);
    await settle(tester);
    await tester.tap(find.text('Walk-in Supplier'));
    await tester.pump();
    await tester.enterText(find.widgetWithText(TextFormField, 'Supplier *'), 'Ravi Traders');
    return bills;
  }

  Future<void> saveDraft(WidgetTester tester) async {
    await tester.tap(find.text('Save Draft'));
    await settle(tester);
  }

  Future<List<PurchaseBill>> all(WidgetTester tester) async =>
      (await tester.runAsync(PurchaseBillService.getAllPurchaseBills))!;

  testWidgets('saved but reply lost: Save again updates the one bill', (tester) async {
    final bills = await open(tester);
    bills.failWith = http.ClientException('Connection lost');
    await saveDraft(tester);
    expect(await all(tester), hasLength(1)); // the first try did save
    expect(find.text('Save Draft'), findsOneWidget); // still on the form

    await saveDraft(tester);
    final id = bills.calls.first.split(' ').last;
    expect(bills.calls, ['insert $id', 'update $id']);
    expect(await all(tester), hasLength(1)); // not two
    expect(find.text('Save Draft'), findsNothing); // saved, form closed
  });

  testWidgets('other errors: nothing held, the next Save is a new bill', (tester) async {
    final bills = await open(tester);
    bills
      ..failWith = Exception('disk full')
      ..saveFirst = false;
    await saveDraft(tester);
    expect(await all(tester), isEmpty);

    await saveDraft(tester);
    expect(bills.calls, hasLength(2));
    expect(bills.calls[1], startsWith('insert '));
    expect(bills.calls[1], isNot(bills.calls[0]));
    expect(await all(tester), hasLength(1));
  });
}

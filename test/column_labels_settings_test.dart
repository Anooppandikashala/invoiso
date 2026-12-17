// Settings → Column Labels: custom item-table headings (SettingKey.columnLabels
// JSON) plus the quantity label, moved here from Invoice Settings.
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/screens/settings/column_labels_settings_screen.dart';
import 'package:invoiso/services/pdf/pdf_settings.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('parseColumnLabels', () {
    test('missing or bad data = no labels', () {
      expect(parseColumnLabels(null), isEmpty);
      expect(parseColumnLabels(''), isEmpty);
      expect(parseColumnLabels('not json'), isEmpty);
      expect(parseColumnLabels('[1, 2]'), isEmpty);
    });

    test('keeps trimmed non-empty strings only', () {
      expect(
          parseColumnLabels(
              '{"price": " Price ", "tax": "", "total": "   ", "item": 5}'),
          {'price': 'Price'});
    });
  });

  group('screen', () {
    late Directory tmp;
    final repo = SqliteSettingsRepository();

    setUpAll(() async {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
      tmp = Directory.systemTemp.createTempSync('invoiso_column_labels_test');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
              const MethodChannel('plugins.flutter.io/path_provider'),
              (call) async => tmp.path);
      await DatabaseHelper().switchToFile('column_labels_test.db');
    });

    tearDownAll(() async {
      await DatabaseHelper().close();
      tmp.deleteSync(recursive: true);
    });

    Future<void> settle(WidgetTester tester) async {
      for (var i = 0; i < 20; i++) {
        await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 30)));
        await tester.pump();
      }
    }

    testWidgets('loads, edits and saves labels and the quantity label',
        (tester) async {
      await tester.runAsync(() async {
        await repo.setSetting(SettingKey.columnLabels, '{"price": "Fee"}');
        await repo.setSetting(SettingKey.quantityLabel, 'Hours');
      });
      tester.view.physicalSize = const Size(1400, 1800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(ProviderScope(
        overrides: sqliteRepositoryOverrides,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ColumnLabelsSettingsScreen(),
        ),
      ));
      await settle(tester);

      Finder field(String label) => find.widgetWithText(TextField, label);
      String text(String label) =>
          tester.widget<TextField>(field(label)).controller!.text;

      expect(find.text('Customize Column Labels'), findsOneWidget);
      expect(text('Price column'), 'Fee');
      expect(text('Quantity Column Label'), 'Hours');

      await tester.enterText(field('Price column'), '');
      await tester.enterText(field('Tax column'), 'Sales Tax');
      // Capped at 20 characters.
      await tester.enterText(field('Item column'), 'Professional Services Rendered');
      expect(text('Item column'), 'Professional Service');
      // Suggestion menu fills the field.
      await tester.tap(find.descendant(
          of: field('Total column'), matching: find.byIcon(Icons.arrow_drop_down)));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Amount').last);
      await tester.pumpAndSettle();
      expect(text('Total column'), 'Amount');

      await tester.tap(find.text('Save'));
      await settle(tester);
      final saved = await tester.runAsync(() => Future.wait([
            repo.getSetting(SettingKey.columnLabels),
            repo.getSetting(SettingKey.quantityLabel),
          ]));
      expect(jsonDecode(saved![0]!), {
        'item': 'Professional Service',
        'tax': 'Sales Tax',
        'total': 'Amount',
      });
      expect(saved[1], 'Hours');
      expect(find.text('Column labels saved.'), findsOneWidget);
    });
  });
}

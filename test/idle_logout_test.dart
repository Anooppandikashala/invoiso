// Settings → Accessibility → Log Out When Idle: the idle timer follows the
// chosen time, None never logs out, and the choice is saved.
import 'dart:io';

import 'package:flutter/gestures.dart';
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
import 'package:invoiso/screens/settings/accessibility_screen.dart';
import 'package:invoiso/utils/session_manager.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;
  final repo = SqliteSettingsRepository();

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_idle_logout_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
    await DatabaseHelper().switchToFile('idle_logout_test.db');
  });
  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });
  tearDown(() {
    SessionManager.dispose();
    SessionManager.setIdleMinutes(SessionManager.defaultIdleMinutes);
  });

  testWidgets('logs out after the chosen time; activity restarts it; None never',
      (tester) async {
    var logouts = 0;
    await tester.pumpWidget(const SizedBox.expand());
    SessionManager.initialize(() => logouts++);

    await tester.pump(const Duration(minutes: 29));
    expect(logouts, 0);
    await tester.pump(const Duration(minutes: 1));
    expect(logouts, 1);

    SessionManager.setIdleMinutes(5);
    for (final activity in <Future<void> Function()>[
      () => tester.tapAt(const Offset(10, 10)),
      () => tester.sendKeyEvent(LogicalKeyboardKey.keyA),
      () => tester.sendEventToBinding(const PointerScrollEvent(
          position: Offset(10, 10), scrollDelta: Offset(0, 20))),
      () async {
        final g = await tester.createGesture(kind: PointerDeviceKind.trackpad);
        await g.panZoomStart(const Offset(10, 10));
        await g.panZoomEnd();
      },
    ]) {
      await tester.pump(const Duration(minutes: 4));
      await activity();
    }
    await tester.pump(const Duration(minutes: 4));
    expect(logouts, 1);
    await tester.pump(const Duration(minutes: 1));
    expect(logouts, 2);

    SessionManager.setIdleMinutes(0);
    await tester.tapAt(const Offset(10, 10));
    await tester.pump(const Duration(days: 1));
    expect(logouts, 2);
  });

  testWidgets('Accessibility shows 30 minutes, saves and reloads the choice',
      (tester) async {
    tester.view.physicalSize = const Size(1100, 1800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    Future<void> open() async {
      await tester.pumpWidget(ProviderScope(
        key: UniqueKey(),
        overrides: sqliteRepositoryOverrides,
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: AccessibilityScreen(),
        ),
      ));
      for (var i = 0; i < 15; i++) {
        await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 20)));
        await tester.pump();
      }
    }

    final dropdown = find.byType(DropdownButton<int>);
    int? shown() => tester.widget<DropdownButton<int>>(dropdown).value;

    await open();
    expect(shown(), 30);
    await tester.ensureVisible(dropdown);
    await tester.tap(dropdown);
    await tester.pumpAndSettle();
    for (final label in ['5 minutes', '10 minutes', '15 minutes', '20 minutes',
        '25 minutes', '1 hour', 'None']) {
      expect(find.text(label).hitTestable(), findsOneWidget, reason: label);
    }
    await tester.tap(find.text('None').hitTestable());
    for (var i = 0; i < 15; i++) {
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 20)));
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(shown(), 0);
    expect(await tester.runAsync(() => repo.getSetting(SettingKey.idleLogoutMinutes)), '0');

    await open();
    expect(shown(), 0);
  });
}

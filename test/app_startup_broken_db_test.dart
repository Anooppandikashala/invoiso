// Issues.md #151: a database that can't be opened must not stop the app from
// starting. Runs the real main(); the splash screen shows the error.
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/main.dart' as app;
import 'package:invoiso/screens/auth/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('starts, shows the error, opens login once the file is fixed',
      (tester) async {
    final tmp = Directory.systemTemp.createTempSync('invoiso_startup_test');
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'), (_) async => tmp.path);
    messenger.setMockMethodCallHandler(
        const MethodChannel('window_manager'),
        (call) => call.method == 'waitUntilReadyToShow'
            ? Completer<Object?>().future // no real window in a test
            : Future.value());
    SharedPreferences.setMockInitialValues({});
    final file = File('${tmp.path}/invoice_manager.db')..writeAsStringSync('not a database ' * 500);
    // main() replaces the test's own error handlers.
    final onError = FlutterError.onError;
    final errorWidget = ErrorWidget.builder;
    final platformError = tester.platformDispatcher.onError;

    Object? startError;
    await tester.runAsync(() async {
      try {
        await app.main();
      } catch (e) {
        startError = e;
      }
    });
    FlutterError.onError = onError;
    ErrorWidget.builder = errorWidget;
    tester.platformDispatcher.onError = platformError;
    expect(startError, isNull);

    Future<void> settle() async {
      for (var i = 0; i < 40; i++) {
        await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 50)));
        await tester.pump(const Duration(milliseconds: 50));
      }
    }

    await settle();
    expect(find.text('Initialization Error'), findsOneWidget);
    file.deleteSync();
    await tester.tap(find.text('Retry'));
    await settle();
    expect(find.byType(LoginScreen), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(() => DatabaseHelper().close());
    tmp.deleteSync(recursive: true);
  });
}

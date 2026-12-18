// AppError snackbars stay open while the mouse is over them and close 4 s
// after it leaves (or after they appear, when never hovered).
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:invoiso/utils/error_handler.dart';

void main() {
  Future<void> show(WidgetTester tester, String message) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () => AppError.show(context, message),
            child: const Text('go'),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
    expect(find.text(message), findsOneWidget);
  }

  testWidgets('closes by itself after 4 s', (tester) async {
    await show(tester, 'Saved elsewhere');
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(find.text('Saved elsewhere'), findsNothing);
  });

  testWidgets('stays while hovered, closes 4 s after the pointer leaves',
      (tester) async {
    await show(tester, 'Hover me');
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: Offset.zero);
    addTearDown(mouse.removePointer);
    await mouse.moveTo(tester.getCenter(find.text('Hover me')));
    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();
    expect(find.text('Hover me'), findsOneWidget);

    await mouse.moveTo(Offset.zero); // leave
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('Hover me'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('Hover me'), findsNothing);
  });
}

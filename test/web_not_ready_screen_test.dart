// The web placeholder screen (lib/main.dart WebNotReadyScreen) renders
// the honest not-ready message instead of proceeding to the database.
// This pumps the screen directly; main() itself is not run here.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:invoiso/main.dart';

void main() {
  testWidgets('web placeholder renders the not-ready message',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: WebNotReadyScreen()),
    );

    expect(
      find.text(
        "Invoiso on the web isn't ready yet — use the Windows, Linux or macOS app",
      ),
      findsOneWidget,
    );
  });
}

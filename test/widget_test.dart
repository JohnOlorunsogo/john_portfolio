import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:john_portfolio/main.dart';
import 'package:john_portfolio/repositories/static_repository.dart';

void main() {
  testWidgets('Portfolio app smoke test', (WidgetTester tester) async {
    // Set a desktop-sized surface to avoid overflows and show desktop UI
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    // Build our app and trigger a frame.
    await tester.runAsync(() async {
      await tester.pumpWidget(
        PortfolioApp(repository: StaticPortfolioRepository()),
      );

      // Initial pump to trigger state and Future loading
      await tester.pump();

      // Wait for the repository futures to complete (StaticRepository is immediate but still async)
      await tester.pump(const Duration(milliseconds: 100));

      // Verify that the app loads
      expect(find.text('JOHN OLORUNSOGO'), findsAtLeast(1));
      expect(find.text('Skills'.toUpperCase()), findsOneWidget);
    });
  });
}

import 'package:cashora/core/theme/app_theme.dart';
import 'package:cashora/screens/flashcards_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Flashcards flip, track review progress, and move Next/Previous',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const FlashcardsScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Card 1 of 16'), findsOneWidget);
    expect(find.text('Reviewed: 0/16'), findsOneWidget);

    // Flip card
    await tester.tap(find.byKey(const ValueKey<String>('flashcard-flip-area')));
    await tester.pumpAndSettle();
    expect(find.text('Reviewed: 1/16'), findsOneWidget);

    // Next & Previous
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Card 2 of 16'), findsOneWidget);

    await tester.tap(find.text('Previous'));
    await tester.pumpAndSettle();
    expect(find.text('Card 1 of 16'), findsOneWidget);

    // Filter by category
    await tester.tap(find.widgetWithText(ChoiceChip, 'PIN Protection'));
    await tester.pumpAndSettle();
    expect(find.text('Card 1 of 4'), findsOneWidget);
  });
}

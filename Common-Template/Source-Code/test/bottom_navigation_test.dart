import 'package:cashora/app.dart';
import 'package:cashora/core/services/bookmark_service.dart';
import 'package:cashora/core/services/safety_progress_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({'has_completed_onboarding': true});
    SafetyProgressService.instance.resetForTesting();
    BookmarkService.instance.resetForTesting();
  });

  testWidgets('Bottom navigation displays all 5 destinations and switches', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CashoraApp(showOnboarding: false));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);
    expect(find.text('Quiz'), findsOneWidget);
    expect(find.text('Bookmarks'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    // Quiz tab
    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Safety Quiz'), findsOneWidget);
    expect(find.text('Question 1 of 5'), findsOneWidget);

    // Bookmarks tab (empty state)
    await tester.tap(find.text('Bookmarks'));
    await tester.pumpAndSettle();
    expect(find.text('No saved tips yet'), findsOneWidget);

    // Profile tab
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Cashora Member'), findsOneWidget);
  });

  testWidgets('Tab state is preserved across navigation switches', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CashoraApp(showOnboarding: false));
    await tester.pumpAndSettle();

    // Answer Question 1 on Quiz tab and advance to Question 2
    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Leave immediately and notify the bank'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Next question'));
    await tester.tap(find.text('Next question'));
    await tester.pumpAndSettle();
    expect(find.text('Question 2 of 5'), findsOneWidget);

    // Switch to Profile and back to Quiz
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();

    // Quiz progress must still be on Question 2 with Score: 1
    expect(find.text('Question 2 of 5'), findsOneWidget);
    expect(find.text('Score: 1'), findsOneWidget);
  });

  testWidgets('Bookmarking a tip displays it in Bookmarks tab', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CashoraApp(showOnboarding: false));
    await tester.pumpAndSettle();

    // Open daily tip and bookmark it
    await tester.ensureVisible(find.text('Read tip'));
    await tester.tap(find.text('Read tip'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.bookmark_border_rounded));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.bookmark_rounded), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    // Open Bookmarks tab
    await tester.tap(find.text('Bookmarks'));
    await tester.pumpAndSettle();
    expect(find.text('1 saved guide'), findsOneWidget);
    expect(BookmarkService.instance.count, 1);
  });
}

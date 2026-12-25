import 'package:cashora/app.dart';
import 'package:cashora/core/services/bookmark_service.dart';
import 'package:cashora/core/services/safety_progress_service.dart';
import 'package:cashora/widgets/guide_illustration.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({'has_completed_onboarding': true});
    SafetyProgressService.instance.resetForTesting();
    BookmarkService.instance.resetForTesting();
  });

  testWidgets('Learn tab displays all 5 ATM Safety Guide modules', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CashoraApp(showOnboarding: false));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();

    expect(find.text('ATM Safety Guide'), findsOneWidget);
    expect(find.text('Before Entering an ATM'), findsOneWidget);
    expect(find.text('Checking Your Surroundings'), findsOneWidget);
    expect(find.text('PIN Protection'), findsOneWidget);
    expect(find.text('Safe Transactions'), findsOneWidget);
    expect(find.text('Leaving Safely'), findsOneWidget);
  });

  testWidgets(
      'Opening a guide shows illustration, explanation, examples, tips and next stage',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CashoraApp(showOnboarding: false));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Before Entering an ATM'));
    await tester.pumpAndSettle();

    expect(find.byType(GuideIllustration), findsOneWidget);
    expect(find.text('STAGE 1 OF 5'), findsOneWidget);
    expect(find.text('Why it matters'), findsOneWidget);
    expect(find.text('Real-world examples'), findsOneWidget);
    expect(find.text('Safe habit'), findsOneWidget);
    expect(find.text('Watch out'), findsOneWidget);
    expect(find.text('Practical tips'), findsOneWidget);

    // Navigate to Stage 2
    await tester.ensureVisible(find.text('Surroundings'));
    await tester.tap(find.text('Surroundings'));
    await tester.pumpAndSettle();

    expect(find.text('STAGE 2 OF 5'), findsOneWidget);
    expect(find.text('Checking Your Surroundings'), findsOneWidget);
  });

  testWidgets('Search filters ATM Safety Guide modules cleanly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CashoraApp(showOnboarding: false));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'pin protection');
    await tester.pumpAndSettle();

    expect(find.text('PIN Protection'), findsOneWidget);
    expect(find.text('Leaving Safely'), findsNothing);
  });
}

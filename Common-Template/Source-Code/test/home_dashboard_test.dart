import 'package:cashora/app.dart';
import 'package:cashora/core/services/safety_progress_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({'has_completed_onboarding': true});
    SafetyProgressService.instance.resetForTesting();
  });

  testWidgets('Home dashboard renders all required sections', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CashoraApp(showOnboarding: false));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Cashora'), findsOneWidget);
    expect(find.text('ATM Safety Score'), findsOneWidget);
    expect(find.text('DAILY TIP'), findsOneWidget);
    expect(find.text('Learning progress'), findsOneWidget);
    expect(find.text('Quick actions'), findsOneWidget);
    expect(find.text('Explore safety features'), findsOneWidget);
    expect(find.text('0%'), findsWidgets);
  });

  testWidgets('Reading daily tip updates learning progress and safety score', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CashoraApp(showOnboarding: false));
    await tester.pumpAndSettle();

    // Open daily tip
    await tester.ensureVisible(find.text('Read tip'));
    await tester.tap(find.text('Read tip'));
    await tester.pumpAndSettle();

    expect(find.text('Recommended steps'), findsOneWidget);

    // Go back to dashboard
    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.text('1 of 8 safety guides completed'), findsOneWidget);
    expect(find.text('Review tip'), findsOneWidget);
    expect(find.text('8%'), findsOneWidget); // 1/8 * 60 = 7.5 -> 8%
  });

  testWidgets('Dashboard feature card navigates to Emergency tab', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CashoraApp(showOnboarding: false));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Emergency Playbook'));
    await tester.tap(find.text('Emergency Playbook'));
    await tester.pumpAndSettle();

    expect(find.text('Emergency Help'), findsOneWidget);
    expect(find.text('If you feel unsafe, leave first'), findsOneWidget);
  });
}

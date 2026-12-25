import 'package:cashora/app.dart';
import 'package:cashora/core/services/onboarding_service.dart';
import 'package:cashora/widgets/onboarding_illustration.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('First launch shows onboarding and Next/Get Started completes it', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CashoraApp());
    await tester.pumpAndSettle();

    // Page 1
    expect(find.byType(OnboardingIllustration), findsOneWidget);
    expect(find.text('Stay Alert at Every ATM'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);

    // Advance to Page 2
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Inspect Before You Insert'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);

    // Advance to Page 3
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Calm Steps When It Matters'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    // Complete onboarding
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Stay safe at every ATM'), findsOneWidget);
    expect(await OnboardingService.hasCompleted(), isTrue);
  });

  testWidgets('Skip button completes onboarding and persists state', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CashoraApp());
    await tester.pumpAndSettle();

    expect(find.text('Stay Alert at Every ATM'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Stay safe at every ATM'), findsOneWidget);
    expect(await OnboardingService.hasCompleted(), isTrue);
  });

  testWidgets('Subsequent launch skips onboarding when already completed', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({'has_completed_onboarding': true});

    await tester.pumpWidget(const CashoraApp());
    await tester.pumpAndSettle();

    expect(find.text('Stay safe at every ATM'), findsOneWidget);
    expect(find.text('Stay Alert at Every ATM'), findsNothing);
  });
}

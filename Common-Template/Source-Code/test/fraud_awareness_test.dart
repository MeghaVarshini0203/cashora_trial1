import 'package:cashora/app.dart';
import 'package:cashora/core/services/bookmark_service.dart';
import 'package:cashora/core/services/safety_progress_service.dart';
import 'package:cashora/core/theme/app_theme.dart';
import 'package:cashora/screens/fraud_awareness_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({'has_completed_onboarding': true});
    SafetyProgressService.instance.resetForTesting();
    BookmarkService.instance.resetForTesting();
  });

  Widget buildScreen() {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      home: const FraudAwarenessScreen(),
    );
  }

  testWidgets('Fraud Awareness screen displays all 7 required threats', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(buildScreen());
    await tester.pumpAndSettle();

    expect(find.text('Fraud Awareness'), findsOneWidget);
    expect(find.text('Card Skimming'), findsOneWidget);
    expect(find.text('Card Trapping'), findsOneWidget);
    expect(find.text('Shoulder Surfing'), findsOneWidget);
    expect(find.text('Fake Assistance'), findsOneWidget);
    expect(find.text('PIN Theft'), findsOneWidget);
    expect(find.text('Suspicious Devices'), findsOneWidget);
    expect(find.text('ATM Scams'), findsOneWidget);
  });

  testWidgets(
      'Opening a fraud topic shows warning signs, prevention tips and example',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildScreen());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Card Skimming'));
    await tester.pumpAndSettle();

    expect(find.text('CRITICAL'), findsOneWidget);
    expect(find.text('Warning signs'), findsOneWidget);
    expect(find.text('Prevention tips'), findsOneWidget);
    expect(find.text('Real-world scenario'), findsOneWidget);

    // Navigate to next threat
    await tester.ensureVisible(find.text('Card Trapping'));
    await tester.tap(find.text('Card Trapping'));
    await tester.pumpAndSettle();
    expect(find.text('HIGH RISK'), findsOneWidget);
  });

  testWidgets('Search and risk filter narrow fraud topics accurately', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(buildScreen());
    await tester.pumpAndSettle();

    // Filter to Critical only (Card Skimming, PIN Theft)
    await tester.tap(find.widgetWithText(ChoiceChip, 'Critical'));
    await tester.pumpAndSettle();

    expect(find.text('Card Skimming'), findsOneWidget);
    expect(find.text('PIN Theft'), findsOneWidget);
    expect(find.text('Shoulder Surfing'), findsNothing);

    // Search within Critical
    await tester.enterText(find.byType(TextField), 'card skimming');
    await tester.pumpAndSettle();
    expect(find.text('Card Skimming'), findsOneWidget);
    expect(find.text('PIN Theft'), findsNothing);
  });

  testWidgets('Home dashboard opens Fraud Awareness Hub', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CashoraApp(showOnboarding: false));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Fraud Awareness'));
    await tester.tap(find.text('Fraud Awareness'));
    await tester.pumpAndSettle();

    expect(find.text('Know the 7 major ATM threats'), findsOneWidget);
  });
}

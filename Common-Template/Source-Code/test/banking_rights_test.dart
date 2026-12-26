import 'package:cashora/app.dart';
import 'package:cashora/core/services/bookmark_service.dart';
import 'package:cashora/core/services/safety_progress_service.dart';
import 'package:cashora/core/theme/app_theme.dart';
import 'package:cashora/screens/banking_rights_screen.dart';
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
      home: const BankingRightsScreen(),
    );
  }

  testWidgets('Banking Rights displays sections, policy scopes and RBI rules', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(buildScreen());
    await tester.pumpAndSettle();

    expect(find.text('Banking Rights (India)'), findsOneWidget);
    expect(find.text('RBI / General Rule'), findsWidgets);
    expect(find.text('Bank-Specific Policy'), findsWidgets);
    expect(find.text('Customer rights'), findsOneWidget);
    expect(find.text('Customer responsibilities'), findsOneWidget);
    expect(find.text('ATM complaints & fraud rules'), findsOneWidget);
    expect(find.text('Failed ATM Withdrawal: T+5 Auto-Reversal'), findsOneWidget);
    expect(find.text('₹100 Per Day Delay Compensation'), findsOneWidget);
    expect(find.text('How to escalate complaints'), findsOneWidget);
    expect(find.text('Verified official sources'), findsOneWidget);
    expect(find.text('https://cms.rbi.org.in'), findsOneWidget);
    expect(find.text('https://cybercrime.gov.in'), findsOneWidget);
  });

  testWidgets('Home dashboard opens Banking Rights screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CashoraApp(showOnboarding: false));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Banking Rights (India)').first);
    await tester.tap(find.text('Banking Rights (India)').first);
    await tester.pumpAndSettle();

    expect(find.text('Know Your Rights & Protections'), findsOneWidget);
  });
}

import 'package:cashora/core/theme/app_theme.dart';
import 'package:cashora/screens/real_life_scenarios_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Scenarios list renders and selecting answer shows explanation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const RealLifeScenariosScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Real-Life Scenarios'), findsOneWidget);
    expect(find.text('Loitering Inside the Booth'), findsOneWidget);
    expect(find.text('Card Stuck After Withdrawal'), findsOneWidget);
    expect(find.text('Debited Without Cash'), findsOneWidget);
    expect(find.text('The "Helpful" Stranger'), findsOneWidget);

    await tester.tap(find.text('Loitering Inside the Booth'));
    await tester.pumpAndSettle();

    await tester.tap(
      find.text('Leave immediately and choose a well-lit, busy bank branch ATM'),
    );
    await tester.pumpAndSettle();

    expect(find.text('Best choice!'), findsOneWidget);
  });
}

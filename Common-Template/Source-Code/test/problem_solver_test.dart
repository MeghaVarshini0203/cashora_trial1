import 'package:cashora/app.dart';
import 'package:cashora/core/services/bookmark_service.dart';
import 'package:cashora/core/services/safety_progress_service.dart';
import 'package:cashora/core/theme/app_theme.dart';
import 'package:cashora/screens/problem_solver_screen.dart';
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
      home: const TransactionProblemSolverScreen(),
    );
  }

  testWidgets('Problem Solver shows all 5 scenarios, privacy notice and guides',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildScreen());
    await tester.pumpAndSettle();

    expect(find.text('Transaction Problem Solver'), findsOneWidget);
    expect(find.text('No PINs or card details collected'), findsOneWidget);
    expect(find.text('Cash Not Received'), findsOneWidget);
    expect(find.text('Incorrect Amount Dispensed'), findsOneWidget);
    expect(find.text('Failed Transaction'), findsOneWidget);
    expect(find.text('Retained or Stuck Card'), findsOneWidget);
    expect(find.text('Unauthorized Transaction'), findsOneWidget);
    expect(find.text('Bank complaints guide'), findsOneWidget);
    expect(find.text('Safe record keeping'), findsOneWidget);

    // Privacy invariant: never ask for PIN or full card details via inputs
    expect(find.byType(TextField), findsNothing);
    expect(find.byType(TextFormField), findsNothing);
  });

  testWidgets('Opening a problem shows steps, avoid list, complaint & checklist',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildScreen());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Cash Not Received'));
    await tester.pumpAndSettle();

    expect(find.text('Immediate safe steps'), findsOneWidget);
    expect(find.text('What to avoid'), findsOneWidget);
    expect(find.text('How to complain to your bank'), findsOneWidget);
    expect(find.text('Record-keeping checklist'), findsOneWidget);
    expect(find.text('0/4'), findsOneWidget);

    // Toggle a record-keeping checkbox
    await tester.ensureVisible(find.byType(Checkbox).first);
    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();
    expect(find.text('1/4'), findsOneWidget);

    // Still zero sensitive input fields on detail screen
    expect(find.byType(TextField), findsNothing);
  });

  testWidgets('Home dashboard opens Transaction Problem Solver', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CashoraApp(showOnboarding: false));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Transaction Problem Solver'));
    await tester.tap(find.text('Transaction Problem Solver'));
    await tester.pumpAndSettle();

    expect(find.text('No PINs or card details collected'), findsOneWidget);
  });
}

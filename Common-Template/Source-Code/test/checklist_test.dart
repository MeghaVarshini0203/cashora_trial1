import 'package:cashora/core/services/safety_progress_service.dart';
import 'package:cashora/core/theme/app_theme.dart';
import 'package:cashora/screens/checklist_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    SafetyProgressService.instance.resetForTesting();
  });

  Widget buildChecklist() {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      home: Scaffold(
        appBar: AppBar(title: const Text('Pre-Visit Checklist')),
        body: const ChecklistScreen(),
      ),
    );
  }

  testWidgets('Checklist shows Before, During, and After phases and counts', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(buildChecklist());
    await tester.pumpAndSettle();

    expect(find.text('Before Transaction'), findsOneWidget);
    expect(find.text('During Transaction'), findsOneWidget);
    expect(find.text('After Transaction'), findsOneWidget);
    expect(find.text('0 of 9 checks completed'), findsOneWidget);
    expect(find.text('0%'), findsOneWidget);
    expect(find.text('Overall Safety Score: 0%'), findsOneWidget);

    // Filter to During phase only
    await tester.tap(find.text('During (0/3)'));
    await tester.pumpAndSettle();
    expect(find.text('During Transaction'), findsOneWidget);
    expect(find.text('Before Transaction'), findsNothing);
  });

  testWidgets('Toggling checks updates percentage, score, and persists locally',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildChecklist());
    await tester.pumpAndSettle();

    // Check first item (1/9 = 11%, safety score = round(1/9 * 40) = 4%)
    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();

    expect(find.text('1 of 9 checks completed'), findsOneWidget);
    expect(find.text('11%'), findsOneWidget);
    expect(find.text('Overall Safety Score: 4%'), findsOneWidget);

    // Verify saved in SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getStringList('completed_checklist_ids'), ['chk-1']);
  });

  testWidgets('Reset shows confirmation dialog; Cancel preserves, Reset clears',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildChecklist());
    await tester.pumpAndSettle();

    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();
    expect(find.text('1 of 9 checks completed'), findsOneWidget);

    // Tap Reset checklist -> Cancel
    await tester.tap(find.text('Reset checklist'));
    await tester.pumpAndSettle();
    expect(find.text('Reset checklist?'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('1 of 9 checks completed'), findsOneWidget);

    // Tap Reset checklist -> Confirm Reset
    await tester.tap(find.text('Reset checklist'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();

    expect(find.text('0 of 9 checks completed'), findsOneWidget);
    expect(find.text('Overall Safety Score: 0%'), findsOneWidget);
  });
}

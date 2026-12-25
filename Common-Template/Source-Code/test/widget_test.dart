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

  testWidgets('Cashora home renders and 5-tab navigation works', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CashoraApp(showOnboarding: false));
    await tester.pumpAndSettle();

    // Home screen content
    expect(find.text('Cashora'), findsOneWidget);
    expect(find.text('Welcome to Cashora'), findsOneWidget);
    expect(find.text('ATM Safety Score'), findsOneWidget);

    // Switch to Learn tab
    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();
    expect(find.text('Always shield your PIN pad'), findsWidgets);

    // Open Checklist from Home quick action and toggle an item
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Start pre-visit checklist'));
    await tester.tap(find.text('Start pre-visit checklist'));
    await tester.pumpAndSettle();
    expect(find.text('0 of 9 checks completed'), findsOneWidget);

    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();
    expect(find.text('1 of 9 checks completed'), findsOneWidget);
  });
}

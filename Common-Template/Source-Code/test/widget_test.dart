import 'package:cashora/app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Cashora home renders and bottom navigation switches tabs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CashoraApp(showOnboarding: false));

    // Home screen content
    expect(find.text('Cashora'), findsOneWidget);
    expect(find.text('Welcome to Cashora'), findsOneWidget);
    expect(find.text('ATM Safety Score'), findsOneWidget);
    expect(find.text('Essential habits'), findsOneWidget);

    // Switch to Guides tab
    await tester.tap(find.text('Guides'));
    await tester.pumpAndSettle();
    expect(find.text('Safety Guides'), findsOneWidget);
    expect(find.text('Always shield your PIN pad'), findsOneWidget);

    // Switch to Checklist tab and toggle an item
    await tester.tap(find.text('Checklist').last);
    await tester.pumpAndSettle();
    expect(find.text('0 of 6 checks completed'), findsOneWidget);

    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();
    expect(find.text('1 of 6 checks completed'), findsOneWidget);

    // Switch to Emergency tab
    await tester.tap(find.text('Emergency'));
    await tester.pumpAndSettle();
    expect(find.text('Emergency Help'), findsOneWidget);
    expect(find.text('Card retained or stuck'), findsOneWidget);
  });
}

import 'package:cashora/core/theme/app_theme.dart';
import 'package:cashora/screens/global_search_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Global Search finds results across categories, clears and handles empty state',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const GlobalSearchScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Quick suggestions'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'skimming');
    await tester.pumpAndSettle();

    expect(find.text('Card Skimming'), findsOneWidget);
    expect(find.text('FRAUD TOPIC'), findsWidgets);

    // Clear search
    await tester.tap(find.byIcon(Icons.clear_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Quick suggestions'), findsOneWidget);

    // Empty state
    await tester.enterText(find.byType(TextField), 'zzzznohit');
    await tester.pumpAndSettle();
    expect(find.text('No results for "zzzznohit"'), findsOneWidget);
  });
}

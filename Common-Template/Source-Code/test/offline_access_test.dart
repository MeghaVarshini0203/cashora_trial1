import 'package:cashora/core/theme/app_theme.dart';
import 'package:cashora/screens/offline_access_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Offline Access clearly labels offline and internet-required features',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const OfflineAccessScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Offline Access'), findsOneWidget);
    expect(find.text('Core Cashora works 100% offline'), findsOneWidget);
    expect(find.text('Offline Ready'), findsWidgets);
    expect(find.text('Requires Internet'), findsWidgets);
    expect(find.text('ATM Safety Guides & Tips'), findsOneWidget);
    expect(find.text('Official RBI & Government Websites'), findsOneWidget);
  });
}

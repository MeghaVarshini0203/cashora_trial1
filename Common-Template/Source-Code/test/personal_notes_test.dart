import 'package:cashora/core/services/notes_service.dart';
import 'package:cashora/core/theme/app_theme.dart';
import 'package:cashora/screens/personal_notes_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    NotesService.instance.resetForTesting();
  });

  testWidgets('Personal Notes supports create, edit, persist and delete', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const PersonalNotesScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('No personal notes yet'), findsOneWidget);

    // Create note
    await tester.tap(find.text('New Note'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), 'Dispute #123');
    await tester.enterText(find.byType(TextField).at(1), 'ATM ID 4092');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Dispute #123'), findsOneWidget);
    expect(find.text('ATM ID 4092'), findsOneWidget);

    // Edit note
    await tester.tap(find.byIcon(Icons.edit_outlined));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), 'Dispute #123 Updated');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Dispute #123 Updated'), findsOneWidget);

    // Verify persisted locally
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('personal_safety_notes'), isNotNull);

    // Delete note with confirmation
    await tester.tap(find.byIcon(Icons.delete_outline_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('No personal notes yet'), findsOneWidget);
  });
}

import 'package:cashora/core/services/bookmark_service.dart';
import 'package:cashora/core/services/daily_challenge_service.dart';
import 'package:cashora/core/services/notes_service.dart';
import 'package:cashora/core/services/quiz_history_service.dart';
import 'package:cashora/core/services/safety_progress_service.dart';
import 'package:cashora/core/services/settings_service.dart';
import 'package:cashora/core/theme/app_theme.dart';
import 'package:cashora/screens/profile_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    SettingsService.instance.resetForTesting();
    SafetyProgressService.instance.resetForTesting();
    BookmarkService.instance.resetForTesting();
    QuizHistoryService.instance.resetForTesting();
    DailyChallengeService.instance.resetForTesting();
    NotesService.instance.resetForTesting();
  });

  testWidgets('Profile supports editing name, toggling reminders and confirmed reset',
      (WidgetTester tester) async {
    await SafetyProgressService.instance.markTipRead('well-lit-atm');

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Scaffold(
          body: ProfileScreen(
            onOpenChecklist: () {},
            onOpenEmergency: () {},
            onNavigateTab: (_) {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Cashora Member'), findsOneWidget);
    expect(find.text('Privacy first'), findsOneWidget);

    // Edit display name
    await tester.tap(find.byIcon(Icons.edit_outlined));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Megha');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Megha'), findsOneWidget);

    // Toggle reminder preference
    await tester.ensureVisible(find.text('Daily safety reminders'));
    await tester.tap(find.text('Daily safety reminders'));
    await tester.pumpAndSettle();
    expect(SettingsService.instance.notificationsEnabled, isTrue);

    // Confirmed progress reset
    await tester.ensureVisible(find.text('Reset progress'));
    await tester.tap(find.text('Reset progress'));
    await tester.pumpAndSettle();
    expect(find.text('Reset all progress?'), findsOneWidget);
    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();

    expect(SafetyProgressService.instance.guidesReadCount, 0);
  });
}

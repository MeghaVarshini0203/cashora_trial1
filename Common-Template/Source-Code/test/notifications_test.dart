import 'package:cashora/core/services/notification_service.dart';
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
  });

  testWidgets('Notification controls toggle safety/learning reminders, pick time and persist',
      (WidgetTester tester) async {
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

    await tester.ensureVisible(find.text('Daily safety reminders'));
    await tester.tap(find.text('Daily safety reminders'));
    await tester.pumpAndSettle();
    expect(SettingsService.instance.notificationsEnabled, isTrue);

    await tester.ensureVisible(find.text('Learning notifications'));
    await tester.tap(find.text('Learning notifications'));
    await tester.pumpAndSettle();
    expect(SettingsService.instance.learningRemindersEnabled, isTrue);

    expect(find.text('Reminder time'), findsOneWidget);
    expect(find.text('19:00'), findsOneWidget);

    await SettingsService.instance.setReminderTime(
      const TimeOfDay(hour: 8, minute: 30),
    );
    await NotificationService.instance.syncFromSettings(
      SettingsService.instance,
    );
    await tester.pumpAndSettle();
    expect(find.text('08:30'), findsOneWidget);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool('notifications_enabled'), isTrue);
    expect(prefs.getBool('learning_reminders_enabled'), isTrue);
    expect(prefs.getInt('reminder_hour'), 8);
    expect(prefs.getInt('reminder_minute'), 30);
  });
}

import 'package:cashora/app.dart';
import 'package:cashora/core/services/settings_service.dart';
import 'package:cashora/core/theme/app_colors.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({'has_completed_onboarding': true});
    SettingsService.instance.resetForTesting();
  });

  testWidgets('Theme selector switches between Light and Dark mode and persists',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CashoraApp(showOnboarding: false));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Dark'));
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();

    expect(SettingsService.instance.themeMode, ThemeMode.dark);
    final scaffold = tester.widget<Scaffold>(find.byType(Scaffold).first);
    expect(
      Theme.of(tester.element(find.byWidget(scaffold))).scaffoldBackgroundColor,
      AppColors.darkBackground,
    );

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('app_theme_mode'), 'dark');

    // Switch back to Light
    await tester.tap(find.text('Light'));
    await tester.pumpAndSettle();
    expect(SettingsService.instance.themeMode, ThemeMode.light);
    expect(prefs.getString('app_theme_mode'), 'light');
  });
}

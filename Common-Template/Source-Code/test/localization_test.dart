import 'package:cashora/app.dart';
import 'package:cashora/core/services/settings_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({'has_completed_onboarding': true});
    SettingsService.instance.resetForTesting();
  });

  testWidgets('Language selector switches between English and Tamil and persists',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CashoraApp(showOnboarding: false));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Welcome to Cashora'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('தமிழ் (Tamil)'));
    await tester.tap(find.text('தமிழ் (Tamil)'));
    await tester.pumpAndSettle();

    expect(SettingsService.instance.languageCode, 'ta');
    expect(find.text('முகப்பு'), findsOneWidget);
    expect(find.text('கற்க'), findsOneWidget);
    expect(find.text('வினாடி வினா'), findsOneWidget);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('app_language_code'), 'ta');

    // Switch back to English
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(SettingsService.instance.languageCode, 'en');
    expect(find.text('Home'), findsOneWidget);
  });
}

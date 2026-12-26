import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'core/services/onboarding_service.dart';
import 'core/services/settings_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SettingsService.instance.load();
  final hasCompletedOnboarding = await OnboardingService.hasCompleted();
  runApp(CashoraApp(showOnboarding: !hasCompletedOnboarding));
}

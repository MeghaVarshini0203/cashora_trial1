import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'core/services/onboarding_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final hasCompletedOnboarding = await OnboardingService.hasCompleted();
  runApp(CashoraApp(showOnboarding: !hasCompletedOnboarding));
}

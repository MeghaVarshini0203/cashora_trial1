import 'package:shared_preferences/shared_preferences.dart';

/// Persists whether the user has completed the first-launch onboarding flow.
class OnboardingService {
  OnboardingService._();

  static const String _completedKey = 'has_completed_onboarding';

  /// Returns `true` if onboarding was already completed on this device.
  static Future<bool> hasCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_completedKey) ?? false;
  }

  /// Marks onboarding as completed so it is only shown on first launch.
  static Future<void> markCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_completedKey, true);
  }
}

import 'package:material_ui/material_ui.dart';

import 'core/constants/app_constants.dart';
import 'core/services/onboarding_service.dart';
import 'core/services/settings_service.dart';
import 'core/theme/app_theme.dart';
import 'screens/main_shell.dart';
import 'screens/onboarding_screen.dart';

/// Root widget configuring Light/Dark themes and navigation for Cashora.
class CashoraApp extends StatefulWidget {
  const CashoraApp({
    super.key,
    this.showOnboarding,
  });

  /// When provided, immediately selects whether to display onboarding.
  /// When omitted, reads the persisted preference via [OnboardingService].
  final bool? showOnboarding;

  @override
  State<CashoraApp> createState() => _CashoraAppState();
}

class _CashoraAppState extends State<CashoraApp> {
  final SettingsService _settings = SettingsService.instance;

  @override
  void initState() {
    super.initState();
    _settings.load();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _settings,
      builder: (context, _) {
        return MaterialApp(
          title: AppConstants.appTitle,
          debugShowCheckedModeBanner: false,
          locale: Locale(_settings.languageCode),
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: _settings.themeMode,
          home: _LaunchGate(showOnboarding: widget.showOnboarding),
        );
      },
    );
  }
}

class _LaunchGate extends StatefulWidget {
  const _LaunchGate({required this.showOnboarding});

  final bool? showOnboarding;

  @override
  State<_LaunchGate> createState() => _LaunchGateState();
}

class _LaunchGateState extends State<_LaunchGate> {
  Future<bool>? _shouldShowFuture;

  @override
  void initState() {
    super.initState();
    if (widget.showOnboarding == null) {
      _shouldShowFuture = OnboardingService.hasCompleted().then(
        (completed) => !completed,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.showOnboarding != null) {
      return widget.showOnboarding!
          ? const OnboardingScreen()
          : const MainShell();
    }

    return FutureBuilder<bool>(
      future: _shouldShowFuture,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
        return snapshot.data! ? const OnboardingScreen() : const MainShell();
      },
    );
  }
}

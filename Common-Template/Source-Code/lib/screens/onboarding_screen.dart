import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/localization/app_strings.dart';
import '../core/services/onboarding_service.dart';
import '../models/onboarding_page_data.dart';
import '../widgets/onboarding_illustration.dart';
import '../widgets/responsive_body.dart';
import 'main_shell.dart';

/// Three-screen first-launch onboarding flow introducing Cashora's features.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    this.onCompleted,
  });

  /// Optional callback invoked when the user finishes or skips onboarding.
  final Future<void> Function()? onCompleted;

  static const List<OnboardingPageData> pages = [
    OnboardingPageData(
      badgeLabel: 'SMART HABITS',
      title: 'Stay Alert at Every ATM',
      subtitle:
          'Simple, practical safety guidance for before, during, and after every withdrawal — available offline anytime.',
      primaryIcon: Icons.shield_rounded,
      accentIconTop: Icons.lightbulb_outline_rounded,
      accentIconBottom: Icons.pin_outlined,
      highlights: [
        'Well-lit location & privacy tips',
        'Spot skimmers and hidden cameras',
      ],
    ),
    OnboardingPageData(
      badgeLabel: 'PRE-VISIT CHECKLIST',
      title: 'Inspect Before You Insert',
      subtitle:
          'Run a quick interactive checklist in seconds to confirm your surroundings, card slot, and keypad are safe.',
      primaryIcon: Icons.fact_check_rounded,
      accentIconTop: Icons.credit_card_off_outlined,
      accentIconBottom: Icons.visibility_outlined,
      highlights: [
        '6 clear, tap-to-verify checks',
        'Live completion progress bar',
      ],
    ),
    OnboardingPageData(
      badgeLabel: 'EMERGENCY HELP',
      title: 'Calm Steps When It Matters',
      subtitle:
          'Card retained, cash not dispensed, or feeling unsafe? Follow clear step-by-step instructions without panic.',
      primaryIcon: Icons.health_and_safety_rounded,
      accentIconTop: Icons.lock_outline_rounded,
      accentIconBottom: Icons.notifications_active_outlined,
      highlights: [
        'Instant offline action playbooks',
        'No account or internet required',
      ],
    ),
  ];

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isFinishing = false;

  bool get _isLastPage => _currentPage == OnboardingScreen.pages.length - 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    if (_isFinishing) return;
    setState(() => _isFinishing = true);

    await OnboardingService.markCompleted();
    if (widget.onCompleted != null) {
      await widget.onCompleted!();
    }

    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        pageBuilder: (_, _, _) => const MainShell(),
        transitionDuration: const Duration(milliseconds: 360),
        transitionsBuilder: (_, animation, _, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: child,
          );
        },
      ),
    );
  }

  void _nextPage() {
    if (_isLastPage) {
      _completeOnboarding();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final s = AppStrings.of(context);

    return Scaffold(
      body: SafeArea(
        child: ResponsiveBody(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.pagePadding,
            vertical: 12,
          ),
          child: Column(
            children: [
              // Top bar with brand mark and Skip action
              Row(
                children: [
                  Icon(
                    Icons.shield_rounded,
                    color: colorScheme.primary,
                    size: 22,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    s.appName,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const Spacer(),
                  AnimatedOpacity(
                    opacity: _isLastPage ? 0 : 1,
                    duration: const Duration(milliseconds: 200),
                    child: TextButton(
                      onPressed: _isLastPage ? null : _completeOnboarding,
                      child: Text(s.skip),
                    ),
                  ),
                ],
              ),

              // Swipeable onboarding pages
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: OnboardingScreen.pages.length,
                  onPageChanged: (index) {
                    setState(() => _currentPage = index);
                  },
                  itemBuilder: (context, index) {
                    final page = OnboardingScreen.pages[index];
                    return SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          OnboardingIllustration(
                            primaryIcon: page.primaryIcon,
                            accentIconTop: page.accentIconTop,
                            accentIconBottom: page.accentIconBottom,
                          ),
                          const SizedBox(height: 24),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: colorScheme.primaryContainer,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              page.badgeLabel,
                              style: textTheme.labelSmall?.copyWith(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            page.title,
                            textAlign: TextAlign.center,
                            style: textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.3,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              page.subtitle,
                              textAlign: TextAlign.center,
                              style: textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                height: 1.5,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          ...page.highlights.map(
                            (highlight) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.check_circle_rounded,
                                    size: 18,
                                    color: colorScheme.primary,
                                  ),
                                  const SizedBox(width: 8),
                                  Flexible(
                                    child: Text(
                                      highlight,
                                      style: textTheme.bodySmall?.copyWith(
                                        color: colorScheme.onSurface,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 8),

              // Animated page indicator pills
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  OnboardingScreen.pages.length,
                  (index) {
                    final isActive = index == _currentPage;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeOutCubic,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: isActive ? 26 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: isActive
                            ? colorScheme.primary
                            : colorScheme.primary.withValues(alpha: 0.22),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              // Primary CTA button (Next / Get Started)
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _isFinishing ? null : _nextPage,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    child: Row(
                      key: ValueKey<bool>(_isLastPage),
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(_isLastPage ? s.getStarted : s.next),
                        const SizedBox(width: 8),
                        Icon(
                          _isLastPage
                              ? Icons.check_rounded
                              : Icons.arrow_forward_rounded,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}

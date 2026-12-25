import 'package:material_ui/material_ui.dart';

/// Data model for a single page in Cashora's onboarding carousel.
class OnboardingPageData {
  const OnboardingPageData({
    required this.title,
    required this.subtitle,
    required this.badgeLabel,
    required this.primaryIcon,
    required this.accentIconTop,
    required this.accentIconBottom,
    required this.highlights,
  });

  final String title;
  final String subtitle;
  final String badgeLabel;
  final IconData primaryIcon;
  final IconData accentIconTop;
  final IconData accentIconBottom;
  final List<String> highlights;
}

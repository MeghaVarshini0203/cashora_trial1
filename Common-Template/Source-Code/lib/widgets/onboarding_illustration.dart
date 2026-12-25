import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';

/// Layered mild blue & white illustration for each Cashora onboarding page.
class OnboardingIllustration extends StatelessWidget {
  const OnboardingIllustration({
    super.key,
    required this.primaryIcon,
    required this.accentIconTop,
    required this.accentIconBottom,
  });

  final IconData primaryIcon;
  final IconData accentIconTop;
  final IconData accentIconBottom;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: 240,
      height: 220,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Soft outer halo
          Container(
            width: 210,
            height: 210,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colorScheme.primaryContainer.withValues(
                alpha: isDark ? 0.35 : 0.75,
              ),
            ),
          ),
          // Middle ring
          Container(
            width: 158,
            height: 158,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colorScheme.surface,
              border: Border.all(
                color: colorScheme.primary.withValues(alpha: 0.16),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
          ),
          // Center primary badge
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  colorScheme.primary,
                  colorScheme.primary.withValues(alpha: 0.78),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Icon(
              primaryIcon,
              color: colorScheme.onPrimary,
              size: 44,
            ),
          ),
          // Top-right floating accent icon
          Positioned(
            top: 22,
            right: 24,
            child: _FloatingBadge(icon: accentIconTop),
          ),
          // Bottom-left floating accent icon
          Positioned(
            bottom: 24,
            left: 20,
            child: _FloatingBadge(icon: accentIconBottom),
          ),
        ],
      ),
    );
  }
}

class _FloatingBadge extends StatelessWidget {
  const _FloatingBadge({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colorScheme.outline, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.10),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Icon(
        icon,
        color: colorScheme.primary,
        size: 22,
      ),
    );
  }
}

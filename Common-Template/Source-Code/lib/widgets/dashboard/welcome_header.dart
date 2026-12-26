import 'package:material_ui/material_ui.dart';

import '../../core/localization/app_strings.dart';

/// Time-aware welcome banner at the top of Cashora's Home Dashboard.
class WelcomeHeader extends StatelessWidget {
  const WelcomeHeader({
    super.key,
    required this.onChecklistTap,
  });

  final VoidCallback onChecklistTap;

  String _greetingForHour(int hour, AppStrings s) {
    if (hour < 12) return s.t('Good morning', 'காலை வணக்கம்');
    if (hour < 17) return s.t('Good afternoon', 'மதிய வணக்கம்');
    return s.t('Good evening', 'மாலை வணக்கம்');
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final s = AppStrings.of(context);
    final greeting = _greetingForHour(DateTime.now().hour, s);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$greeting,',
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                s.welcomeToCashora,
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3,
                  color: colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                s.welcomeSubtitle,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Tooltip(
          message: 'Open pre-visit checklist',
          child: InkWell(
            onTap: onChecklistTap,
            borderRadius: BorderRadius.circular(14),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: colorScheme.primary.withValues(alpha: 0.16),
                ),
              ),
              child: Icon(
                Icons.verified_user_rounded,
                color: colorScheme.primary,
                size: 26,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

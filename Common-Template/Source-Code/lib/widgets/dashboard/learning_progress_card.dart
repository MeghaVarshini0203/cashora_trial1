import 'package:material_ui/material_ui.dart';

import '../../core/localization/app_strings.dart';
import '../../core/theme/app_colors.dart';

/// Card displaying the user's ATM safety learning progress with linear bar.
class LearningProgressCard extends StatelessWidget {
  const LearningProgressCard({
    super.key,
    required this.guidesRead,
    required this.totalGuides,
    required this.checksDone,
    required this.totalChecks,
    required this.onContinueLearning,
  });

  final int guidesRead;
  final int totalGuides;
  final int checksDone;
  final int totalChecks;
  final VoidCallback onContinueLearning;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final s = AppStrings.of(context);
    final guidesRatio = totalGuides == 0 ? 0.0 : guidesRead / totalGuides;
    final percent = (guidesRatio * 100).round();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.school_outlined,
                    color: colorScheme.primary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.learningProgress,
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$guidesRead of $totalGuides safety guides completed',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '$percent%',
                  style: textTheme.titleSmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: guidesRatio,
                minHeight: 8,
                backgroundColor: colorScheme.primaryContainer,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  AppColors.primary,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Checklist readiness: $checksDone/$totalChecks',
                    style: textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: onContinueLearning,
                  child: Text(
                    guidesRead == totalGuides && totalGuides > 0
                        ? s.reviewGuides
                        : s.continueLearning,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

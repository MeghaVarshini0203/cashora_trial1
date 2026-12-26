import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/services/bookmark_service.dart';
import '../core/theme/app_colors.dart';
import '../data/fraud_data.dart';
import '../models/fraud_topic.dart';
import '../widgets/responsive_body.dart';

/// Detailed view explaining one ATM fraud threat with warning signs,
/// prevention tips, and a concrete real-world example.
class FraudDetailScreen extends StatelessWidget {
  const FraudDetailScreen({
    super.key,
    required this.topic,
  });

  final FraudTopic topic;

  Color _badgeBg(FraudRiskLevel level) {
    switch (level) {
      case FraudRiskLevel.critical:
        return AppColors.dangerContainer;
      case FraudRiskLevel.high:
        return AppColors.warningContainer;
      case FraudRiskLevel.common:
        return AppColors.primaryContainer;
    }
  }

  Color _badgeFg(FraudRiskLevel level) {
    switch (level) {
      case FraudRiskLevel.critical:
        return AppColors.danger;
      case FraudRiskLevel.high:
        return AppColors.warning;
      case FraudRiskLevel.common:
        return AppColors.primary;
    }
  }

  void _openTopic(BuildContext context, FraudTopic target) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => FraudDetailScreen(topic: target)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final index = FraudData.topics.indexWhere((t) => t.id == topic.id);
    final previous = index > 0 ? FraudData.topics[index - 1] : null;
    final next = index >= 0 && index < FraudData.topics.length - 1
        ? FraudData.topics[index + 1]
        : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(topic.title),
        actions: [
          ListenableBuilder(
            listenable: BookmarkService.instance,
            builder: (context, _) {
              final key = BookmarkService.fraudKey(topic.id);
              final saved = BookmarkService.instance.isBookmarked(key);
              return IconButton(
                tooltip: saved ? 'Remove bookmark' : 'Bookmark topic',
                icon: Icon(
                  saved
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: saved ? colorScheme.primary : null,
                ),
                onPressed: () => BookmarkService.instance.toggle(key),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveBody(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hero header card
                Card(
                  color: colorScheme.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: colorScheme.surface,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            topic.icon,
                            color: colorScheme.primary,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: _badgeBg(topic.riskLevel),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  topic.riskLevel.label.toUpperCase(),
                                  style: textTheme.labelSmall?.copyWith(
                                    color: _badgeFg(topic.riskLevel),
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.6,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                topic.title,
                                style: textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: colorScheme.onPrimaryContainer,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                topic.explanation,
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onPrimaryContainer,
                                  height: 1.45,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.sectionSpacing),

                // Warning signs
                Row(
                  children: [
                    const Icon(
                      Icons.warning_amber_rounded,
                      color: AppColors.warning,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Warning signs',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Card(
                  color: AppColors.warningContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: topic.warningSigns
                          .map(
                            (sign) => Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons.error_outline_rounded,
                                    color: AppColors.warning,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      sign,
                                      style: textTheme.bodySmall?.copyWith(
                                        color: colorScheme.onSurface,
                                        height: 1.4,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.sectionSpacing),

                // Prevention tips
                Row(
                  children: [
                    const Icon(
                      Icons.verified_user_outlined,
                      color: AppColors.success,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Prevention tips',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Card(
                  color: AppColors.successContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: topic.preventionTips
                          .map(
                            (tip) => Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons.check_circle_outline_rounded,
                                    color: AppColors.success,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      tip,
                                      style: textTheme.bodySmall?.copyWith(
                                        color: colorScheme.onSurface,
                                        height: 1.4,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.sectionSpacing),

                // Real-world example
                Text(
                  topic.exampleTitle,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            Icons.menu_book_outlined,
                            color: colorScheme.primary,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            topic.exampleScenario,
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurface,
                              height: 1.45,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.sectionSpacing),

                // Previous / Next navigation
                Row(
                  children: [
                    if (previous != null)
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _openTopic(context, previous),
                          icon: const Icon(Icons.arrow_back_rounded, size: 18),
                          label: Text(
                            previous.title,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    if (previous != null && next != null)
                      const SizedBox(width: 10),
                    if (next != null)
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () => _openTopic(context, next),
                          icon: const Icon(
                            Icons.arrow_forward_rounded,
                            size: 18,
                          ),
                          label: Text(
                            next.title,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

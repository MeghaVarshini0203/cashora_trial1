import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/services/bookmark_service.dart';
import '../core/theme/app_colors.dart';
import '../data/atm_guide_data.dart';
import '../models/atm_guide_module.dart';
import '../widgets/guide_illustration.dart';
import '../widgets/responsive_body.dart';

/// Detailed lesson view for a single ATM Safety Guide stage with illustration,
/// explanation, safe vs. risky examples, practical tips, and stage navigation.
class SafetyGuideDetailScreen extends StatelessWidget {
  const SafetyGuideDetailScreen({
    super.key,
    required this.module,
  });

  final AtmGuideModule module;

  void _openModule(BuildContext context, AtmGuideModule target) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => SafetyGuideDetailScreen(module: target),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final index = AtmGuideData.modules.indexWhere((m) => m.id == module.id);
    final previous = index > 0 ? AtmGuideData.modules[index - 1] : null;
    final next = index >= 0 && index < AtmGuideData.modules.length - 1
        ? AtmGuideData.modules[index + 1]
        : null;

    return Scaffold(
      appBar: AppBar(
        title: Text('Stage ${module.stageNumber}: ${module.shortTitle}'),
        actions: [
          ListenableBuilder(
            listenable: BookmarkService.instance,
            builder: (context, _) {
              final key = BookmarkService.guideKey(module.id);
              final saved = BookmarkService.instance.isBookmarked(key);
              return IconButton(
                tooltip: saved ? 'Remove bookmark' : 'Bookmark guide',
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
                // Illustration hero
                GuideIllustration(
                  primaryIcon: module.primaryIcon,
                  accentIconLeft: module.accentIconLeft,
                  accentIconRight: module.accentIconRight,
                  stageNumber: module.stageNumber,
                ),
                const SizedBox(height: 18),

                // Title & read time
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        module.title,
                        style: textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        module.readTime,
                        style: textTheme.labelSmall?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Explanation section
                Text(
                  'Why it matters',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      module.explanation,
                      style: textTheme.bodyMedium?.copyWith(
                        height: 1.5,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.sectionSpacing),

                // Examples section
                Text(
                  'Real-world examples',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                ...module.examples.map(
                  (example) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      color: example.isSafe
                          ? AppColors.successContainer
                          : AppColors.dangerContainer,
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              example.isSafe
                                  ? Icons.check_circle_rounded
                                  : Icons.warning_amber_rounded,
                              color: example.isSafe
                                  ? AppColors.success
                                  : AppColors.danger,
                              size: 22,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    example.title,
                                    style: textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: example.isSafe
                                          ? AppColors.success
                                          : AppColors.danger,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    example.scenario,
                                    style: textTheme.bodySmall?.copyWith(
                                      color: colorScheme.onSurface,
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
                  ),
                ),
                const SizedBox(height: AppConstants.sectionSpacing - 10),

                // Practical tips section
                Text(
                  'Practical tips',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: module.practicalTips
                          .asMap()
                          .entries
                          .map((entry) => Padding(
                                padding: EdgeInsets.only(
                                  bottom: entry.key ==
                                          module.practicalTips.length - 1
                                      ? 0
                                      : 12,
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 24,
                                      height: 24,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: colorScheme.primaryContainer,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Text(
                                        '${entry.key + 1}',
                                        style: TextStyle(
                                          color: colorScheme.primary,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        entry.value,
                                        style: textTheme.bodyMedium?.copyWith(
                                          height: 1.4,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ))
                          .toList(),
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.sectionSpacing),

                // Previous / Next stage navigation
                Row(
                  children: [
                    if (previous != null)
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _openModule(context, previous),
                          icon: const Icon(Icons.arrow_back_rounded, size: 18),
                          label: Text(
                            previous.shortTitle,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    if (previous != null && next != null)
                      const SizedBox(width: 10),
                    if (next != null)
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () => _openModule(context, next),
                          icon: const Icon(
                            Icons.arrow_forward_rounded,
                            size: 18,
                          ),
                          label: Text(
                            next.shortTitle,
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

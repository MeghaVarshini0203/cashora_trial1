import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/services/daily_challenge_service.dart';
import '../core/services/quiz_history_service.dart';
import '../core/services/safety_progress_service.dart';
import '../core/theme/app_colors.dart';
import '../widgets/progress_charts.dart';
import '../widgets/responsive_body.dart';
import '../widgets/section_header.dart';

/// Unified Learning Progress dashboard displaying completed topics, quiz scores,
/// checklist readiness, daily challenge streaks, statistics and visual charts.
class LearningProgressScreen extends StatefulWidget {
  const LearningProgressScreen({super.key});

  @override
  State<LearningProgressScreen> createState() => _LearningProgressScreenState();
}

class _LearningProgressScreenState extends State<LearningProgressScreen> {
  final SafetyProgressService _progress = SafetyProgressService.instance;
  final QuizHistoryService _quizHistory = QuizHistoryService.instance;
  final DailyChallengeService _daily = DailyChallengeService.instance;

  @override
  void initState() {
    super.initState();
    _progress.load();
    _quizHistory.load();
    _daily.load();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Learning Progress')),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: Listenable.merge([_progress, _quizHistory, _daily]),
          builder: (context, _) {
            final guidesPct = (_progress.guidesProgress * 100).round();
            final checksPct = (_progress.checklistProgress * 100).round();
            final quizPct = _quizHistory.bestPercentage;
            final dailyPct =
                (_daily.totalDaysCompleted >= 7 ? 100 : (_daily.totalDaysCompleted / 7 * 100).round());
            final overallPct =
                ((guidesPct + checksPct + quizPct + dailyPct) / 4).round();

            return SingleChildScrollView(
              child: ResponsiveBody(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Donut overview card
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            ProgressDonutChart(
                              percentage: overallPct,
                              label: 'Overall',
                            ),
                            const SizedBox(height: 12),
                            Text(
                              _progress.scoreLabel,
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'All progress is stored locally on this device.',
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppConstants.sectionSpacing),

                    // Bar chart breakdown
                    const SectionHeader(title: 'Progress breakdown'),
                    const SizedBox(height: 10),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: ProgressBarChart(
                          items: [
                            ProgressBarDatum(
                              label: 'Guides',
                              percentage: guidesPct,
                              color: AppColors.primary,
                            ),
                            ProgressBarDatum(
                              label: 'Checklist',
                              percentage: checksPct,
                              color: AppColors.success,
                            ),
                            ProgressBarDatum(
                              label: 'Quiz Best',
                              percentage: quizPct,
                              color: const Color(0xFF5B9BD5),
                            ),
                            ProgressBarDatum(
                              label: 'Streak',
                              percentage: dailyPct,
                              color: AppColors.warning,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppConstants.sectionSpacing),

                    // Detailed statistics grid
                    const SectionHeader(title: 'Statistics'),
                    const SizedBox(height: 10),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 1.5,
                      children: [
                        _StatTile(
                          icon: Icons.menu_book_outlined,
                          label: 'Topics completed',
                          value:
                              '${_progress.guidesReadCount}/${_progress.totalGuides}',
                        ),
                        _StatTile(
                          icon: Icons.checklist_rounded,
                          label: 'Checklist score',
                          value:
                              '${_progress.checklistCompletedCount}/${_progress.totalChecklistItems}',
                        ),
                        _StatTile(
                          icon: Icons.quiz_outlined,
                          label: 'Quiz attempts',
                          value: '${_quizHistory.totalAttempts} (Best $quizPct%)',
                        ),
                        _StatTile(
                          icon: Icons.local_fire_department_outlined,
                          label: 'Daily challenges',
                          value: '${_daily.totalPoints} pts • ${_daily.currentStreak}d',
                        ),
                      ],
                    ),
                    const SizedBox(height: AppConstants.sectionSpacing),

                    // Recent quiz trend
                    const SectionHeader(title: 'Recent quiz scores'),
                    const SizedBox(height: 8),
                    if (_quizHistory.attempts.isEmpty)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            'No quiz attempts yet. Complete a quiz to chart your scores here.',
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      )
                    else
                      ..._quizHistory.attempts.take(5).map(
                            (attempt) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Card(
                                child: ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor: colorScheme.primaryContainer,
                                    child: Text(
                                      '${attempt.percentage}%',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        color: colorScheme.primary,
                                      ),
                                    ),
                                  ),
                                  title: Text(
                                    '${attempt.difficultyLabel} Quiz',
                                    style: textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  subtitle: Text(
                                    '${attempt.score}/${attempt.totalQuestions} correct',
                                    style: textTheme.bodySmall?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: colorScheme.primary, size: 20),
            const SizedBox(height: 6),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.labelSmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

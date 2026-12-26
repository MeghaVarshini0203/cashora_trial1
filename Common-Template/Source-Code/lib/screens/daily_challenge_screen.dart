import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/services/daily_challenge_service.dart';
import '../core/theme/app_colors.dart';
import '../data/daily_challenge_data.dart';
import '../models/daily_challenge.dart';
import '../widgets/responsive_body.dart';
import '../widgets/section_header.dart';

/// Daily ATM safety questions and practical tasks with points, streaks,
/// reward badges, local persistence, and duplicate-reward prevention.
class DailyChallengeScreen extends StatefulWidget {
  const DailyChallengeScreen({super.key});

  @override
  State<DailyChallengeScreen> createState() => _DailyChallengeScreenState();
}

class _DailyChallengeScreenState extends State<DailyChallengeScreen> {
  final DailyChallengeService _service = DailyChallengeService.instance;
  int? _selectedOption;
  String? _questionFeedback;

  @override
  void initState() {
    super.initState();
    _service.load();
  }

  Future<void> _answerQuestion(
    DailyChallengeItem question,
    int optionIndex,
  ) async {
    if (_service.isCompleted(question.id)) return;
    setState(() => _selectedOption = optionIndex);

    final isCorrect = optionIndex == question.correctOptionIndex;
    if (isCorrect) {
      final awarded = await _service.completeItem(question);
      if (!mounted) return;
      setState(() {
        _questionFeedback = awarded
            ? 'Correct! +${question.points} points earned.'
            : 'Already completed today.';
      });
    } else {
      setState(() {
        _questionFeedback = 'Not quite — try another answer.';
      });
    }
  }

  Future<void> _toggleTask(DailyChallengeItem task) async {
    final awarded = await _service.completeItem(task);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          awarded
              ? 'Task completed! +${task.points} points earned.'
              : 'Already completed today — no duplicate reward.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final today = DateTime.now();
    final question = DailyChallengeData.questionForDate(today);
    final tasks = DailyChallengeData.tasksForDate(today);

    return Scaffold(
      appBar: AppBar(title: const Text('Daily Challenge')),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _service,
          builder: (context, _) {
            final qDone = _service.isCompleted(question.id);
            final allDone = _service.isAllCompletedForDate(today);
            final doneCount = [question, ...tasks]
                .where((item) => _service.isCompleted(item.id))
                .length;
            final totalCount = 1 + tasks.length;

            return SingleChildScrollView(
              child: ResponsiveBody(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Hero stats card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.primary, Color(0xFF4B89C8)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.local_fire_department_rounded,
                                color: Colors.white,
                                size: 28,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  allDone
                                      ? 'Today\'s challenge complete!'
                                      : '$doneCount of $totalCount completed today',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _Metric(
                                value: '${_service.totalPoints}',
                                label: 'Points',
                              ),
                              _Metric(
                                value: '${_service.currentStreak}d',
                                label: 'Streak',
                              ),
                              _Metric(
                                value: '${_service.bestStreak}d',
                                label: 'Best',
                              ),
                              _Metric(
                                value: '${_service.unlockedRewardsCount()}/${DailyChallengeData.rewards.length}',
                                label: 'Rewards',
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: doneCount / totalCount,
                              minHeight: 7,
                              backgroundColor:
                                  Colors.white.withValues(alpha: 0.25),
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                          ),
                          if (_service.rewardClaimedToday) ...[
                            const SizedBox(height: 10),
                            const Text(
                              'Daily bonus (+30 pts) claimed for today',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: AppConstants.sectionSpacing),

                    // Daily Question
                    SectionHeader(
                      title: 'Today\'s safety question',
                      actionLabel: qDone ? 'Completed' : '+${question.points} pts',
                      onAction: null,
                    ),
                    const SizedBox(height: 8),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              question.description,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 12),
                            ...question.options.asMap().entries.map((entry) {
                              final idx = entry.key;
                              final isCorrect =
                                  idx == question.correctOptionIndex;
                              final showGreen = qDone && isCorrect;
                              final showRed =
                                  !qDone && _selectedOption == idx && !isCorrect;

                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: InkWell(
                                  onTap: qDone
                                      ? null
                                      : () => _answerQuestion(question, idx),
                                  borderRadius: BorderRadius.circular(12),
                                  child: Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: showGreen
                                          ? AppColors.successContainer
                                          : showRed
                                              ? AppColors.dangerContainer
                                              : colorScheme.surface,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: showGreen
                                            ? AppColors.success
                                            : showRed
                                                ? AppColors.danger
                                                : colorScheme.outline,
                                      ),
                                    ),
                                    child: Text(
                                      entry.value,
                                      style: textTheme.bodySmall?.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                            if (_questionFeedback != null || qDone) ...[
                              const SizedBox(height: 4),
                              Text(
                                qDone
                                    ? (question.explanation ?? 'Completed today.')
                                    : _questionFeedback!,
                                style: textTheme.bodySmall?.copyWith(
                                  color: qDone
                                      ? AppColors.success
                                      : colorScheme.primary,
                                  fontWeight: FontWeight.w600,
                                  height: 1.35,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppConstants.sectionSpacing),

                    // Daily Tasks
                    const SectionHeader(title: 'Today\'s practical tasks'),
                    const SizedBox(height: 8),
                    ...tasks.map((task) {
                      final done = _service.isCompleted(task.id);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Card(
                          child: CheckboxListTile(
                            value: done,
                            onChanged: done ? null : (_) => _toggleTask(task),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                AppConstants.cardRadius,
                              ),
                            ),
                            controlAffinity: ListTileControlAffinity.leading,
                            title: Text(
                              task.title,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                decoration:
                                    done ? TextDecoration.lineThrough : null,
                              ),
                            ),
                            subtitle: Text(
                              '${task.description} (+${task.points} pts)',
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: AppConstants.sectionSpacing - 6),

                    // Rewards & Milestones
                    const SectionHeader(title: 'Rewards & badges'),
                    const SizedBox(height: 8),
                    ...DailyChallengeData.rewards.map((reward) {
                      final unlocked = _service.isRewardUnlocked(reward);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Card(
                          color: unlocked
                              ? AppColors.successContainer
                              : colorScheme.surface,
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: unlocked
                                  ? AppColors.success
                                  : colorScheme.primaryContainer,
                              child: Icon(
                                unlocked
                                    ? Icons.workspace_premium_rounded
                                    : Icons.lock_outline_rounded,
                                color: unlocked
                                    ? Colors.white
                                    : colorScheme.primary,
                                size: 20,
                              ),
                            ),
                            title: Text(
                              reward.title,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            subtitle: Text(
                              reward.requirement,
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                            trailing: Text(
                              unlocked ? 'Unlocked' : 'Locked',
                              style: textTheme.labelSmall?.copyWith(
                                color: unlocked
                                    ? AppColors.success
                                    : colorScheme.onSurfaceVariant,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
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

class _Metric extends StatelessWidget {
  const _Metric({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.85),
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}

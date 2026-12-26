import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/localization/app_strings.dart';
import '../core/services/quiz_history_service.dart';
import '../core/theme/app_colors.dart';
import '../data/quiz_data.dart';
import '../models/quiz_models.dart';
import '../widgets/responsive_body.dart';
import '../widgets/section_header.dart';

enum _QuizPhase { lobby, active, results }

/// Interactive ATM safety quiz with 36 MCQs across Easy, Medium and Hard levels,
/// randomisation, instant feedback, explanations, results, retry and local history.
class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    this.shuffleQuestions = true,
  });

  /// Defaults to `true` for real gameplay randomisation; tests may set `false`
  /// for deterministic ordering.
  final bool shuffleQuestions;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final QuizHistoryService _history = QuizHistoryService.instance;

  _QuizPhase _phase = _QuizPhase.lobby;
  QuizDifficulty? _selectedDifficulty;
  int? _questionLimit = 10;

  List<QuizSessionItem> _session = const <QuizSessionItem>[];
  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;

  @override
  void initState() {
    super.initState();
    _history.load();
  }

  String get _difficultyLabel => _selectedDifficulty?.label ?? 'Mixed';

  void _startQuiz([QuizDifficulty? overrideDifficulty]) {
    if (overrideDifficulty != null || _phase == _QuizPhase.lobby) {
      if (overrideDifficulty != null) {
        _selectedDifficulty = overrideDifficulty;
      }
    }

    final session = QuizData.buildSession(
      difficulty: _selectedDifficulty,
      maxQuestions: _questionLimit,
      shuffle: widget.shuffleQuestions,
    );

    setState(() {
      _session = session;
      _currentIndex = 0;
      _selectedOption = null;
      _score = 0;
      _phase = _QuizPhase.active;
    });
  }

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      if (index == _session[_currentIndex].correctOptionIndex) {
        _score++;
      }
    });
  }

  Future<void> _nextQuestion() async {
    if (_currentIndex < _session.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
      return;
    }

    await _history.recordAttempt(
      difficultyLabel: _difficultyLabel,
      score: _score,
      totalQuestions: _session.length,
    );
    if (!mounted) return;
    setState(() => _phase = _QuizPhase.results);
  }

  void _returnToLobby() {
    setState(() {
      _phase = _QuizPhase.lobby;
      _selectedOption = null;
    });
  }

  Future<void> _confirmQuit() async {
    final quit = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Leave current quiz?'),
        content: const Text(
          'Your progress in this attempt will not be saved to quiz history.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Keep going'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Leave'),
          ),
        ],
      ),
    );
    if (quit == true) {
      _returnToLobby();
    }
  }

  Future<void> _confirmClearHistory() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Clear quiz history?'),
        content: const Text(
          'All locally saved past quiz scores will be removed from this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.danger,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await _history.clearHistory();
    }
  }

  Color _difficultyBg(QuizDifficulty level) {
    switch (level) {
      case QuizDifficulty.easy:
        return AppColors.successContainer;
      case QuizDifficulty.medium:
        return AppColors.warningContainer;
      case QuizDifficulty.hard:
        return AppColors.dangerContainer;
    }
  }

  Color _difficultyFg(QuizDifficulty level) {
    switch (level) {
      case QuizDifficulty.easy:
        return AppColors.success;
      case QuizDifficulty.medium:
        return AppColors.warning;
      case QuizDifficulty.hard:
        return AppColors.danger;
    }
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');
    return '$day/$month/${date.year} • $hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    switch (_phase) {
      case _QuizPhase.lobby:
        return _buildLobby(context);
      case _QuizPhase.active:
        return _buildActiveQuiz(context);
      case _QuizPhase.results:
        return _buildResults(context);
    }
  }

  Widget _buildLobby(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final s = AppStrings.of(context);
    final easyCount = QuizData.questions
        .where((q) => q.difficulty == QuizDifficulty.easy)
        .length;
    final mediumCount = QuizData.questions
        .where((q) => q.difficulty == QuizDifficulty.medium)
        .length;
    final hardCount = QuizData.questions
        .where((q) => q.difficulty == QuizDifficulty.hard)
        .length;

    return SafeArea(
      child: ListenableBuilder(
        listenable: _history,
        builder: (context, _) {
          final attempts = _history.attempts;
          return SingleChildScrollView(
            child: ResponsiveBody(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Quiz bank banner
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
                            Container(
                              padding: const EdgeInsets.all(9),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.quiz_rounded,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'ATM Safety Quiz',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    '${QuizData.questions.length} MCQs • Easy, Medium & Hard',
                                    style: TextStyle(
                                      color:
                                          Colors.white.withValues(alpha: 0.9),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            _BannerStat(
                              label: 'Attempts',
                              value: '${_history.totalAttempts}',
                            ),
                            const SizedBox(width: 18),
                            _BannerStat(
                              label: 'Best score',
                              value: '${_history.bestPercentage}%',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppConstants.sectionSpacing),

                  // Difficulty selector
                  const SectionHeader(title: 'Choose difficulty'),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ChoiceChip(
                        label: Text('Mixed (${QuizData.questions.length})'),
                        selected: _selectedDifficulty == null,
                        onSelected: (_) =>
                            setState(() => _selectedDifficulty = null),
                      ),
                      ChoiceChip(
                        label: Text('Easy ($easyCount)'),
                        selected: _selectedDifficulty == QuizDifficulty.easy,
                        onSelected: (_) => setState(
                          () => _selectedDifficulty = QuizDifficulty.easy,
                        ),
                      ),
                      ChoiceChip(
                        label: Text('Medium ($mediumCount)'),
                        selected: _selectedDifficulty == QuizDifficulty.medium,
                        onSelected: (_) => setState(
                          () => _selectedDifficulty = QuizDifficulty.medium,
                        ),
                      ),
                      ChoiceChip(
                        label: Text('Hard ($hardCount)'),
                        selected: _selectedDifficulty == QuizDifficulty.hard,
                        onSelected: (_) => setState(
                          () => _selectedDifficulty = QuizDifficulty.hard,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // Session length selector
                  const SectionHeader(title: 'Questions per session'),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ChoiceChip(
                        label: const Text('5 Questions'),
                        selected: _questionLimit == 5,
                        onSelected: (_) => setState(() => _questionLimit = 5),
                      ),
                      ChoiceChip(
                        label: const Text('10 Questions'),
                        selected: _questionLimit == 10,
                        onSelected: (_) => setState(() => _questionLimit = 10),
                      ),
                      ChoiceChip(
                        label: const Text('All'),
                        selected: _questionLimit == null,
                        onSelected: (_) =>
                            setState(() => _questionLimit = null),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () => _startQuiz(),
                      icon: const Icon(Icons.play_arrow_rounded, size: 20),
                      label: Text(s.startQuiz),
                    ),
                  ),
                  const SizedBox(height: AppConstants.sectionSpacing),

                  // Locally saved history
                  SectionHeader(
                    title: 'Recent history',
                    actionLabel: attempts.isEmpty ? null : 'Clear',
                    onAction: attempts.isEmpty ? null : _confirmClearHistory,
                  ),
                  const SizedBox(height: 8),
                  if (attempts.isEmpty)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Row(
                          children: [
                            Icon(
                              Icons.history_rounded,
                              color: colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'No completed attempts yet. Finish a quiz to save your score locally.',
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ...attempts.take(10).map((record) {
                      final passed = record.percentage >= 70;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Card(
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: passed
                                  ? AppColors.successContainer
                                  : colorScheme.primaryContainer,
                              child: Text(
                                '${record.percentage}%',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: passed
                                      ? AppColors.success
                                      : colorScheme.primary,
                                ),
                              ),
                            ),
                            title: Text(
                              '${record.difficultyLabel} • ${record.score}/${record.totalQuestions} correct',
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Text(
                              _formatDate(record.completedAt),
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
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
    );
  }

  Widget _buildActiveQuiz(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final item = _session[_currentIndex];
    final question = item.question;
    final progress = (_currentIndex + 1) / _session.length;
    final hasAnswered = _selectedOption != null;

    return SafeArea(
      child: SingleChildScrollView(
        child: ResponsiveBody(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Progress & exit row
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: _difficultyBg(question.difficulty),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      question.difficulty.label.toUpperCase(),
                      style: TextStyle(
                        color: _difficultyFg(question.difficulty),
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Question ${_currentIndex + 1} of ${_session.length}',
                      style: textTheme.labelLarge?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Text(
                    'Score: $_score',
                    style: textTheme.labelLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Quit quiz',
                    onPressed: _confirmQuit,
                    icon: const Icon(Icons.close_rounded, size: 20),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 7,
                  backgroundColor: colorScheme.primaryContainer,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    colorScheme.primary,
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // Question prompt
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Text(
                    question.question,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      height: 1.35,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Four options with instant feedback
              ...item.shuffledOptions.asMap().entries.map((entry) {
                final index = entry.key;
                final option = entry.value;
                final isSelected = _selectedOption == index;
                final isCorrect = index == item.correctOptionIndex;

                Color borderColor = colorScheme.outline;
                Color bgColor = colorScheme.surface;
                IconData? trailingIcon;
                Color? trailingColor;

                if (hasAnswered) {
                  if (isCorrect) {
                    borderColor = AppColors.success;
                    bgColor = AppColors.successContainer;
                    trailingIcon = Icons.check_circle_rounded;
                    trailingColor = AppColors.success;
                  } else if (isSelected) {
                    borderColor = AppColors.danger;
                    bgColor = AppColors.dangerContainer;
                    trailingIcon = Icons.cancel_rounded;
                    trailingColor = AppColors.danger;
                  }
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Material(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(
                      AppConstants.cardRadius,
                    ),
                    child: InkWell(
                      key: ValueKey<String>('quiz-option-$index'),
                      onTap: () => _selectOption(index),
                      borderRadius: BorderRadius.circular(
                        AppConstants.cardRadius,
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            AppConstants.cardRadius,
                          ),
                          border: Border.all(
                            color: borderColor,
                            width: hasAnswered && (isCorrect || isSelected)
                                ? 1.5
                                : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                option,
                                style: textTheme.bodyMedium?.copyWith(
                                  fontWeight: isSelected || isCorrect
                                      ? FontWeight.w600
                                      : FontWeight.w500,
                                ),
                              ),
                            ),
                            if (trailingIcon != null) ...[
                              const SizedBox(width: 8),
                              Icon(trailingIcon, color: trailingColor, size: 20),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),

              if (hasAnswered) ...[
                const SizedBox(height: 6),
                Card(
                  color: colorScheme.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          color: colorScheme.primary,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _selectedOption == item.correctOptionIndex
                                    ? 'Correct!'
                                    : 'Not quite — here is why:',
                                style: textTheme.labelLarge?.copyWith(
                                  color: colorScheme.onPrimaryContainer,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                question.explanation,
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onPrimaryContainer,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _nextQuestion,
                    icon: Icon(
                      _currentIndex < _session.length - 1
                          ? Icons.arrow_forward_rounded
                          : Icons.check_rounded,
                      size: 18,
                    ),
                    label: Text(
                      _currentIndex < _session.length - 1
                          ? AppStrings.of(context).nextQuestion
                          : AppStrings.of(context).viewResults,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResults(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final total = _session.length;
    final ratio = total == 0 ? 0.0 : _score / total;
    final percent = (ratio * 100).round();
    final passed = percent >= 70;

    return SafeArea(
      child: SingleChildScrollView(
        child: ResponsiveBody(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  SizedBox(
                    width: 104,
                    height: 104,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        CircularProgressIndicator(
                          value: ratio,
                          strokeWidth: 9,
                          backgroundColor: colorScheme.primaryContainer,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            passed ? AppColors.success : AppColors.primary,
                          ),
                          strokeCap: StrokeCap.round,
                        ),
                        Center(
                          child: Text(
                            '$percent%',
                            style: textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: passed
                                  ? AppColors.success
                                  : colorScheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    passed ? 'Great safety instincts!' : 'Keep practicing',
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '$_difficultyLabel • $_score out of $total correct',
                    style: textTheme.titleMedium?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    passed
                        ? 'Your attempt has been saved to quiz history on this device.'
                        : 'Review the Learn guides and Banking Rights section, then retry to raise your score.',
                    textAlign: TextAlign.center,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () => _startQuiz(),
                      icon: const Icon(Icons.replay_rounded, size: 18),
                      label: Text(AppStrings.of(context).retryQuiz),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _returnToLobby,
                      icon: const Icon(Icons.tune_rounded, size: 18),
                      label: const Text('Change level & view history'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BannerStat extends StatelessWidget {
  const _BannerStat({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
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

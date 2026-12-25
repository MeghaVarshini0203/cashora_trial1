import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../widgets/responsive_body.dart';

class _QuizQuestion {
  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

/// Interactive ATM safety knowledge quiz tab preserving progress across switches.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const List<_QuizQuestion> _questions = [
    _QuizQuestion(
      question:
          'What should you do if the ATM card slot looks loose or bulky?',
      options: [
        'Push your card in harder',
        'Leave immediately and notify the bank',
        'Ask a nearby stranger to test it',
        'Cover the slot with your hand',
      ],
      correctIndex: 1,
      explanation:
          'A loose or bulky bezel may be a card skimmer. Avoid using the machine and alert the bank.',
    ),
    _QuizQuestion(
      question: 'When entering your ATM PIN, what is the safest habit?',
      options: [
        'Type quickly without looking',
        'Say the digits softly to stay focused',
        'Shield the keypad with your free hand',
        'Wait until someone stands beside you',
      ],
      correctIndex: 2,
      explanation:
          'Covering the keypad blocks both shoulder-surfers and hidden pinhole cameras.',
    ),
    _QuizQuestion(
      question: 'A stranger offers to help when your card appears stuck. You should:',
      options: [
        'Politely decline and contact your bank directly',
        'Give them your PIN so they can press Cancel',
        'Step away and let them try the keypad',
        'Share your phone number with them',
      ],
      correctIndex: 0,
      explanation:
          'Unsolicited help is a common distraction scam. Never share your PIN or hand over control.',
    ),
    _QuizQuestion(
      question: 'After withdrawing cash from an ATM, what comes first?',
      options: [
        'Count every bill slowly at the machine',
        'Leave your receipt inside the dispenser',
        'Put your card and cash away safely before leaving',
        'Walk away while the menu is still open',
      ],
      correctIndex: 2,
      explanation:
          'Wait for the welcome screen, tuck your card and cash securely away, then leave calmly.',
    ),
    _QuizQuestion(
      question: 'Which ATM location is generally safest to use?',
      options: [
        'An isolated kiosk in an unlit alley',
        'A well-lit bank branch ATM with visible cameras',
        'A broken machine outside an empty building',
        'Any machine with handwritten instructions taped on',
      ],
      correctIndex: 1,
      explanation:
          'Well-lit, staffed, or busy bank branch ATMs lower the risk of tampering and personal threats.',
    ),
  ];

  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;
  bool _finished = false;

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      if (index == _questions[_currentIndex].correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      if (_currentIndex < _questions.length - 1) {
        _currentIndex++;
        _selectedOption = null;
      } else {
        _finished = true;
      }
    });
  }

  void _restartQuiz() {
    setState(() {
      _currentIndex = 0;
      _selectedOption = null;
      _score = 0;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    if (_finished) {
      final passed = _score >= 4;
      return SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveBody(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: passed
                            ? AppColors.successContainer
                            : colorScheme.primaryContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        passed
                            ? Icons.workspace_premium_rounded
                            : Icons.quiz_rounded,
                        color:
                            passed ? AppColors.success : colorScheme.primary,
                        size: 36,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      passed ? 'Great safety instincts!' : 'Good practice run',
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'You scored $_score out of ${_questions.length}',
                      style: textTheme.titleMedium?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      passed
                          ? 'You know how to spot skimmers, protect your PIN, and leave safely.'
                          : 'Review the Learn guides to strengthen your ATM safety habits and try again.',
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: _restartQuiz,
                        icon: const Icon(Icons.replay_rounded, size: 18),
                        label: const Text('Retake quiz'),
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

    final question = _questions[_currentIndex];
    final progress = (_currentIndex + 1) / _questions.length;
    final hasAnswered = _selectedOption != null;

    return SafeArea(
      child: SingleChildScrollView(
        child: ResponsiveBody(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Progress indicator header
              Row(
                children: [
                  Text(
                    'Question ${_currentIndex + 1} of ${_questions.length}',
                    style: textTheme.labelLarge?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Score: $_score',
                    style: textTheme.labelLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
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

              // Question card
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

              // Options
              ...question.options.asMap().entries.map((entry) {
                final index = entry.key;
                final option = entry.value;
                final isSelected = _selectedOption == index;
                final isCorrect = index == question.correctIndex;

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
                          child: Text(
                            question.explanation,
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onPrimaryContainer,
                              height: 1.4,
                            ),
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
                      _currentIndex < _questions.length - 1
                          ? Icons.arrow_forward_rounded
                          : Icons.check_rounded,
                      size: 18,
                    ),
                    label: Text(
                      _currentIndex < _questions.length - 1
                          ? 'Next question'
                          : 'View results',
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
}

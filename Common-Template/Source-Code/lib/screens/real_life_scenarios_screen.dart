import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../data/real_life_scenario_data.dart';
import '../models/real_life_scenario.dart';
import '../widgets/responsive_body.dart';

/// Interactive real-life ATM safety scenarios with selectable responses,
/// instant feedback, and detailed explanations.
class RealLifeScenariosScreen extends StatefulWidget {
  const RealLifeScenariosScreen({super.key});

  @override
  State<RealLifeScenariosScreen> createState() =>
      _RealLifeScenariosScreenState();
}

class _RealLifeScenariosScreenState extends State<RealLifeScenariosScreen> {
  final Map<String, int> _answers = <String, int>{};

  int get _correctCount {
    var count = 0;
    for (final s in RealLifeScenarioData.scenarios) {
      if (_answers[s.id] == s.correctIndex) count++;
    }
    return count;
  }

  void _openScenario(RealLifeScenario scenario) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => _ScenarioPracticeScreen(
          scenario: scenario,
          initialSelection: _answers[scenario.id],
          onAnswered: (idx) => setState(() => _answers[scenario.id] = idx),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final total = RealLifeScenarioData.scenarios.length;

    return Scaffold(
      appBar: AppBar(title: const Text('Real-Life Scenarios')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveBody(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  color: colorScheme.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Icon(
                          Icons.psychology_outlined,
                          color: colorScheme.primary,
                          size: 28,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Practice real ATM moments',
                                style: textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: colorScheme.onPrimaryContainer,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Solved: ${_answers.length}/$total • Correct: $_correctCount/$total',
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onPrimaryContainer,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                ...RealLifeScenarioData.scenarios.map((scenario) {
                  final picked = _answers[scenario.id];
                  final isDone = picked != null;
                  final isRight = picked == scenario.correctIndex;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => _openScenario(scenario),
                        borderRadius:
                            BorderRadius.circular(AppConstants.cardRadius),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: isDone
                                      ? (isRight
                                          ? AppColors.successContainer
                                          : AppColors.warningContainer)
                                      : colorScheme.primaryContainer,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  isDone
                                      ? (isRight
                                          ? Icons.check_circle_rounded
                                          : Icons.info_outline_rounded)
                                      : scenario.icon,
                                  color: isDone
                                      ? (isRight
                                          ? AppColors.success
                                          : AppColors.warning)
                                      : colorScheme.primary,
                                  size: 22,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      scenario.category.toUpperCase(),
                                      style: textTheme.labelSmall?.copyWith(
                                        color: colorScheme.primary,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 0.5,
                                        fontSize: 10,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      scenario.title,
                                      style: textTheme.titleSmall?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      scenario.situation,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: textTheme.bodySmall?.copyWith(
                                        color: colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right_rounded),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ScenarioPracticeScreen extends StatefulWidget {
  const _ScenarioPracticeScreen({
    required this.scenario,
    required this.onAnswered,
    this.initialSelection,
  });

  final RealLifeScenario scenario;
  final ValueChanged<int> onAnswered;
  final int? initialSelection;

  @override
  State<_ScenarioPracticeScreen> createState() =>
      _ScenarioPracticeScreenState();
}

class _ScenarioPracticeScreenState extends State<_ScenarioPracticeScreen> {
  int? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.initialSelection;
  }

  void _pick(int index) {
    setState(() => _selected = index);
    widget.onAnswered(index);
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.scenario;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final answered = _selected != null;

    return Scaffold(
      appBar: AppBar(title: Text(s.category)),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveBody(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  color: colorScheme.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.title,
                          style: textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: colorScheme.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          s.situation,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onPrimaryContainer,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'What is the safest response?',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                ...s.options.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final isCorrect = idx == s.correctIndex;
                  final isPicked = _selected == idx;

                  Color bg = colorScheme.surface;
                  Color border = colorScheme.outline;
                  IconData? icon;
                  Color? iconColor;

                  if (answered) {
                    if (isCorrect) {
                      bg = AppColors.successContainer;
                      border = AppColors.success;
                      icon = Icons.check_circle_rounded;
                      iconColor = AppColors.success;
                    } else if (isPicked) {
                      bg = AppColors.dangerContainer;
                      border = AppColors.danger;
                      icon = Icons.cancel_rounded;
                      iconColor = AppColors.danger;
                    }
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: InkWell(
                      onTap: () => _pick(idx),
                      borderRadius:
                          BorderRadius.circular(AppConstants.cardRadius),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: bg,
                          borderRadius:
                              BorderRadius.circular(AppConstants.cardRadius),
                          border: Border.all(
                            color: border,
                            width: answered && (isCorrect || isPicked) ? 1.5 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                entry.value,
                                style: textTheme.bodyMedium?.copyWith(
                                  fontWeight: isPicked || isCorrect
                                      ? FontWeight.w600
                                      : FontWeight.w500,
                                ),
                              ),
                            ),
                            if (icon != null) ...[
                              const SizedBox(width: 8),
                              Icon(icon, color: iconColor, size: 20),
                            ],
                          ],
                        ),
                      ),
                    ),
                  );
                }),
                if (answered) ...[
                  const SizedBox(height: 8),
                  Card(
                    color: _selected == s.correctIndex
                        ? AppColors.successContainer
                        : AppColors.warningContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _selected == s.correctIndex
                                ? 'Best choice!'
                                : 'Safer choice highlighted above',
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: _selected == s.correctIndex
                                  ? AppColors.success
                                  : AppColors.warning,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            s.explanation,
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurface,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

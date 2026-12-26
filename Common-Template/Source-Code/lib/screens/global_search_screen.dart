import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../data/atm_guide_data.dart';
import '../data/fraud_data.dart';
import '../data/quiz_data.dart';
import '../data/real_life_scenario_data.dart';
import '../data/safety_data.dart';
import '../widgets/responsive_body.dart';
import 'fraud_detail_screen.dart';
import 'quiz_screen.dart';
import 'real_life_scenarios_screen.dart';
import 'safety_guide_detail_screen.dart';
import 'tip_detail_screen.dart';

enum _SearchResultType {
  guide('Guide', Icons.menu_book_outlined),
  tip('Safety Tip', Icons.lightbulb_outline_rounded),
  fraud('Fraud Topic', Icons.security_rounded),
  quiz('Quiz MCQ', Icons.quiz_outlined),
  scenario('Scenario', Icons.psychology_outlined);

  const _SearchResultType(this.label, this.icon);

  final String label;
  final IconData icon;
}

class _SearchResult {
  const _SearchResult({
    required this.type,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final _SearchResultType type;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
}

/// Global offline search across guides, safety tips, fraud topics, quizzes,
/// and real-life scenarios with direct navigation and clear empty states.
class GlobalSearchScreen extends StatefulWidget {
  const GlobalSearchScreen({
    super.key,
    this.onNavigateTab,
  });

  final ValueChanged<int>? onNavigateTab;

  @override
  State<GlobalSearchScreen> createState() => _GlobalSearchScreenState();
}

class _GlobalSearchScreenState extends State<GlobalSearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<_SearchResult> _buildResults(BuildContext context) {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return const <_SearchResult>[];

    final results = <_SearchResult>[];

    // 1. Guides
    for (final module in AtmGuideData.modules) {
      if (module.title.toLowerCase().contains(q) ||
          module.summary.toLowerCase().contains(q) ||
          module.explanation.toLowerCase().contains(q)) {
        results.add(
          _SearchResult(
            type: _SearchResultType.guide,
            title: module.title,
            subtitle: module.summary,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => SafetyGuideDetailScreen(module: module),
              ),
            ),
          ),
        );
      }
    }

    // 2. Safety tips
    for (final tip in SafetyData.tips) {
      if (tip.title.toLowerCase().contains(q) ||
          tip.summary.toLowerCase().contains(q) ||
          tip.category.label.toLowerCase().contains(q)) {
        results.add(
          _SearchResult(
            type: _SearchResultType.tip,
            title: tip.title,
            subtitle: tip.summary,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => TipDetailScreen(tip: tip),
              ),
            ),
          ),
        );
      }
    }

    // 3. Fraud topics
    for (final topic in FraudData.topics) {
      if (topic.title.toLowerCase().contains(q) ||
          topic.summary.toLowerCase().contains(q) ||
          topic.explanation.toLowerCase().contains(q)) {
        results.add(
          _SearchResult(
            type: _SearchResultType.fraud,
            title: topic.title,
            subtitle: topic.summary,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => FraudDetailScreen(topic: topic),
              ),
            ),
          ),
        );
      }
    }

    // 4. Quiz MCQs
    for (final quiz in QuizData.questions) {
      if (quiz.question.toLowerCase().contains(q) ||
          quiz.explanation.toLowerCase().contains(q)) {
        results.add(
          _SearchResult(
            type: _SearchResultType.quiz,
            title: quiz.question,
            subtitle: '${quiz.difficulty.label} • ${quiz.explanation}',
            onTap: () {
              if (widget.onNavigateTab != null) {
                Navigator.of(context).pop();
                widget.onNavigateTab!(2);
              } else {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => Scaffold(
                      appBar: AppBar(title: const Text('Safety Quiz')),
                      body: const QuizScreen(),
                    ),
                  ),
                );
              }
            },
          ),
        );
      }
    }

    // 5. Real-life scenarios
    for (final scenario in RealLifeScenarioData.scenarios) {
      if (scenario.title.toLowerCase().contains(q) ||
          scenario.category.toLowerCase().contains(q) ||
          scenario.situation.toLowerCase().contains(q)) {
        results.add(
          _SearchResult(
            type: _SearchResultType.scenario,
            title: scenario.title,
            subtitle: '${scenario.category} • ${scenario.situation}',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const RealLifeScenariosScreen(),
              ),
            ),
          ),
        );
      }
    }

    return results;
  }

  void _clear() {
    _controller.clear();
    setState(() => _query = '');
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final results = _buildResults(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Search Cashora')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveBody(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _controller,
                  autofocus: false,
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Search guides, tips, fraud, quiz, scenarios...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _query.isNotEmpty
                        ? IconButton(
                            tooltip: 'Clear search',
                            onPressed: _clear,
                            icon: const Icon(Icons.clear_rounded),
                          )
                        : null,
                  ),
                ),
                const SizedBox(height: 16),
                if (_query.trim().isEmpty) ...[
                  Text(
                    'Quick suggestions',
                    style: textTheme.labelLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      'skimming',
                      'PIN',
                      'stuck card',
                      'T+5',
                      '1930',
                      'receipt',
                    ]
                        .map(
                          (term) => ActionChip(
                            label: Text(term),
                            onPressed: () {
                              _controller.text = term;
                              setState(() => _query = term);
                            },
                          ),
                        )
                        .toList(),
                  ),
                ] else if (results.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 48),
                    child: Center(
                      child: Column(
                        children: [
                          Icon(
                            Icons.search_off_rounded,
                            size: 46,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'No results for "$_query"',
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Try another keyword like skimming, PIN, or card.',
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else ...[
                  Text(
                    '${results.length} matching ${results.length == 1 ? 'result' : 'results'}',
                    style: textTheme.labelLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...results.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Card(
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: item.onTap,
                          borderRadius:
                              BorderRadius.circular(AppConstants.cardRadius),
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(9),
                                  decoration: BoxDecoration(
                                    color: colorScheme.primaryContainer,
                                    borderRadius: BorderRadius.circular(11),
                                  ),
                                  child: Icon(
                                    item.type.icon,
                                    color: colorScheme.primary,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.type.label.toUpperCase(),
                                        style: textTheme.labelSmall?.copyWith(
                                          color: colorScheme.primary,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 0.5,
                                          fontSize: 10,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        item.title,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: textTheme.titleSmall?.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        item.subtitle,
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

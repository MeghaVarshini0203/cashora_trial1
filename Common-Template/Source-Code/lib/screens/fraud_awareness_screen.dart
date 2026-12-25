import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../data/fraud_data.dart';
import '../models/fraud_topic.dart';
import '../widgets/responsive_body.dart';
import 'fraud_detail_screen.dart';

/// Searchable, filterable Fraud Awareness hub covering 7 key ATM threats.
class FraudAwarenessScreen extends StatefulWidget {
  const FraudAwarenessScreen({super.key});

  @override
  State<FraudAwarenessScreen> createState() => _FraudAwarenessScreenState();
}

class _FraudAwarenessScreenState extends State<FraudAwarenessScreen> {
  FraudRiskLevel? _selectedRisk;
  String _searchQuery = '';

  List<FraudTopic> get _filteredTopics {
    final query = _searchQuery.trim().toLowerCase();
    return FraudData.topics.where((topic) {
      final matchesRisk =
          _selectedRisk == null || topic.riskLevel == _selectedRisk;
      final matchesQuery = query.isEmpty ||
          topic.title.toLowerCase().contains(query) ||
          topic.summary.toLowerCase().contains(query) ||
          topic.explanation.toLowerCase().contains(query) ||
          topic.warningSigns.any((w) => w.toLowerCase().contains(query));
      return matchesRisk && matchesQuery;
    }).toList();
  }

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

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final topics = _filteredTopics;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fraud Awareness'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveBody(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Intro banner
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: colorScheme.surface,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.security_rounded,
                          color: colorScheme.primary,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Know the 7 major ATM threats',
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: colorScheme.onPrimaryContainer,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Learn warning signs, prevention tips, and real examples offline.',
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
                const SizedBox(height: 14),

                // Search bar
                TextField(
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: const InputDecoration(
                    hintText: 'Search skimming, trapping, scams...',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                ),
                const SizedBox(height: 12),

                // Risk filter chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: const Text('All'),
                          selected: _selectedRisk == null,
                          onSelected: (_) =>
                              setState(() => _selectedRisk = null),
                        ),
                      ),
                      ...FraudRiskLevel.values.map(
                        (level) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(level.label),
                            selected: _selectedRisk == level,
                            onSelected: (_) => setState(
                              () => _selectedRisk =
                                  _selectedRisk == level ? null : level,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                if (topics.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 40),
                    child: Center(
                      child: Column(
                        children: [
                          Icon(
                            Icons.search_off_rounded,
                            size: 40,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'No matching fraud topics found',
                            style: textTheme.titleSmall,
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  ...topics.map(
                    (topic) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Card(
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => FraudDetailScreen(topic: topic),
                            ),
                          ),
                          borderRadius:
                              BorderRadius.circular(AppConstants.cardRadius),
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: colorScheme.primaryContainer,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    topic.icon,
                                    color: colorScheme.primary,
                                    size: 22,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              topic.title,
                                              style: textTheme.titleSmall
                                                  ?.copyWith(
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 3,
                                            ),
                                            decoration: BoxDecoration(
                                              color: _badgeBg(topic.riskLevel),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Text(
                                              topic.riskLevel.label,
                                              style: textTheme.labelSmall
                                                  ?.copyWith(
                                                color: _badgeFg(
                                                  topic.riskLevel,
                                                ),
                                                fontWeight: FontWeight.w700,
                                                fontSize: 10,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        topic.summary,
                                        style: textTheme.bodySmall?.copyWith(
                                          color: colorScheme.onSurfaceVariant,
                                          height: 1.35,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        '${topic.warningSigns.length} warning signs • ${topic.preventionTips.length} prevention tips • Example',
                                        style: textTheme.labelSmall?.copyWith(
                                          color: colorScheme.primary,
                                          fontWeight: FontWeight.w600,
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
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

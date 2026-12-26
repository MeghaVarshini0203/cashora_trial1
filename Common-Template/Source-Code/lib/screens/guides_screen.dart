import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/localization/app_strings.dart';
import '../data/atm_guide_data.dart';
import '../data/safety_data.dart';
import '../models/atm_guide_module.dart';
import '../models/safety_tip.dart';
import '../widgets/guide_illustration.dart';
import '../widgets/responsive_body.dart';
import '../widgets/safety_tip_card.dart';
import '../widgets/section_header.dart';
import 'fraud_awareness_screen.dart';
import 'safety_guide_detail_screen.dart';
import 'tip_detail_screen.dart';

/// Organized Learn section combining the 5-stage ATM Safety Guide journey
/// and the searchable, category-filterable Quick Reference Tips library.
class GuidesScreen extends StatefulWidget {
  const GuidesScreen({super.key});

  @override
  State<GuidesScreen> createState() => _GuidesScreenState();
}

class _GuidesScreenState extends State<GuidesScreen> {
  SafetyCategory? _selectedCategory;
  String _searchQuery = '';

  List<AtmGuideModule> get _filteredModules {
    if (_selectedCategory != null) return const <AtmGuideModule>[];
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return AtmGuideData.modules;

    return AtmGuideData.modules.where((module) {
      return module.title.toLowerCase().contains(query) ||
          module.summary.toLowerCase().contains(query) ||
          module.explanation.toLowerCase().contains(query) ||
          module.practicalTips.any((tip) => tip.toLowerCase().contains(query));
    }).toList();
  }

  List<SafetyTip> get _filteredTips {
    return SafetyData.tips.where((tip) {
      final matchesCategory =
          _selectedCategory == null || tip.category == _selectedCategory;
      final query = _searchQuery.trim().toLowerCase();
      final matchesQuery = query.isEmpty ||
          tip.title.toLowerCase().contains(query) ||
          tip.summary.toLowerCase().contains(query) ||
          tip.category.label.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final s = AppStrings.of(context);
    final modules = _filteredModules;
    final tips = _filteredTips;
    final nothingFound = modules.isEmpty && tips.isEmpty;

    return SafeArea(
      child: SingleChildScrollView(
        child: ResponsiveBody(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                onChanged: (value) => setState(() => _searchQuery = value),
                decoration: InputDecoration(
                  hintText: s.t(
                    'Search ATM safety guides & tips...',
                    'ஏடிஎம் பாதுகாப்பு வழிகாட்டிகள் & குறிப்புகளைத் தேடு...',
                  ),
                  prefixIcon: const Icon(Icons.search_rounded),
                ),
              ),
              const SizedBox(height: 12),

              // Category filter chips for Quick Tips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: const Text('All'),
                        selected: _selectedCategory == null,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = null),
                      ),
                    ),
                    ...SafetyCategory.values.map(
                      (category) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(category.label),
                          selected: _selectedCategory == category,
                          onSelected: (_) => setState(
                            () => _selectedCategory =
                                _selectedCategory == category ? null : category,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              if (nothingFound)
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
                          'No matching guides or tips found',
                          style: textTheme.titleSmall,
                        ),
                      ],
                    ),
                  ),
                )
              else ...[
                // Section 1: 5-Stage ATM Safety Guide
                if (modules.isNotEmpty) ...[
                  SectionHeader(title: s.atmSafetyGuide),
                  const SizedBox(height: 2),
                  Text(
                    s.t(
                      'Follow all 5 stages from arrival to leaving safely.',
                      'வருகை முதல் பாதுகாப்பாக வெளியேறும் வரை 5 நிலைகளையும் பின்பற்றுங்கள்.',
                    ),
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...modules.map(
                    (module) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Card(
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) =>
                                  SafetyGuideDetailScreen(module: module),
                            ),
                          ),
                          borderRadius:
                              BorderRadius.circular(AppConstants.cardRadius),
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                GuideIllustration(
                                  primaryIcon: module.primaryIcon,
                                  accentIconLeft: module.accentIconLeft,
                                  accentIconRight: module.accentIconRight,
                                  stageNumber: module.stageNumber,
                                  compact: true,
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        module.title,
                                        style: textTheme.titleSmall?.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        module.summary,
                                        style: textTheme.bodySmall?.copyWith(
                                          color: colorScheme.onSurfaceVariant,
                                          height: 1.35,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        'Explanation • Examples • ${module.practicalTips.length} tips • ${module.readTime}',
                                        style: textTheme.labelSmall?.copyWith(
                                          color: colorScheme.primary,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Icon(
                                  Icons.chevron_right_rounded,
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Card(
                    color: colorScheme.primaryContainer,
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const FraudAwarenessScreen(),
                        ),
                      ),
                      borderRadius:
                          BorderRadius.circular(AppConstants.cardRadius),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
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
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Fraud Awareness Hub',
                                    style: textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: colorScheme.onPrimaryContainer,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '7 threats, warning signs, prevention & examples',
                                    style: textTheme.bodySmall?.copyWith(
                                      color: colorScheme.onPrimaryContainer,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.chevron_right_rounded,
                              color: colorScheme.onPrimaryContainer,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                ],

                // Section 2: Quick Reference Tips
                if (tips.isNotEmpty) ...[
                  const SectionHeader(title: 'Quick Reference Tips'),
                  const SizedBox(height: 8),
                  ...tips.map(
                    (tip) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: SafetyTipCard(
                        tip: tip,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => TipDetailScreen(tip: tip),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}

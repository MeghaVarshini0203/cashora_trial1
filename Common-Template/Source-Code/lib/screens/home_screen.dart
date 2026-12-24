import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../data/safety_data.dart';
import '../models/safety_tip.dart';
import '../widgets/quick_action_tile.dart';
import '../widgets/responsive_body.dart';
import '../widgets/safety_tip_card.dart';
import '../widgets/section_header.dart';
import 'tip_detail_screen.dart';

/// Main Cashora dashboard highlighting essential ATM safety actions and tips.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onNavigateTab,
  });

  final ValueChanged<int> onNavigateTab;

  void _openTip(BuildContext context, SafetyTip tip) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => TipDetailScreen(tip: tip)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final featuredTips =
        SafetyData.tips.where((tip) => tip.isFeatured).toList();

    return SafeArea(
      child: SingleChildScrollView(
        child: ResponsiveBody(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Calm hero banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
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
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.verified_user_rounded,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text(
                            'Stay safe at every ATM',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.2,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      AppConstants.tagline,
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.92),
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppColors.primary,
                      ),
                      onPressed: () => onNavigateTab(2),
                      icon: const Icon(Icons.checklist_rounded, size: 18),
                      label: const Text('Start pre-visit checklist'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppConstants.sectionSpacing),

              const SectionHeader(title: 'Quick actions'),
              const SizedBox(height: 10),
              LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = constraints.maxWidth >= 560 ? 3 : 2;
                  return GridView.count(
                    crossAxisCount: crossAxisCount,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: crossAxisCount == 3 ? 1.35 : 1.25,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      QuickActionTile(
                        icon: Icons.menu_book_rounded,
                        label: 'Safety guides',
                        subtitle: '${SafetyData.tips.length} practical tips',
                        onTap: () => onNavigateTab(1),
                      ),
                      QuickActionTile(
                        icon: Icons.task_alt_rounded,
                        label: 'Checklist',
                        subtitle: '${SafetyData.defaultChecklist.length} quick checks',
                        onTap: () => onNavigateTab(2),
                      ),
                      QuickActionTile(
                        icon: Icons.warning_amber_rounded,
                        label: 'Emergency help',
                        subtitle: 'Calm step-by-step',
                        onTap: () => onNavigateTab(3),
                      ),
                      QuickActionTile(
                        icon: Icons.credit_card_off_outlined,
                        label: 'Spot skimmers',
                        subtitle: 'Card slot inspection',
                        onTap: () => _openTip(context, SafetyData.tips[2]),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: AppConstants.sectionSpacing),

              SectionHeader(
                title: 'Essential habits',
                actionLabel: 'See all',
                onAction: () => onNavigateTab(1),
              ),
              const SizedBox(height: 8),
              ...featuredTips.map(
                (tip) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: SafetyTipCard(
                    tip: tip,
                    onTap: () => _openTip(context, tip),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.offline_pin_rounded,
                      color: colorScheme.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Available offline anytime — no account or internet required.',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

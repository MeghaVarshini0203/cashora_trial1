import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/localization/app_strings.dart';
import '../core/services/safety_progress_service.dart';
import '../data/safety_data.dart';
import '../models/safety_tip.dart';
import '../widgets/dashboard/daily_tip_card.dart';
import '../widgets/dashboard/feature_card.dart';
import '../widgets/dashboard/learning_progress_card.dart';
import '../widgets/dashboard/safety_score_card.dart';
import '../widgets/dashboard/welcome_header.dart';
import '../widgets/quick_action_tile.dart';
import '../widgets/responsive_body.dart';
import '../widgets/safety_tip_card.dart';
import '../widgets/section_header.dart';
import 'banking_rights_screen.dart';
import 'daily_challenge_screen.dart';
import 'flashcards_screen.dart';
import 'fraud_awareness_screen.dart';
import 'problem_solver_screen.dart';
import 'real_life_scenarios_screen.dart';
import 'tip_detail_screen.dart';

/// Main Cashora dashboard featuring welcome message, safety score, daily tip,
/// learning progress, feature cards, quick actions, and live navigation.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onNavigateTab,
    required this.onOpenChecklist,
    required this.onOpenEmergency,
  });

  final ValueChanged<int> onNavigateTab;
  final VoidCallback onOpenChecklist;
  final VoidCallback onOpenEmergency;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final SafetyProgressService _progress = SafetyProgressService.instance;

  @override
  void initState() {
    super.initState();
    _progress.load();
  }

  SafetyTip get _dailyTip {
    final now = DateTime.now();
    final dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays;
    return SafetyData.tips[dayOfYear % SafetyData.tips.length];
  }

  void _openTip(BuildContext context, SafetyTip tip) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => TipDetailScreen(tip: tip)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final s = AppStrings.of(context);
    final featuredTips =
        SafetyData.tips.where((tip) => tip.isFeatured).toList();
    final dailyTip = _dailyTip;

    return SafeArea(
      child: ListenableBuilder(
        listenable: _progress,
        builder: (context, _) {
          return SingleChildScrollView(
            child: ResponsiveBody(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Welcome message
                  WelcomeHeader(
                    onChecklistTap: widget.onOpenChecklist,
                  ),
                  const SizedBox(height: 18),

                  // 2. Dynamic Safety Score card
                  SafetyScoreCard(
                    score: _progress.safetyScore,
                    statusLabel: _progress.scoreLabel,
                    guidesRead: _progress.guidesReadCount,
                    totalGuides: _progress.totalGuides,
                    checksDone: _progress.checklistCompletedCount,
                    totalChecks: _progress.totalChecklistItems,
                    onStartChecklist: widget.onOpenChecklist,
                  ),
                  const SizedBox(height: AppConstants.sectionSpacing),

                  // 3. Daily tip
                  DailyTipCard(
                    tip: dailyTip,
                    isRead: _progress.readTipIds.contains(dailyTip.id),
                    onReadTip: () => _openTip(context, dailyTip),
                  ),
                  const SizedBox(height: AppConstants.sectionSpacing),

                  // 4. Learning progress
                  LearningProgressCard(
                    guidesRead: _progress.guidesReadCount,
                    totalGuides: _progress.totalGuides,
                    checksDone: _progress.checklistCompletedCount,
                    totalChecks: _progress.totalChecklistItems,
                    onContinueLearning: () => widget.onNavigateTab(1),
                  ),
                  const SizedBox(height: AppConstants.sectionSpacing),

                  // 5. Quick actions grid
                  SectionHeader(title: s.quickActions),
                  const SizedBox(height: 10),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final crossAxisCount =
                          constraints.maxWidth >= 560 ? 4 : 2;
                      return GridView.count(
                        crossAxisCount: crossAxisCount,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: crossAxisCount == 4 ? 1.0 : 1.28,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          QuickActionTile(
                            icon: Icons.menu_book_rounded,
                            label: s.safetyGuides,
                            subtitle: '${SafetyData.tips.length} ${s.t('practical tips', 'நடைமுறை குறிப்புகள்')}',
                            onTap: () => widget.onNavigateTab(1),
                          ),
                          QuickActionTile(
                            icon: Icons.task_alt_rounded,
                            label: s.checklist,
                            subtitle:
                                '${SafetyData.defaultChecklist.length} ${s.t('quick checks', 'சரிபார்ப்புகள்')}',
                            onTap: widget.onOpenChecklist,
                          ),
                          QuickActionTile(
                            icon: Icons.warning_amber_rounded,
                            label: s.emergencyHelp,
                            subtitle: s.t('Calm step-by-step', 'அமைதியான படிகள்'),
                            onTap: widget.onOpenEmergency,
                          ),
                          QuickActionTile(
                            icon: Icons.credit_card_off_outlined,
                            label: s.spotSkimmers,
                            subtitle: s.t('Card slot inspection', 'அட்டை துளை சோதனை'),
                            onTap: () => _openTip(context, SafetyData.tips[2]),
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: AppConstants.sectionSpacing),

                  // 6. Core feature cards
                  SectionHeader(title: s.exploreFeatures),
                  const SizedBox(height: 8),
                  FeatureCard(
                    icon: Icons.shield_outlined,
                    title: 'PIN Privacy Shield',
                    description:
                        'Simple techniques to block shoulder-surfing and hidden overhead cameras.',
                    badge: 'Guide',
                    onTap: () => _openTip(context, SafetyData.tips[1]),
                  ),
                  const SizedBox(height: 10),
                  FeatureCard(
                    icon: Icons.security_rounded,
                    title: 'Fraud Awareness',
                    description:
                        'Recognize skimming, card trapping, fake assistance, PIN theft, and ATM scams.',
                    badge: '7 Threats',
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const FraudAwarenessScreen(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  FeatureCard(
                    icon: Icons.fact_check_outlined,
                    title: 'Pre-Visit Checklist',
                    description:
                        'Run a quick 9-step visual inspection before, during, and after your visit.',
                    badge: 'Interactive',
                    onTap: widget.onOpenChecklist,
                  ),
                  const SizedBox(height: 10),
                  FeatureCard(
                    icon: Icons.health_and_safety_outlined,
                    title: 'Emergency Playbook',
                    description:
                        'Calm, clear instructions for retained cards, failed cash dispenses, and safety alerts.',
                    badge: 'Offline',
                    onTap: widget.onOpenEmergency,
                  ),
                  const SizedBox(height: 10),
                  FeatureCard(
                    icon: Icons.support_agent_outlined,
                    title: 'Transaction Problem Solver',
                    description:
                        'Step-by-step bank complaint and record-keeping help for failed or disputed ATM visits.',
                    badge: 'Safe',
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const TransactionProblemSolverScreen(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  FeatureCard(
                    icon: Icons.account_balance_outlined,
                    title: 'Banking Rights (India)',
                    description:
                        'RBI T+5 rules, fraud liability, Ombudsman escalation, and verified official portals.',
                    badge: 'RBI',
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const BankingRightsScreen(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  FeatureCard(
                    icon: Icons.local_fire_department_outlined,
                    title: 'Daily Challenge',
                    description:
                        'Answer today\'s safety question, complete quick tasks, earn points and keep your streak.',
                    badge: 'Daily',
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const DailyChallengeScreen(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  FeatureCard(
                    icon: Icons.style_outlined,
                    title: 'Flashcards',
                    description:
                        'Flip through 16 quick cards on ATM safety, fraud, PIN protection and emergencies.',
                    badge: 'Study',
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const FlashcardsScreen(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  FeatureCard(
                    icon: Icons.psychology_outlined,
                    title: 'Real-Life Scenarios',
                    description:
                        'Practice handling loitering, stuck cards, failed debits and fake help safely.',
                    badge: 'Practice',
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const RealLifeScenariosScreen(),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppConstants.sectionSpacing),

                  // 7. Essential habits preview
                  SectionHeader(
                    title: s.essentialHabits,
                    actionLabel: s.seeAll,
                    onAction: () => widget.onNavigateTab(1),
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
                            s.offlineBanner,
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
          );
        },
      ),
    );
  }
}

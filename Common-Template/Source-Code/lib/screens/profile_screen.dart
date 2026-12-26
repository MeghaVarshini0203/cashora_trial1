import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/services/bookmark_service.dart';
import '../core/services/safety_progress_service.dart';
import '../widgets/responsive_body.dart';
import 'banking_rights_screen.dart';
import 'learning_progress_screen.dart';
import 'offline_access_screen.dart';
import 'personal_notes_screen.dart';

/// User profile & safety overview tab with shortcuts to tools and app info.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.onOpenChecklist,
    required this.onOpenEmergency,
    required this.onNavigateTab,
  });

  final VoidCallback onOpenChecklist;
  final VoidCallback onOpenEmergency;
  final ValueChanged<int> onNavigateTab;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final progress = SafetyProgressService.instance;
    final bookmarks = BookmarkService.instance;

    return SafeArea(
      child: ListenableBuilder(
        listenable: Listenable.merge([progress, bookmarks]),
        builder: (context, _) {
          return SingleChildScrollView(
            child: ResponsiveBody(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Learner profile header card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundColor: colorScheme.primaryContainer,
                            child: Icon(
                              Icons.shield_rounded,
                              color: colorScheme.primary,
                              size: 30,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Cashora Member',
                                  style: textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Status: ${progress.scoreLabel}',
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Offline-first • No account required',
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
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

                  // Summary stats row
                  Row(
                    children: [
                      Expanded(
                        child: _StatCard(
                          label: 'Score',
                          value: '${progress.safetyScore}%',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _StatCard(
                          label: 'Guides',
                          value:
                              '${progress.guidesReadCount}/${progress.totalGuides}',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _StatCard(
                          label: 'Saved',
                          value: '${bookmarks.count}',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppConstants.sectionSpacing),

                  Text(
                    'Safety tools',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Card(
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      children: [
                        ListTile(
                          leading: Icon(
                            Icons.checklist_rounded,
                            color: colorScheme.primary,
                          ),
                          title: const Text('Pre-Visit Checklist'),
                          subtitle: Text(
                            '${progress.checklistCompletedCount} of ${progress.totalChecklistItems} checks completed',
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: onOpenChecklist,
                        ),
                        const Divider(indent: 16, endIndent: 16),
                        ListTile(
                          leading: Icon(
                            Icons.health_and_safety_outlined,
                            color: colorScheme.primary,
                          ),
                          title: const Text('Emergency Help'),
                          subtitle: const Text(
                            'Calm steps for urgent ATM issues',
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: onOpenEmergency,
                        ),
                        const Divider(indent: 16, endIndent: 16),
                        ListTile(
                          leading: Icon(
                            Icons.bookmark_outline_rounded,
                            color: colorScheme.primary,
                          ),
                          title: const Text('Saved Bookmarks'),
                          subtitle: Text(
                            '${bookmarks.count} offline guides bookmarked',
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => onNavigateTab(3),
                        ),
                        const Divider(indent: 16, endIndent: 16),
                        ListTile(
                          leading: Icon(
                            Icons.offline_pin_outlined,
                            color: colorScheme.primary,
                          ),
                          title: const Text('Offline Access'),
                          subtitle: const Text(
                            'See what works offline vs. needs internet',
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const OfflineAccessScreen(),
                            ),
                          ),
                        ),
                        const Divider(indent: 16, endIndent: 16),
                        ListTile(
                          leading: Icon(
                            Icons.note_alt_outlined,
                            color: colorScheme.primary,
                          ),
                          title: const Text('Personal Notes'),
                          subtitle: const Text(
                            'Private offline reminders & dispute IDs',
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const PersonalNotesScreen(),
                            ),
                          ),
                        ),
                        const Divider(indent: 16, endIndent: 16),
                        ListTile(
                          leading: Icon(
                            Icons.bar_chart_rounded,
                            color: colorScheme.primary,
                          ),
                          title: const Text('Learning Progress'),
                          subtitle: const Text(
                            'Charts, quiz scores, checklist & streaks',
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const LearningProgressScreen(),
                            ),
                          ),
                        ),
                        const Divider(indent: 16, endIndent: 16),
                        ListTile(
                          leading: Icon(
                            Icons.account_balance_outlined,
                            color: colorScheme.primary,
                          ),
                          title: const Text('Banking Rights (India)'),
                          subtitle: const Text(
                            'RBI rules, Ombudsman & official portals',
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const BankingRightsScreen(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppConstants.sectionSpacing),

                  Text(
                    'About',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Card(
                    child: ListTile(
                      leading: Icon(Icons.info_outline_rounded),
                      title: Text(AppConstants.appTitle),
                      subtitle: Text('Version ${AppConstants.version} • Offline'),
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

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        child: Column(
          children: [
            Text(
              value,
              style: textTheme.titleMedium?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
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

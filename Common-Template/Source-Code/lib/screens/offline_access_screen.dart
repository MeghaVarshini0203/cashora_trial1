import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/services/bookmark_service.dart';
import '../core/services/notes_service.dart';
import '../data/atm_guide_data.dart';
import '../data/flashcard_data.dart';
import '../data/fraud_data.dart';
import '../data/quiz_data.dart';
import '../data/real_life_scenario_data.dart';
import '../data/safety_data.dart';
import '../widgets/connectivity_badge.dart';
import '../widgets/responsive_body.dart';
import '../widgets/section_header.dart';

/// Shows which Cashora modules are stored locally for offline access and clearly
/// identifies external features that require an internet connection.
class OfflineAccessScreen extends StatelessWidget {
  const OfflineAccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Offline Access')),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: Listenable.merge([
            BookmarkService.instance,
            NotesService.instance,
          ]),
          builder: (context, _) {
            final offlineItems = [
              (
                'ATM Safety Guides & Tips',
                '${AtmGuideData.modules.length} stages • ${SafetyData.tips.length} quick tips',
                Icons.menu_book_outlined,
              ),
              (
                'Safety Checklist',
                '${SafetyData.defaultChecklist.length} checks saved locally on device',
                Icons.checklist_rounded,
              ),
              (
                'Interactive Quiz & History',
                '${QuizData.questions.length} MCQs across Easy, Medium & Hard',
                Icons.quiz_outlined,
              ),
              (
                'Flashcards',
                '${FlashcardData.cards.length} flip cards across 4 categories',
                Icons.style_outlined,
              ),
              (
                'Fraud Awareness & Scenarios',
                '${FraudData.topics.length} fraud topics • ${RealLifeScenarioData.scenarios.length} scenarios',
                Icons.security_rounded,
              ),
              (
                'Bookmarks & Personal Notes',
                '${BookmarkService.instance.count} saved • ${NotesService.instance.notes.length} notes',
                Icons.bookmark_outline_rounded,
              ),
              (
                'Emergency Playbooks',
                'Offline guidance ready even with zero signal',
                Icons.health_and_safety_outlined,
              ),
            ];

            final onlineItems = [
              (
                'Official RBI & Government Websites',
                'cms.rbi.org.in, cybercrime.gov.in, RBI Kehta Hai & Sachet portals open in your browser.',
                Icons.open_in_new_rounded,
              ),
              (
                'Official Bank Fraud Webpages',
                'HDFC, ICICI, and Axis Bank external support pages need active data or Wi-Fi.',
                Icons.account_balance_outlined,
              ),
            ];

            return SingleChildScrollView(
              child: ResponsiveBody(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Card(
                      color: colorScheme.primaryContainer,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const ConnectivityBadge(requiresInternet: false),
                            const SizedBox(height: 10),
                            Text(
                              'Core Cashora works 100% offline',
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: colorScheme.onPrimaryContainer,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'All learning content, quizzes, checklists, bookmarks, and notes are bundled and saved locally on your phone. No login or internet connection is required to learn or stay prepared.',
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onPrimaryContainer,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppConstants.sectionSpacing),
                    const SectionHeader(title: 'Available offline'),
                    const SizedBox(height: 8),
                    ...offlineItems.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Card(
                          child: ListTile(
                            leading: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: colorScheme.primaryContainer,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                item.$3,
                                color: colorScheme.primary,
                                size: 20,
                              ),
                            ),
                            title: Text(
                              item.$1,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            subtitle: Text(
                              item.$2,
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                            trailing:
                                const ConnectivityBadge(requiresInternet: false),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppConstants.sectionSpacing - 6),
                    const SectionHeader(title: 'Requires internet connection'),
                    const SizedBox(height: 8),
                    ...onlineItems.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: colorScheme.secondaryContainer,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(
                                    item.$3,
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
                                      const ConnectivityBadge(
                                        requiresInternet: true,
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        item.$1,
                                        style: textTheme.titleSmall?.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        item.$2,
                                        style: textTheme.bodySmall?.copyWith(
                                          color: colorScheme.onSurfaceVariant,
                                          height: 1.35,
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

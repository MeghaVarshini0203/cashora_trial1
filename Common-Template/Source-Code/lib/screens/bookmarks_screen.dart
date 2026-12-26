import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/localization/app_strings.dart';
import '../core/services/bookmark_service.dart';
import '../data/atm_guide_data.dart';
import '../data/fraud_data.dart';
import '../data/safety_data.dart';
import '../widgets/responsive_body.dart';
import 'fraud_detail_screen.dart';
import 'safety_guide_detail_screen.dart';
import 'tip_detail_screen.dart';

class _BookmarkEntry {
  const _BookmarkEntry({
    required this.storageKey,
    required this.typeLabel,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  final String storageKey;
  final String typeLabel;
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
}

/// Dedicated Bookmarks screen displaying saved ATM safety guides, fraud topics,
/// and tips with remove controls, direct navigation, empty state, and persistence.
class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({
    super.key,
    required this.onBrowseLearn,
  });

  final VoidCallback onBrowseLearn;

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  final BookmarkService _bookmarks = BookmarkService.instance;

  @override
  void initState() {
    super.initState();
    _bookmarks.load();
  }

  List<_BookmarkEntry> _collectEntries(BuildContext context) {
    final entries = <_BookmarkEntry>[];

    for (final module in AtmGuideData.modules) {
      final key = BookmarkService.guideKey(module.id);
      if (_bookmarks.isBookmarked(key)) {
        entries.add(
          _BookmarkEntry(
            storageKey: key,
            typeLabel: 'Guide',
            title: module.title,
            subtitle: module.summary,
            icon: module.primaryIcon,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => SafetyGuideDetailScreen(module: module),
              ),
            ),
          ),
        );
      }
    }

    for (final topic in FraudData.topics) {
      final key = BookmarkService.fraudKey(topic.id);
      if (_bookmarks.isBookmarked(key)) {
        entries.add(
          _BookmarkEntry(
            storageKey: key,
            typeLabel: 'Fraud Topic',
            title: topic.title,
            subtitle: topic.summary,
            icon: topic.icon,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => FraudDetailScreen(topic: topic),
              ),
            ),
          ),
        );
      }
    }

    for (final tip in SafetyData.tips) {
      if (_bookmarks.isBookmarked(tip.id)) {
        entries.add(
          _BookmarkEntry(
            storageKey: tip.id,
            typeLabel: 'Safety Tip',
            title: tip.title,
            subtitle: tip.summary,
            icon: tip.icon,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => TipDetailScreen(tip: tip),
              ),
            ),
          ),
        );
      }
    }

    return entries;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final s = AppStrings.of(context);

    return SafeArea(
      child: ListenableBuilder(
        listenable: _bookmarks,
        builder: (context, _) {
          final entries = _collectEntries(context);

          return SingleChildScrollView(
            child: ResponsiveBody(
              child: entries.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.symmetric(vertical: 48),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 72,
                              height: 72,
                              decoration: BoxDecoration(
                                color: colorScheme.primaryContainer,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.bookmark_border_rounded,
                                size: 34,
                                color: colorScheme.primary,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              s.noSavedTips,
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              s.t(
                                'Open any guide, fraud topic, or tip and tap the bookmark icon to save it offline.',
                                'எந்தவொரு வழிகாட்டி அல்லது குறிப்பையும் திறந்து புக்மார்க் ஐகானைத் தட்டி ஆஃப்லைனில் சேமிக்கவும்.',
                              ),
                              textAlign: TextAlign.center,
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 18),
                            FilledButton.icon(
                              onPressed: widget.onBrowseLearn,
                              icon: const Icon(
                                Icons.menu_book_rounded,
                                size: 18,
                              ),
                              label: Text(s.browseLearnGuides),
                            ),
                          ],
                        ),
                      ),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${entries.length} saved ${entries.length == 1 ? 'guide' : 'guides'}',
                          style: textTheme.labelLarge?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...entries.map(
                          (entry) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Card(
                              clipBehavior: Clip.antiAlias,
                              child: InkWell(
                                onTap: entry.onTap,
                                borderRadius: BorderRadius.circular(
                                  AppConstants.cardRadius,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(14),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: colorScheme.primaryContainer,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Icon(
                                          entry.icon,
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
                                              entry.typeLabel.toUpperCase(),
                                              style: textTheme.labelSmall
                                                  ?.copyWith(
                                                color: colorScheme.primary,
                                                fontWeight: FontWeight.w700,
                                                letterSpacing: 0.5,
                                                fontSize: 10,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              entry.title,
                                              style: textTheme.titleSmall
                                                  ?.copyWith(
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              entry.subtitle,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style:
                                                  textTheme.bodySmall?.copyWith(
                                                color: colorScheme
                                                    .onSurfaceVariant,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      IconButton(
                                        tooltip: 'Remove bookmark',
                                        icon: Icon(
                                          Icons.bookmark_remove_outlined,
                                          color: colorScheme.primary,
                                          size: 20,
                                        ),
                                        onPressed: () =>
                                            _bookmarks.remove(entry.storageKey),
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
          );
        },
      ),
    );
  }
}

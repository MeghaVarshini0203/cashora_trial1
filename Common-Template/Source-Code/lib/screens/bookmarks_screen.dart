import 'package:material_ui/material_ui.dart';

import '../core/services/bookmark_service.dart';
import '../data/safety_data.dart';
import '../widgets/responsive_body.dart';
import '../widgets/safety_tip_card.dart';
import 'tip_detail_screen.dart';

/// Displays ATM safety tips bookmarked by the user for fast offline lookup.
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

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: ListenableBuilder(
        listenable: _bookmarks,
        builder: (context, _) {
          final savedTips = SafetyData.tips
              .where((tip) => _bookmarks.isBookmarked(tip.id))
              .toList();

          return SingleChildScrollView(
            child: ResponsiveBody(
              child: savedTips.isEmpty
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
                              'No saved tips yet',
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Open any safety guide and tap the bookmark icon to keep it handy offline.',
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
                              label: const Text('Browse Learn guides'),
                            ),
                          ],
                        ),
                      ),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${savedTips.length} saved ${savedTips.length == 1 ? 'guide' : 'guides'}',
                          style: textTheme.labelLarge?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...savedTips.map(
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
                    ),
            ),
          );
        },
      ),
    );
  }
}

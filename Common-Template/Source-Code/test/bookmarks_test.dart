import 'package:cashora/core/services/bookmark_service.dart';
import 'package:cashora/core/theme/app_theme.dart';
import 'package:cashora/screens/bookmarks_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    BookmarkService.instance.resetForTesting();
  });

  testWidgets('Bookmarks supports guides, fraud topics and tips with remove', (
    WidgetTester tester,
  ) async {
    await BookmarkService.instance
        .toggle(BookmarkService.guideKey('before-entering'));
    await BookmarkService.instance
        .toggle(BookmarkService.fraudKey('card-skimming'));
    await BookmarkService.instance.toggle('shield-pin');

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Scaffold(
          body: BookmarksScreen(onBrowseLearn: () {}),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('3 saved guides'), findsOneWidget);
    expect(find.text('Before Entering an ATM'), findsOneWidget);
    expect(find.text('Card Skimming'), findsOneWidget);
    expect(find.text('Always shield your PIN pad'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.bookmark_remove_outlined).first);
    await tester.pumpAndSettle();
    expect(find.text('2 saved guides'), findsOneWidget);
  });
}

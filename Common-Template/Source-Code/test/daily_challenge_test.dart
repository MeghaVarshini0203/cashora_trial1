import 'package:cashora/core/services/daily_challenge_service.dart';
import 'package:cashora/core/theme/app_theme.dart';
import 'package:cashora/data/daily_challenge_data.dart';
import 'package:cashora/screens/daily_challenge_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    DailyChallengeService.instance.resetForTesting();
  });

  test('Daily challenge awards points once per day and advances streak',
      () async {
    final svc = DailyChallengeService.instance;
    final day1 = DateTime(2026, 12, 20);
    final day2 = DateTime(2026, 12, 21);

    await svc.load(now: day1, force: true);
    final items1 = svc.itemsForDate(day1);

    // Complete all items on day 1
    expect(await svc.completeItem(items1[0], now: day1), isTrue);
    // Duplicate attempt on same day must be rejected
    expect(await svc.completeItem(items1[0], now: day1), isFalse);
    expect(await svc.completeItem(items1[1], now: day1), isTrue);
    expect(await svc.completeItem(items1[2], now: day1), isTrue);

    expect(svc.rewardClaimedToday, isTrue);
    expect(svc.currentStreak, 1);
    final day1Points = 20 + 15 + 15 + DailyChallengeData.dailyBonusPoints;
    expect(svc.totalPoints, day1Points);

    // Claiming bonus again must return false
    expect(await svc.claimDailyBonus(now: day1), isFalse);
    expect(svc.totalPoints, day1Points);

    // Next consecutive day increments streak to 2
    await svc.load(now: day2, force: true);
    final items2 = svc.itemsForDate(day2);
    for (final item in items2) {
      await svc.completeItem(item, now: day2);
    }
    expect(svc.currentStreak, 2);
    expect(svc.bestStreak, 2);
  });

  testWidgets('Daily Challenge screen renders question, tasks and rewards', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const DailyChallengeScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Daily Challenge'), findsOneWidget);
    expect(find.text('Today\'s safety question'), findsOneWidget);
    expect(find.text('Today\'s practical tasks'), findsOneWidget);
    expect(find.text('Rewards & badges'), findsOneWidget);
    expect(find.text('Safety Starter'), findsOneWidget);
  });
}

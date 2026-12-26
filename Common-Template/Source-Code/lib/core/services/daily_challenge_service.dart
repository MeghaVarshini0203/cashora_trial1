import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/daily_challenge_data.dart';
import '../../models/daily_challenge.dart';

/// Persists Daily Challenge completion, points, streaks, and prevents
/// duplicate daily rewards on the same calendar date.
class DailyChallengeService extends ChangeNotifier {
  DailyChallengeService._();

  static final DailyChallengeService instance = DailyChallengeService._();

  static const String _pointsKey = 'dc_total_points';
  static const String _streakKey = 'dc_current_streak';
  static const String _bestStreakKey = 'dc_best_streak';
  static const String _lastCompletedDateKey = 'dc_last_completed_date';
  static const String _todayKey = 'dc_today_date';
  static const String _todayCompletedIdsKey = 'dc_today_completed_ids';
  static const String _todayRewardClaimedKey = 'dc_today_reward_claimed';
  static const String _daysCompletedCountKey = 'dc_days_completed_count';

  int _totalPoints = 0;
  int _currentStreak = 0;
  int _bestStreak = 0;
  int _totalDaysCompleted = 0;
  String? _lastCompletedDate;
  String _activeDate = '';
  final Set<String> _completedIdsToday = <String>{};
  bool _rewardClaimedToday = false;
  bool _loaded = false;

  int get totalPoints => _totalPoints;
  int get currentStreak => _currentStreak;
  int get bestStreak => _bestStreak;
  int get totalDaysCompleted => _totalDaysCompleted;
  Set<String> get completedIdsToday =>
      Set<String>.unmodifiable(_completedIdsToday);
  bool get rewardClaimedToday => _rewardClaimedToday;

  static String dateStamp(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  List<DailyChallengeItem> itemsForDate(DateTime date) {
    return <DailyChallengeItem>[
      DailyChallengeData.questionForDate(date),
      ...DailyChallengeData.tasksForDate(date),
    ];
  }

  bool isCompleted(String id) => _completedIdsToday.contains(id);

  bool isAllCompletedForDate(DateTime date) {
    final items = itemsForDate(date);
    return items.isNotEmpty && items.every((item) => isCompleted(item.id));
  }

  int unlockedRewardsCount() {
    return DailyChallengeData.rewards.where(isRewardUnlocked).length;
  }

  bool isRewardUnlocked(ChallengeReward reward) {
    return _totalPoints >= reward.requiredPoints &&
        _bestStreak >= reward.requiredStreak;
  }

  Future<void> load({DateTime? now, bool force = false}) async {
    if (_loaded && !force) return;
    final prefs = await SharedPreferences.getInstance();
    final today = dateStamp(now ?? DateTime.now());

    _totalPoints = prefs.getInt(_pointsKey) ?? 0;
    _currentStreak = prefs.getInt(_streakKey) ?? 0;
    _bestStreak = prefs.getInt(_bestStreakKey) ?? 0;
    _totalDaysCompleted = prefs.getInt(_daysCompletedCountKey) ?? 0;
    _lastCompletedDate = prefs.getString(_lastCompletedDateKey);

    final storedToday = prefs.getString(_todayKey);
    if (storedToday == today) {
      _activeDate = today;
      _completedIdsToday
        ..clear()
        ..addAll(prefs.getStringList(_todayCompletedIdsKey) ?? const []);
      _rewardClaimedToday = prefs.getBool(_todayRewardClaimedKey) ?? false;
    } else {
      _activeDate = today;
      _completedIdsToday.clear();
      _rewardClaimedToday = false;
      await prefs.setString(_todayKey, today);
      await prefs.setStringList(_todayCompletedIdsKey, const <String>[]);
      await prefs.setBool(_todayRewardClaimedKey, false);
    }

    _loaded = true;
    notifyListeners();
  }

  /// Marks an item complete and awards points ONLY once per calendar day.
  /// Returns `true` if points were newly awarded, `false` if already rewarded.
  Future<bool> completeItem(DailyChallengeItem item, {DateTime? now}) async {
    final currentDate = now ?? DateTime.now();
    await load(now: currentDate);

    final today = dateStamp(currentDate);
    if (_activeDate != today) {
      await load(now: currentDate, force: true);
    }

    if (_completedIdsToday.contains(item.id)) {
      return false;
    }

    _completedIdsToday.add(item.id);
    _totalPoints += item.points;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _todayCompletedIdsKey,
      _completedIdsToday.toList(),
    );
    await prefs.setInt(_pointsKey, _totalPoints);

    // Automatically grant daily bonus & advance streak once all items are done.
    if (!_rewardClaimedToday && isAllCompletedForDate(currentDate)) {
      await _claimDailyBonusInternal(prefs, currentDate, today);
    }

    notifyListeners();
    return true;
  }

  Future<bool> claimDailyBonus({DateTime? now}) async {
    final currentDate = now ?? DateTime.now();
    await load(now: currentDate);
    final today = dateStamp(currentDate);

    if (_rewardClaimedToday || !isAllCompletedForDate(currentDate)) {
      return false;
    }

    final prefs = await SharedPreferences.getInstance();
    await _claimDailyBonusInternal(prefs, currentDate, today);
    notifyListeners();
    return true;
  }

  Future<void> _claimDailyBonusInternal(
    SharedPreferences prefs,
    DateTime currentDate,
    String today,
  ) async {
    if (_rewardClaimedToday || _lastCompletedDate == today) return;

    final yesterday = dateStamp(currentDate.subtract(const Duration(days: 1)));
    if (_lastCompletedDate == yesterday) {
      _currentStreak += 1;
    } else {
      _currentStreak = 1;
    }
    if (_currentStreak > _bestStreak) {
      _bestStreak = _currentStreak;
    }

    _totalDaysCompleted += 1;
    _totalPoints += DailyChallengeData.dailyBonusPoints;
    _lastCompletedDate = today;
    _rewardClaimedToday = true;

    await prefs.setInt(_pointsKey, _totalPoints);
    await prefs.setInt(_streakKey, _currentStreak);
    await prefs.setInt(_bestStreakKey, _bestStreak);
    await prefs.setInt(_daysCompletedCountKey, _totalDaysCompleted);
    await prefs.setString(_lastCompletedDateKey, today);
    await prefs.setBool(_todayRewardClaimedKey, true);
  }

  Future<void> resetAll() async {
    _totalPoints = 0;
    _currentStreak = 0;
    _bestStreak = 0;
    _totalDaysCompleted = 0;
    _lastCompletedDate = null;
    _completedIdsToday.clear();
    _rewardClaimedToday = false;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_pointsKey);
    await prefs.remove(_streakKey);
    await prefs.remove(_bestStreakKey);
    await prefs.remove(_daysCompletedCountKey);
    await prefs.remove(_lastCompletedDateKey);
    await prefs.remove(_todayCompletedIdsKey);
    await prefs.remove(_todayRewardClaimedKey);
  }

  @visibleForTesting
  void resetForTesting() {
    _totalPoints = 0;
    _currentStreak = 0;
    _bestStreak = 0;
    _totalDaysCompleted = 0;
    _lastCompletedDate = null;
    _activeDate = '';
    _completedIdsToday.clear();
    _rewardClaimedToday = false;
    _loaded = false;
    notifyListeners();
  }
}

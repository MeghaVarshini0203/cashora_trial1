import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/quiz_models.dart';

/// Persists completed ATM safety quiz attempt history locally on device.
class QuizHistoryService extends ChangeNotifier {
  QuizHistoryService._();

  static final QuizHistoryService instance = QuizHistoryService._();

  static const String _historyKey = 'quiz_attempt_history';
  static const int _maxRecords = 25;

  final List<QuizAttemptRecord> _attempts = <QuizAttemptRecord>[];
  bool _loaded = false;

  List<QuizAttemptRecord> get attempts =>
      List<QuizAttemptRecord>.unmodifiable(_attempts);

  int get totalAttempts => _attempts.length;

  int get bestPercentage {
    if (_attempts.isEmpty) return 0;
    return _attempts
        .map((attempt) => attempt.percentage)
        .reduce((a, b) => a > b ? a : b);
  }

  Future<void> load({bool force = false}) async {
    if (_loaded && !force) return;
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_historyKey);
    _attempts.clear();

    if (raw != null && raw.isNotEmpty) {
      try {
        final decoded = jsonDecode(raw) as List<dynamic>;
        for (final entry in decoded) {
          if (entry is Map<String, dynamic>) {
            _attempts.add(QuizAttemptRecord.fromJson(entry));
          }
        }
      } catch (_) {
        // Ignore corrupted cache and keep empty history cleanly.
      }
    }

    _loaded = true;
    notifyListeners();
  }

  Future<void> recordAttempt({
    required String difficultyLabel,
    required int score,
    required int totalQuestions,
  }) async {
    final record = QuizAttemptRecord(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      difficultyLabel: difficultyLabel,
      score: score,
      totalQuestions: totalQuestions,
      completedAt: DateTime.now(),
    );

    _attempts.insert(0, record);
    if (_attempts.length > _maxRecords) {
      _attempts.removeRange(_maxRecords, _attempts.length);
    }
    notifyListeners();

    await _save();
  }

  Future<void> clearHistory() async {
    _attempts.clear();
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_historyKey);
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(_attempts.map((a) => a.toJson()).toList());
    await prefs.setString(_historyKey, encoded);
  }

  @visibleForTesting
  void resetForTesting() {
    _attempts.clear();
    _loaded = false;
    notifyListeners();
  }
}

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/safety_data.dart';

/// Tracks Cashora learning progress and checklist readiness for the Home Dashboard.
class SafetyProgressService extends ChangeNotifier {
  SafetyProgressService._();

  static final SafetyProgressService instance = SafetyProgressService._();

  static const String _readTipsKey = 'read_safety_tip_ids';
  static const String _checklistKey = 'completed_checklist_ids';

  final Set<String> _readTipIds = <String>{};
  final Set<String> _completedChecklistIds = <String>{};
  bool _loaded = false;

  Set<String> get readTipIds => Set<String>.unmodifiable(_readTipIds);
  Set<String> get completedChecklistIds =>
      Set<String>.unmodifiable(_completedChecklistIds);

  int get totalGuides => SafetyData.tips.length;
  int get guidesReadCount => _readTipIds
      .where((id) => SafetyData.tips.any((tip) => tip.id == id))
      .length;

  int get totalChecklistItems => SafetyData.defaultChecklist.length;
  int get checklistCompletedCount => _completedChecklistIds
      .where((id) => SafetyData.defaultChecklist.any((item) => item.id == id))
      .length;

  /// Normalized guides progress between 0.0 and 1.0.
  double get guidesProgress =>
      totalGuides == 0 ? 0.0 : guidesReadCount / totalGuides;

  /// Normalized checklist progress between 0.0 and 1.0.
  double get checklistProgress => totalChecklistItems == 0
      ? 0.0
      : checklistCompletedCount / totalChecklistItems;

  /// Overall ATM safety readiness score (0–100).
  /// Weighted 60% learning guides + 40% pre-visit checklist.
  int get safetyScore {
    final raw = (guidesProgress * 60) + (checklistProgress * 40);
    return raw.round().clamp(0, 100);
  }

  String get scoreLabel {
    final score = safetyScore;
    if (score >= 85) return 'ATM Safety Pro';
    if (score >= 55) return 'Well Prepared';
    if (score >= 25) return 'Building Habits';
    return 'Getting Started';
  }

  /// Loads persisted progress from SharedPreferences.
  Future<void> load({bool force = false}) async {
    if (_loaded && !force) return;
    final prefs = await SharedPreferences.getInstance();
    final savedTips = prefs.getStringList(_readTipsKey) ?? const <String>[];
    final savedChecks = prefs.getStringList(_checklistKey) ?? const <String>[];

    _readTipIds
      ..clear()
      ..addAll(savedTips);
    _completedChecklistIds
      ..clear()
      ..addAll(savedChecks);
    _loaded = true;
    notifyListeners();
  }

  /// Records that a user opened/read a safety guide tip.
  Future<void> markTipRead(String tipId) async {
    if (_readTipIds.contains(tipId)) return;
    _readTipIds.add(tipId);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_readTipsKey, _readTipIds.toList());
  }

  /// Syncs completed checklist item IDs and recalculates safety score.
  Future<void> updateCompletedChecklist(Set<String> ids) async {
    _completedChecklistIds
      ..clear()
      ..addAll(ids);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _checklistKey,
      _completedChecklistIds.toList(),
    );
  }

  /// Clears saved reading and checklist progress from local storage.
  Future<void> resetAll() async {
    _readTipIds.clear();
    _completedChecklistIds.clear();
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_readTipsKey);
    await prefs.remove(_checklistKey);
  }

  @visibleForTesting
  void resetForTesting() {
    _readTipIds.clear();
    _completedChecklistIds.clear();
    _loaded = false;
    notifyListeners();
  }
}

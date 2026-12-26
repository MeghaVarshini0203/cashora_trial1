import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists bookmarked ATM safety guides, fraud topics, and tips offline.
class BookmarkService extends ChangeNotifier {
  BookmarkService._();

  static final BookmarkService instance = BookmarkService._();

  static const String _bookmarksKey = 'bookmarked_safety_tip_ids';

  final Set<String> _bookmarkedIds = <String>{};
  bool _loaded = false;

  Set<String> get bookmarkedIds => Set<String>.unmodifiable(_bookmarkedIds);

  int get count => _bookmarkedIds.length;

  static String guideKey(String id) => 'guide:$id';
  static String fraudKey(String id) => 'fraud:$id';

  bool isBookmarked(String id) => _bookmarkedIds.contains(id);

  Future<void> load({bool force = false}) async {
    if (_loaded && !force) return;
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_bookmarksKey) ?? const <String>[];
    _bookmarkedIds
      ..clear()
      ..addAll(saved);
    _loaded = true;
    notifyListeners();
  }

  Future<void> toggle(String id) async {
    if (_bookmarkedIds.contains(id)) {
      _bookmarkedIds.remove(id);
    } else {
      _bookmarkedIds.add(id);
    }
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_bookmarksKey, _bookmarkedIds.toList());
  }

  Future<void> remove(String id) async {
    if (!_bookmarkedIds.remove(id)) return;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_bookmarksKey, _bookmarkedIds.toList());
  }

  Future<void> clearAll() async {
    _bookmarkedIds.clear();
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_bookmarksKey);
  }

  @visibleForTesting
  void resetForTesting() {
    _bookmarkedIds.clear();
    _loaded = false;
    notifyListeners();
  }
}

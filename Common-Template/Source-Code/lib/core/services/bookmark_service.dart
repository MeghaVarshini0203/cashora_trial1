import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists bookmarked ATM safety tips for quick offline access.
class BookmarkService extends ChangeNotifier {
  BookmarkService._();

  static final BookmarkService instance = BookmarkService._();

  static const String _bookmarksKey = 'bookmarked_safety_tip_ids';

  final Set<String> _bookmarkedIds = <String>{};
  bool _loaded = false;

  Set<String> get bookmarkedIds => Set<String>.unmodifiable(_bookmarkedIds);

  int get count => _bookmarkedIds.length;

  bool isBookmarked(String tipId) => _bookmarkedIds.contains(tipId);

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

  Future<void> toggle(String tipId) async {
    if (_bookmarkedIds.contains(tipId)) {
      _bookmarkedIds.remove(tipId);
    } else {
      _bookmarkedIds.add(tipId);
    }
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_bookmarksKey, _bookmarkedIds.toList());
  }

  @visibleForTesting
  void resetForTesting() {
    _bookmarkedIds.clear();
    _loaded = false;
    notifyListeners();
  }
}

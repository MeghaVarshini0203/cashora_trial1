import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/personal_note.dart';

/// Persists personal ATM safety notes locally using SharedPreferences.
class NotesService extends ChangeNotifier {
  NotesService._();

  static final NotesService instance = NotesService._();

  static const String _notesKey = 'personal_safety_notes';

  final List<PersonalNote> _notes = <PersonalNote>[];
  bool _loaded = false;

  List<PersonalNote> get notes => List<PersonalNote>.unmodifiable(_notes);

  Future<void> load({bool force = false}) async {
    if (_loaded && !force) return;
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_notesKey);
    _notes.clear();

    if (raw != null && raw.isNotEmpty) {
      try {
        final decoded = jsonDecode(raw) as List<dynamic>;
        for (final entry in decoded) {
          if (entry is Map<String, dynamic>) {
            _notes.add(PersonalNote.fromJson(entry));
          }
        }
      } catch (_) {
        // Ignore corrupted data safely.
      }
    }

    _loaded = true;
    notifyListeners();
  }

  Future<void> addNote({required String title, required String content}) async {
    await load();
    final note = PersonalNote(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title.trim(),
      content: content.trim(),
      updatedAt: DateTime.now(),
    );
    _notes.insert(0, note);
    notifyListeners();
    await _save();
  }

  Future<void> updateNote({
    required String id,
    required String title,
    required String content,
  }) async {
    await load();
    final idx = _notes.indexWhere((n) => n.id == id);
    if (idx < 0) return;

    final updated = _notes[idx].copyWith(
      title: title.trim(),
      content: content.trim(),
      updatedAt: DateTime.now(),
    );
    _notes
      ..removeAt(idx)
      ..insert(0, updated);
    notifyListeners();
    await _save();
  }

  Future<void> deleteNote(String id) async {
    await load();
    _notes.removeWhere((n) => n.id == id);
    notifyListeners();
    await _save();
  }

  Future<void> clearAll() async {
    _notes.clear();
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_notesKey);
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _notesKey,
      jsonEncode(_notes.map((n) => n.toJson()).toList()),
    );
  }

  @visibleForTesting
  void resetForTesting() {
    _notes.clear();
    _loaded = false;
    notifyListeners();
  }
}

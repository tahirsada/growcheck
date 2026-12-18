import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Learning progress kept only on this device (no account): saved lessons, finished lessons,
/// recently opened lessons, where a video was paused, the child's age group the parent picked
/// for suggestions, and the language lesson text is shown in.
///
/// Nothing here is read from screening results.
class LearningProgress {
  final SharedPreferences prefs;
  final void Function() onChanged;
  LearningProgress(this.prefs, this.onChanged);

  static const _saved = 'learn.saved', _done = 'learn.done', _recent = 'learn.recent', _pos = 'learn.pos', _age = 'learn.age';
  static const _textLang = 'learn.textLang';
  static const recentLimit = 12;

  List<String> _list(String k) => prefs.getStringList(k) ?? const [];
  Future<void> _setList(String k, List<String> v) async {
    await prefs.setStringList(k, v);
    onChanged();
  }

  Set<String> get saved => _list(_saved).toSet();
  bool isSaved(String id) => _list(_saved).contains(id);
  Future<void> toggleSaved(String id) {
    final l = [..._list(_saved)];
    l.contains(id) ? l.remove(id) : l.insert(0, id);
    return _setList(_saved, l);
  }

  /// Saved ids, newest first.
  List<String> get savedOrdered => _list(_saved);

  Set<String> get done => _list(_done).toSet();
  bool isDone(String id) => _list(_done).contains(id);
  Future<void> setDone(String id, bool value) {
    final l = [..._list(_done)]..remove(id);
    if (value) l.insert(0, id);
    return _setList(_done, l);
  }

  /// Most recently opened first.
  List<String> get recent => _list(_recent);
  Future<void> markOpened(String id) {
    final l = [id, ..._list(_recent).where((x) => x != id)];
    return _setList(_recent, l.take(recentLimit).toList());
  }

  Map<String, int> get _positions {
    final raw = prefs.getString(_pos);
    if (raw == null) return {};
    try {
      return (jsonDecode(raw) as Map<String, dynamic>).map((k, v) => MapEntry(k, (v as num).toInt()));
    } catch (_) {
      return {};
    }
  }

  /// Seconds into the video where the parent stopped, or 0.
  int position(String id) => _positions[id] ?? 0;

  /// Videos started but not finished, most recent first.
  List<String> get inProgress {
    final p = _positions;
    final d = done;
    return recent.where((id) => (p[id] ?? 0) > 0 && !d.contains(id)).toList();
  }

  Future<void> savePosition(String id, int seconds, {bool notify = false}) async {
    final p = _positions;
    if (seconds <= 0) {
      p.remove(id);
    } else {
      p[id] = seconds;
    }
    await prefs.setString(_pos, jsonEncode(p));
    if (notify) onChanged();
  }

  /// toddler | preschool | school, or null when not chosen.
  String? get ageGroup => prefs.getString(_age);
  Future<void> setAgeGroup(String? v) async {
    v == null ? await prefs.remove(_age) : await prefs.setString(_age, v);
    onChanged();
  }

  /// The language lesson text is shown in: 'ur' or 'en'. Defaults to Urdu for the Urdu
  /// interface and English otherwise (lesson text exists only in these two).
  String textLanguage(String uiLanguage) => prefs.getString(_textLang) ?? (uiLanguage == 'ur' ? 'ur' : 'en');
  Future<void> setTextLanguage(String v) async {
    await prefs.setString(_textLang, v);
    onChanged();
  }

  Future<void> clear() async {
    for (final k in [_saved, _done, _recent, _pos, _age, _textLang]) {
      await prefs.remove(k);
    }
    onChanged();
  }
}

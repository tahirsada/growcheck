import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'scoring.dart';

class ChildInfo {
  final String parentName, childName;
  final String? sex;
  final DateTime dob;
  const ChildInfo({required this.parentName, required this.childName, required this.dob, this.sex});
  int ageMonthsAt(DateTime d) {
    var m = (d.year - dob.year) * 12 + d.month - dob.month;
    if (d.day < dob.day) m--;
    return m < 0 ? 0 : m;
  }
  String get childKey => '${childName.trim().toLowerCase()}|${dob.toIso8601String().substring(0, 10)}';
  Map<String, dynamic> toJson() => {'parent': parentName, 'child': childName, 'sex': sex, 'dob': dob.toIso8601String()};
  factory ChildInfo.fromJson(Map<String, dynamic> j) => ChildInfo(
      parentName: (j['parent'] ?? '') as String, childName: (j['child'] ?? '') as String, sex: j['sex'] as String?,
      dob: DateTime.parse(j['dob'] as String));
}

/// A screening (draft or completed). Completed ones keep a snapshot of the result.
class ScreeningRecord {
  final String id;
  final DateTime createdAt;
  DateTime updatedAt;
  final ChildInfo child;
  final String groupId;
  final Map<String, Answer> answers;
  bool completed;
  String language;
  String? zone;
  Map<String, int> scores;
  ScreeningRecord({
    required this.id, required this.createdAt, required this.updatedAt, required this.child, required this.groupId,
    required this.answers, this.completed = false, this.language = 'en', this.zone, Map<String, int>? scores,
  }) : scores = scores ?? {};

  void applyResult(ScreeningResult r) {
    zone = r.zone;
    scores = {
      'developmental': r.developmental, 'developmentalMax': r.developmentalMax, 'milestones': r.milestones,
      'milestonesMax': r.milestonesMax, 'autism': r.autismSigns, 'autismMax': r.autismSignsMax,
      'background': r.background, 'health': r.health,
    };
  }

  Map<String, dynamic> toJson() => {
        'id': id, 'created': createdAt.toIso8601String(), 'updated': updatedAt.toIso8601String(), 'child': child.toJson(),
        'group': groupId, 'answers': answers.map((k, v) => MapEntry(k, v.toJson())), 'completed': completed,
        'lang': language, 'zone': zone, 'scores': scores,
      };
  factory ScreeningRecord.fromJson(Map<String, dynamic> j) => ScreeningRecord(
        id: j['id'] as String,
        createdAt: DateTime.parse(j['created'] as String),
        updatedAt: DateTime.parse((j['updated'] ?? j['created']) as String),
        child: ChildInfo.fromJson(j['child'] as Map<String, dynamic>),
        groupId: j['group'] as String,
        answers: ((j['answers'] ?? {}) as Map<String, dynamic>).map((k, v) => MapEntry(k, Answer.fromJson(v as Map<String, dynamic>))),
        completed: j['completed'] == true,
        language: (j['lang'] ?? 'en') as String,
        zone: j['zone'] as String?,
        scores: ((j['scores'] ?? {}) as Map<String, dynamic>).map((k, v) => MapEntry(k, (v as num).toInt())),
      );
}

/// On-device storage for completed screenings (history) and in-progress drafts.
class HistoryRepository {
  static const _key = 'screenings_v1';
  final SharedPreferences prefs;
  HistoryRepository(this.prefs);

  List<ScreeningRecord> _all() {
    final raw = prefs.getString(_key);
    if (raw == null) return [];
    try {
      return (jsonDecode(raw) as List).map((e) => ScreeningRecord.fromJson(e as Map<String, dynamic>)).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> _write(List<ScreeningRecord> all) => prefs.setString(_key, jsonEncode(all.map((e) => e.toJson()).toList()));

  List<ScreeningRecord> history() => _all().where((r) => r.completed).toList()..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  List<ScreeningRecord> drafts() => _all().where((r) => !r.completed).toList()..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  ScreeningRecord? byId(String id) {
    for (final r in _all()) {
      if (r.id == id) return r;
    }
    return null;
  }

  Future<void> save(ScreeningRecord r) async {
    final all = _all()..removeWhere((e) => e.id == r.id);
    r.updatedAt = DateTime.now();
    all.add(r);
    await _write(all);
  }

  Future<void> delete(String id) async => _write(_all()..removeWhere((e) => e.id == id));
  Future<void> clear() async => prefs.remove(_key);

  /// Completed screenings grouped by child, newest first within each child.
  Map<String, List<ScreeningRecord>> byChild() {
    final m = <String, List<ScreeningRecord>>{};
    for (final r in history()) {
      m.putIfAbsent(r.child.childKey, () => []).add(r);
    }
    return m;
  }
}

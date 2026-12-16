import 'dart:convert';

/// Questionnaire content loaded from assets/questionnaire/questionnaire.json.
class AnswerOption {
  final String label;
  final int points;
  final bool concern;
  const AnswerOption(this.label, this.points, this.concern);
  factory AnswerOption.fromJson(Map<String, dynamic> j) =>
      AnswerOption(j['label'] as String, (j['points'] as num).toInt(), j['concern'] == true);
}

class Question {
  final String id, key, text, type, scoredIn;
  final int number;
  final List<AnswerOption> options;
  final bool redFlag, milestone;
  final String? redFlagAction, note, example, subgroup, category, domain, healthAdvice, forceZone;
  Question({
    required this.id, required this.key, required this.text, required this.type, required this.scoredIn,
    required this.number, required this.options, required this.redFlag, required this.milestone,
    this.redFlagAction, this.note, this.example, this.subgroup, this.category, this.domain, this.healthAdvice, this.forceZone,
  });
  bool get isMulti => type == 'multi_choice';
  factory Question.fromJson(Map<String, dynamic> j) => Question(
        id: j['id'] as String,
        key: j['key'] as String,
        text: j['text'] as String,
        type: j['type'] as String,
        scoredIn: (j['scored_in'] ?? 'none') as String,
        number: (j['number'] as num).toInt(),
        options: (j['options'] as List).map((o) => AnswerOption.fromJson(o as Map<String, dynamic>)).toList(),
        redFlag: j['red_flag'] == true,
        milestone: j['milestone'] == true,
        redFlagAction: j['red_flag_action'] as String?,
        note: j['note'] as String?,
        example: j['example'] as String?,
        subgroup: j['subgroup'] as String?,
        category: j['category'] as String?,
        domain: j['domain'] as String?,
        healthAdvice: j['health_advice'] as String?,
        forceZone: j['force_zone'] as String?,
      );
}

class Section {
  final String id, title, intro;

  /// Section name without the "Section X:" prefix, used to build localized headings.
  final String name;
  final List<Question> questions;
  Section(this.id, this.title, this.intro, this.questions, {String? name}) : name = name ?? title;
  factory Section.fromJson(Map<String, dynamic> j) => Section(
        j['id'] as String,
        j['title'] as String,
        (j['parent_intro'] ?? '') as String,
        (j['questions'] as List).map((q) => Question.fromJson(q as Map<String, dynamic>)).toList(),
        name: j['name'] as String?,
      );
}

/// Localized section letter: Arabic-script letters for the RTL languages, Devanagari for Hindi, A–E otherwise.
String sectionLetter(String langCode, String id) {
  const latin = ['A', 'B', 'C', 'D', 'E'];
  final i = latin.indexOf(id);
  if (i < 0) return id;
  const urdu = ['الف', 'ب', 'ج', 'د', 'ہ'];
  const arabic = ['أ', 'ب', 'ج', 'د', 'هـ'];
  const hindi = ['क', 'ख', 'ग', 'घ', 'ङ'];
  return switch (langCode) {
    'ur' || 'pa' || 'ps' || 'sd' => urdu[i],
    'ar' => arabic[i],
    'hi' => hindi[i],
    _ => latin[i],
  };
}

class ZoneBand {
  final String zone;
  final int min;
  final int? max;
  ZoneBand(this.zone, this.min, this.max);
  bool contains(int v) => v >= min && (max == null || v <= max!);
}

class AgeGroup {
  final String id, label;
  final int minMonths;
  final int? maxMonths;
  final List<Section> sections;
  final List<ZoneBand> bands;
  final int milestonesMax, autismMax, backgroundMax, healthMax;
  AgeGroup({
    required this.id, required this.label, required this.minMonths, required this.maxMonths, required this.sections,
    required this.bands, required this.milestonesMax, required this.autismMax, required this.backgroundMax, required this.healthMax,
  });
  int get developmentalMax => milestonesMax + autismMax;
  Iterable<Question> get allQuestions => sections.expand((s) => s.questions);
  factory AgeGroup.fromJson(Map<String, dynamic> j, String bandSet) {
    final zones = j['zones'] as Map<String, dynamic>;
    final set = (zones[bandSet] ?? zones['proposed']) as Map<String, dynamic>;
    return AgeGroup(
      id: j['id'] as String,
      label: j['label'] as String,
      minMonths: (j['age_months_min'] as num).toInt(),
      maxMonths: (j['age_months_max'] as num?)?.toInt(),
      sections: (j['sections'] as List).map((s) => Section.fromJson(s as Map<String, dynamic>)).toList(),
      bands: (set['bands'] as List)
          .map((b) => ZoneBand(b['zone'] as String, (b['min'] as num).toInt(), (b['max'] as num?)?.toInt()))
          .toList(),
      milestonesMax: (j['milestones_score_max'] as num? ?? 0).toInt(),
      autismMax: (j['autism_signs_score_max'] as num? ?? 0).toInt(),
      backgroundMax: (j['background_score_max'] as num? ?? 0).toInt(),
      healthMax: (j['health_score_max'] as num? ?? 0).toInt(),
    );
  }
}

class ZoneMessage {
  final String title, meaning, message;
  ZoneMessage(this.title, this.meaning, this.message);
}

class TipGroup {
  final String domain, title;
  final List<String> tips;
  TipGroup(this.domain, this.title, this.tips);
}

class InfoCard {
  final String title, body;
  final List<String> sources;
  InfoCard(this.title, this.body, this.sources);
}

class ScoringRules {
  final List<String> zoneOrder;
  final int milestoneNoThreshold;
  final String milestoneMinZone;
  final String? concernKey, concernMinZone;
  final int backgroundMinPoints;
  final String backgroundFrom, backgroundTo;
  ScoringRules({
    required this.zoneOrder, required this.milestoneNoThreshold, required this.milestoneMinZone, this.concernKey,
    this.concernMinZone, required this.backgroundMinPoints, required this.backgroundFrom, required this.backgroundTo,
  });
  factory ScoringRules.fromJson(Map<String, dynamic> s) {
    final mf = (s['milestone_auto_flag'] ?? {}) as Map<String, dynamic>;
    final pc = (s['parent_concern'] ?? {}) as Map<String, dynamic>;
    final bl = (s['background_lift'] ?? {}) as Map<String, dynamic>;
    return ScoringRules(
      zoneOrder: ((s['zone_order'] ?? ['Green', 'Grey', 'Orange', 'Red']) as List).cast<String>(),
      milestoneNoThreshold: (mf['no_count_threshold'] as num? ?? 3).toInt(),
      milestoneMinZone: (mf['minimum_zone'] ?? 'Orange') as String,
      concernKey: pc['question_key'] as String?,
      concernMinZone: pc['minimum_zone'] as String?,
      backgroundMinPoints: (bl['min_points'] as num? ?? 999).toInt(),
      backgroundFrom: (bl['from_zone'] ?? 'Grey') as String,
      backgroundTo: (bl['to_zone'] ?? 'Orange') as String,
    );
  }
}

class Questionnaire {
  final String version, disclaimer, orangeRedNotice, underTwelveNote, backgroundNote, healthNote;
  final List<AgeGroup> groups;
  final Map<String, ZoneMessage> zones;
  final List<String> recommendations, doctorChecklist;
  final Map<String, TipGroup> tips;
  final List<InfoCard> about;
  final ScoringRules rules;
  Questionnaire({
    required this.version, required this.disclaimer, required this.orangeRedNotice, required this.underTwelveNote,
    required this.backgroundNote, required this.healthNote, required this.groups, required this.zones,
    required this.recommendations, required this.doctorChecklist, required this.tips, required this.about, required this.rules,
  });

  static Questionnaire parse(String source) {
    final j = jsonDecode(source) as Map<String, dynamic>;
    final scoring = (j['scoring'] ?? {}) as Map<String, dynamic>;
    final bandSet = (scoring['band_set'] ?? 'proposed') as String;
    final sc = (j['support_content'] ?? {}) as Map<String, dynamic>;
    final tipsJ = (sc['home_tips'] ?? {}) as Map<String, dynamic>;
    return Questionnaire(
      version: (j['version'] ?? '') as String,
      disclaimer: (j['disclaimer'] ?? '') as String,
      orangeRedNotice: (j['orange_red_notice'] ?? '') as String,
      underTwelveNote: (j['under_12_note'] ?? '') as String,
      backgroundNote: (j['background_note'] ?? '') as String,
      healthNote: (j['health_note'] ?? '') as String,
      groups: (j['age_groups'] as List).map((g) => AgeGroup.fromJson(g as Map<String, dynamic>, bandSet)).toList(),
      zones: (j['zone_messages'] as Map<String, dynamic>).map((k, v) =>
          MapEntry(k, ZoneMessage(v['title'] as String, v['meaning'] as String, v['parent_message'] as String))),
      recommendations: ((j['final_recommendations'] ?? []) as List).cast<String>(),
      doctorChecklist: ((sc['doctor_visit_checklist'] ?? []) as List).cast<String>(),
      tips: tipsJ.map((k, v) => MapEntry(k, TipGroup(k, v['title'] as String, (v['tips'] as List).cast<String>()))),
      about: ((sc['about'] ?? []) as List)
          .map((a) => InfoCard(a['title'] as String, a['body'] as String, ((a['sources'] ?? []) as List).cast<String>()))
          .toList(),
      rules: ScoringRules.fromJson(scoring),
    );
  }

  AgeGroup? groupById(String id) {
    for (final g in groups) {
      if (g.id == id) return g;
    }
    return null;
  }

  /// Picks the age group for an age in months. Ages between groups use the nearest lower group.
  /// Returns null for children younger than the first group.
  AgeGroup? groupForAge(int months) {
    final sorted = [...groups]..sort((a, b) => a.minMonths.compareTo(b.minMonths));
    AgeGroup? pick;
    for (final g in sorted) {
      if (months >= g.minMonths) pick = g;
    }
    return pick;
  }
}

/// Looks up translations of questionnaire content (keyed by the English text).
class ContentTranslator {
  final Map<String, String> map;
  const ContentTranslator(this.map);
  static const identity = ContentTranslator({});
  String call(String? en) {
    if (en == null) return '';
    return map[en] ?? en;
  }
}

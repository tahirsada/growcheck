import 'dart:convert';

import 'package:flutter/services.dart';

/// The Grow Together learning catalog: a versioned JSON asset (`assets/learning/catalog.json`)
/// built by `tool/learning/build.py`. Widgets read lessons from here and never hold URLs.
///
/// Lesson text exists in English and Urdu. [LText.resolve] picks the requested language and
/// falls back to English.
class LText {
  final String en, ur;
  const LText(this.en, this.ur);
  factory LText.fromJson(Object? j) {
    final m = (j as Map?) ?? const {};
    return LText((m['en'] as String?) ?? '', (m['ur'] as String?) ?? '');
  }
  String resolve(String lang) => lang == 'ur' && ur.isNotEmpty ? ur : en;
  bool matches(String q) => en.toLowerCase().contains(q) || ur.contains(q);
}

/// A list of strings in both languages (guide steps, bullet lists).
class LList {
  final List<String> en, ur;
  const LList(this.en, this.ur);
  factory LList.fromJson(Object? j) {
    final m = (j as Map?) ?? const {};
    List<String> l(Object? v) => ((v as List?) ?? const []).cast<String>();
    return LList(l(m['en']), l(m['ur']));
  }
  List<String> resolve(String lang) => lang == 'ur' && ur.isNotEmpty ? ur : en;
}

class LearnCategory {
  final String id, short, illustration;
  final LText name, clinical, tagline;
  final int order;
  const LearnCategory(this.id, this.short, this.name, this.clinical, this.tagline, this.illustration, this.order);
  factory LearnCategory.fromJson(Map<String, dynamic> j) => LearnCategory(
        j['id'] as String,
        j['short'] as String,
        LText.fromJson(j['name']),
        LText.fromJson(j['clinical']),
        LText.fromJson(j['tagline']),
        j['illustration'] as String,
        j['order'] as int,
      );
}

class LearnTopic {
  final String id, category;
  final int order;
  final LText title;
  const LearnTopic(this.id, this.category, this.order, this.title);
  factory LearnTopic.fromJson(Map<String, dynamic> j) =>
      LearnTopic(j['id'] as String, j['category'] as String, j['order'] as int, LText.fromJson(j['title']));
}

class LearnConcern {
  final String id, icon;
  final LText title;
  final List<String> topics;
  const LearnConcern(this.id, this.icon, this.title, this.topics);
  factory LearnConcern.fromJson(Map<String, dynamic> j) =>
      LearnConcern(j['id'] as String, j['icon'] as String, LText.fromJson(j['title']), (j['topics'] as List).cast<String>());
}

class Source {
  final String title, url, organization;
  const Source(this.title, this.url, this.organization);
  factory Source.fromJson(Map<String, dynamic> j) => Source(j['title'] as String, j['url'] as String, j['organization'] as String);
}

/// Spoken language of a video. `hiUr` is Hindi or mixed Hindi/Urdu; `unconfirmed` is shown as such.
enum AudioLanguage { en, ur, hiUr, unconfirmed }

AudioLanguage _audio(String? v) => switch (v) {
      'en' => AudioLanguage.en,
      'ur' => AudioLanguage.ur,
      'hi-ur' => AudioLanguage.hiUr,
      _ => AudioLanguage.unconfirmed,
    };

class VideoInfo {
  final String provider, id, url, originalTitle, channel, organization, credential;
  final String? channelUrl;
  final AudioLanguage audio;

  /// high | medium | low: how sure we are of the spoken language.
  final String audioConfidence;
  const VideoInfo({
    required this.provider,
    required this.id,
    required this.url,
    required this.originalTitle,
    required this.channel,
    required this.channelUrl,
    required this.organization,
    required this.credential,
    required this.audio,
    required this.audioConfidence,
  });
  factory VideoInfo.fromJson(Map<String, dynamic> j) => VideoInfo(
        provider: j['provider'] as String,
        id: j['id'] as String,
        url: j['url'] as String,
        originalTitle: j['originalTitle'] as String,
        channel: j['channel'] as String,
        channelUrl: j['channelUrl'] as String?,
        organization: j['organization'] as String,
        credential: j['credential'] as String,
        audio: _audio(j['audio'] as String?),
        audioConfidence: (j['audioConfidence'] as String?) ?? 'low',
      );
}

class GuideBody {
  final LList objectives, need, steps, observe, adapt, seekHelp;
  const GuideBody(this.objectives, this.need, this.steps, this.observe, this.adapt, this.seekHelp);
  factory GuideBody.fromJson(Map<String, dynamic> j) => GuideBody(
        LList.fromJson(j['objectives']),
        LList.fromJson(j['need']),
        LList.fromJson(j['steps']),
        LList.fromJson(j['observe']),
        LList.fromJson(j['adapt']),
        LList.fromJson(j['seekHelp']),
      );
}

enum LessonType { video, guide }

class Lesson {
  final String id, category, topic, level, reviewStatus;
  final LessonType type;
  final LText title, summary;
  final LText? safety;
  final List<String> ages, concerns, skills, related;
  final String? supervision;
  final VideoInfo? video;
  final GuideBody? guide;
  final List<Source> sources;
  const Lesson({
    required this.id,
    required this.type,
    required this.category,
    required this.topic,
    required this.title,
    required this.summary,
    required this.ages,
    required this.level,
    required this.concerns,
    required this.skills,
    required this.related,
    required this.sources,
    required this.reviewStatus,
    this.safety,
    this.supervision,
    this.video,
    this.guide,
  });
  bool get isVideo => type == LessonType.video;

  factory Lesson.fromJson(Map<String, dynamic> j) {
    List<String> l(String k) => ((j[k] as List?) ?? const []).cast<String>();
    final type = j['type'] == 'video' ? LessonType.video : LessonType.guide;
    return Lesson(
      id: j['id'] as String,
      type: type,
      category: j['category'] as String,
      topic: j['topic'] as String,
      title: LText.fromJson(j['title']),
      summary: LText.fromJson(j['summary']),
      ages: l('ages'),
      level: (j['level'] as String?) ?? 'start',
      concerns: l('concerns'),
      skills: l('skills'),
      related: l('related'),
      sources: [for (final s in (j['sources'] as List? ?? const [])) Source.fromJson(s as Map<String, dynamic>)],
      reviewStatus: ((j['review'] as Map?)?['status'] as String?) ?? 'pending_clinical_review',
      safety: j['safety'] == null ? null : LText.fromJson(j['safety']),
      supervision: j['supervision'] as String?,
      video: type == LessonType.video ? VideoInfo.fromJson(j['video'] as Map<String, dynamic>) : null,
      guide: type == LessonType.guide ? GuideBody.fromJson(j['guide'] as Map<String, dynamic>) : null,
    );
  }
}

/// What a list of lessons is filtered by. Empty sets mean "any".
class LessonFilter {
  final String query;
  final Set<String> categories, ages, concerns;
  final Set<AudioLanguage> audio;
  final LessonType? type;
  final bool savedOnly;
  const LessonFilter({
    this.query = '',
    this.categories = const {},
    this.ages = const {},
    this.concerns = const {},
    this.audio = const {},
    this.type,
    this.savedOnly = false,
  });
  bool get isEmpty =>
      query.trim().isEmpty && categories.isEmpty && ages.isEmpty && concerns.isEmpty && audio.isEmpty && type == null && !savedOnly;
  int get activeCount =>
      categories.length + ages.length + concerns.length + audio.length + (type == null ? 0 : 1) + (savedOnly ? 1 : 0);

  LessonFilter copyWith({
    String? query,
    Set<String>? categories,
    Set<String>? ages,
    Set<String>? concerns,
    Set<AudioLanguage>? audio,
    LessonType? type,
    bool clearType = false,
    bool? savedOnly,
  }) =>
      LessonFilter(
        query: query ?? this.query,
        categories: categories ?? this.categories,
        ages: ages ?? this.ages,
        concerns: concerns ?? this.concerns,
        audio: audio ?? this.audio,
        type: clearType ? null : (type ?? this.type),
        savedOnly: savedOnly ?? this.savedOnly,
      );
}

class LearningCatalog {
  final int schemaVersion;
  final String contentVersion, updated;
  final LText reviewNotice;
  final List<LearnCategory> categories;
  final List<LearnTopic> topics;
  final List<LearnConcern> concerns;
  final Map<String, LText> ages, skills;
  final List<Lesson> lessons;
  final Map<String, Lesson> _byId;

  LearningCatalog({
    required this.schemaVersion,
    required this.contentVersion,
    required this.updated,
    required this.reviewNotice,
    required this.categories,
    required this.topics,
    required this.concerns,
    required this.ages,
    required this.skills,
    required this.lessons,
  }) : _byId = {for (final l in lessons) l.id: l};

  static const supportedSchema = 1;
  static const assetPath = 'assets/learning/catalog.json';

  static Future<LearningCatalog> load([AssetBundle? bundle]) async => parse(await (bundle ?? rootBundle).loadString(assetPath));

  static LearningCatalog parse(String raw) {
    final j = jsonDecode(raw) as Map<String, dynamic>;
    final schema = j['schemaVersion'] as int;
    if (schema > supportedSchema) throw FormatException('Unsupported learning catalog schema $schema');
    Map<String, LText> labels(String k) => {for (final a in j[k] as List) (a as Map)['id'] as String: LText.fromJson(a['label'])};
    return LearningCatalog(
      schemaVersion: schema,
      contentVersion: j['contentVersion'] as String,
      updated: j['updated'] as String,
      reviewNotice: LText.fromJson(j['reviewNotice']),
      categories: [for (final c in j['categories'] as List) LearnCategory.fromJson(c as Map<String, dynamic>)]
        ..sort((a, b) => a.order.compareTo(b.order)),
      topics: [for (final t in j['topics'] as List) LearnTopic.fromJson(t as Map<String, dynamic>)],
      concerns: [for (final c in j['concerns'] as List) LearnConcern.fromJson(c as Map<String, dynamic>)],
      ages: labels('ages'),
      skills: labels('skills'),
      lessons: [for (final l in j['lessons'] as List) Lesson.fromJson(l as Map<String, dynamic>)],
    );
  }

  Lesson? lesson(String id) => _byId[id];
  LearnCategory category(String id) => categories.firstWhere((c) => c.id == id);
  LearnTopic? topic(String id) => topics.where((t) => t.id == id).firstOrNull;
  List<LearnTopic> topicsOf(String category) => topics.where((t) => t.category == category).toList()..sort((a, b) => a.order.compareTo(b.order));
  List<Lesson> inTopic(String topic) {
    final l = lessons.where((x) => x.topic == topic);
    // Written guides first: they work offline.
    return [...l.where((x) => !x.isVideo), ...l.where((x) => x.isVideo)];
  }

  List<Lesson> inCategory(String category) => lessons.where((x) => x.category == category).toList();

  /// Lessons matching [f]. [saved] is the set of saved ids, used when `savedOnly` is on.
  List<Lesson> filter(LessonFilter f, {Set<String> saved = const {}}) {
    final q = f.query.trim().toLowerCase();
    return lessons.where((l) {
      if (f.categories.isNotEmpty && !f.categories.contains(l.category)) return false;
      if (f.ages.isNotEmpty && !l.ages.any(f.ages.contains)) return false;
      if (f.concerns.isNotEmpty && !l.concerns.any(f.concerns.contains)) return false;
      if (f.type != null && l.type != f.type) return false;
      if (f.savedOnly && !saved.contains(l.id)) return false;
      if (f.audio.isNotEmpty && (!l.isVideo || !f.audio.contains(l.video!.audio))) return false;
      if (q.isNotEmpty && !_matches(l, q)) return false;
      return true;
    }).toList();
  }

  bool _matches(Lesson l, String q) {
    if (l.title.matches(q) || l.summary.matches(q)) return true;
    if (topic(l.topic)?.title.matches(q) ?? false) return true;
    if (l.skills.any((s) => skills[s]?.matches(q) ?? false)) return true;
    final c = categories.where((c) => c.id == l.category).firstOrNull;
    if (c != null && (c.name.matches(q) || c.clinical.matches(q) || c.short.toLowerCase() == q)) return true;
    final v = l.video;
    if (v != null && (v.originalTitle.toLowerCase().contains(q) || v.organization.toLowerCase().contains(q) || v.channel.toLowerCase().contains(q))) {
      return true;
    }
    return l.guide?.steps.en.any((s) => s.toLowerCase().contains(q)) ?? false;
  }
}

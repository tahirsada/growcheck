import 'questionnaire.dart';

/// An answer: a single option index, or a set of indexes for multi-choice questions.
class Answer {
  final int? option;
  final List<int> multi;
  const Answer.single(int this.option) : multi = const [];
  const Answer.multi(this.multi) : option = null;
  bool get isAnswered => option != null || multi.isNotEmpty;
  Map<String, dynamic> toJson() => option != null ? {'o': option} : {'m': multi};
  factory Answer.fromJson(Map<String, dynamic> j) =>
      j.containsKey('o') ? Answer.single((j['o'] as num).toInt()) : Answer.multi(((j['m'] ?? []) as List).map((e) => (e as num).toInt()).toList());
}

enum ZoneReason { base, milestone, parentConcern, background, regression }

class SectionScore {
  final String id;
  final int score, max, concerns;
  const SectionScore(this.id, this.score, this.max, this.concerns);
}

class ScreeningResult {
  final String zone, baseZone;
  final int milestones, milestonesMax, autismSigns, autismSignsMax, background, backgroundMax, health, healthMax;
  final int milestoneNoCount;
  final List<SectionScore> sections;
  final List<String> redFlagKeys, backgroundKeys, healthKeys;
  final Set<String> weakDomains;
  final List<ZoneReason> reasons;
  const ScreeningResult({
    required this.zone, required this.baseZone, required this.milestones, required this.milestonesMax,
    required this.autismSigns, required this.autismSignsMax, required this.background, required this.backgroundMax,
    required this.health, required this.healthMax, required this.milestoneNoCount, required this.sections,
    required this.redFlagKeys, required this.backgroundKeys, required this.healthKeys, required this.weakDomains, required this.reasons,
  });
  int get developmental => milestones + autismSigns;
  int get developmentalMax => milestonesMax + autismSignsMax;
}

/// Pure scoring logic, driven by the questionnaire JSON (bands and rules).
class ScoringEngine {
  final ScoringRules rules;
  const ScoringEngine(this.rules);

  int _rank(String z) => rules.zoneOrder.indexOf(z);
  String _atLeast(String zone, String min) => _rank(zone) >= _rank(min) ? zone : min;

  bool isComplete(AgeGroup g, Map<String, Answer> answers) =>
      g.allQuestions.every((q) => answers[q.key]?.isAnswered == true);

  ScreeningResult score(AgeGroup g, Map<String, Answer> answers) {
    int milestones = 0, autism = 0, background = 0, health = 0, noCount = 0;
    final redFlags = <String>[], bgKeys = <String>[], healthKeys = <String>[];
    final domains = <String>{};
    final sectionScores = <SectionScore>[];
    bool regression = false, worried = false;
    for (final s in g.sections) {
      int ss = 0, smax = 0, sc = 0;
      for (final q in s.questions) {
        final a = answers[q.key];
        final opt = (a?.option != null && a!.option! < q.options.length) ? q.options[a.option!] : null;
        final maxP = q.options.map((o) => o.points).fold<int>(0, (m, p) => p > m ? p : m);
        if (q.scoredIn != 'none') smax += maxP;
        if (opt == null) continue;
        if (q.scoredIn != 'none') ss += opt.points;
        if (opt.concern) sc++;
        switch (q.scoredIn) {
          case 'milestones':
            milestones += opt.points;
            break;
          case 'autism_signs':
            autism += opt.points;
            break;
          case 'background':
            background += opt.points;
            if (opt.concern) bgKeys.add(q.key);
            break;
          case 'health':
            health += opt.points;
            if (opt.concern) healthKeys.add(q.key);
            break;
        }
        if (s.id == 'B' && (q.milestone || q.category == 'milestones') && opt.concern) noCount++;
        if (opt.concern && q.redFlag) redFlags.add(q.key);
        if (opt.concern && q.forceZone != null) regression = true;
        if (opt.concern && q.key == rules.concernKey) worried = true;
        if (opt.concern && q.domain != null && q.category != 'regression') domains.add(q.domain!);
      }
      sectionScores.add(SectionScore(s.id, ss, smax, sc));
    }
    final dev = milestones + autism;
    String zone = rules.zoneOrder.first;
    for (final b in g.bands) {
      if (b.contains(dev)) zone = b.zone;
    }
    final base = zone;
    final reasons = <ZoneReason>[ZoneReason.base];
    if (noCount >= rules.milestoneNoThreshold && _rank(zone) < _rank(rules.milestoneMinZone)) {
      zone = rules.milestoneMinZone;
      reasons.add(ZoneReason.milestone);
    }
    if (worried && rules.concernMinZone != null && _rank(zone) < _rank(rules.concernMinZone!)) {
      zone = _atLeast(zone, rules.concernMinZone!);
      reasons.add(ZoneReason.parentConcern);
    }
    if (background >= rules.backgroundMinPoints && zone == rules.backgroundFrom) {
      zone = rules.backgroundTo;
      reasons.add(ZoneReason.background);
    }
    String? forced;
    for (final q in g.allQuestions) {
      final a = answers[q.key];
      if (q.forceZone != null && a?.option != null && a!.option! < q.options.length && q.options[a.option!].concern) {
        forced = q.forceZone;
      }
    }
    if (regression && forced != null && _rank(zone) < _rank(forced)) {
      zone = forced;
      reasons.add(ZoneReason.regression);
    } else if (regression && forced != null) {
      reasons.add(ZoneReason.regression);
    }
    return ScreeningResult(
      zone: zone, baseZone: base, milestones: milestones, milestonesMax: g.milestonesMax, autismSigns: autism,
      autismSignsMax: g.autismMax, background: background, backgroundMax: g.backgroundMax, health: health,
      healthMax: g.healthMax, milestoneNoCount: noCount, sections: sectionScores, redFlagKeys: redFlags,
      backgroundKeys: bgKeys, healthKeys: healthKeys, weakDomains: domains, reasons: reasons,
    );
  }
}

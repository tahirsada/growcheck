import 'dart:io';
import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:child_dev_screening/src/questionnaire.dart';
import 'package:child_dev_screening/src/scoring.dart';

late Questionnaire q;
late ScoringEngine engine;

Map<String, Answer> good(AgeGroup g) {
  final m = <String, Answer>{};
  for (final x in g.allQuestions) {
    if (x.isMulti) {
      m[x.key] = const Answer.multi([0]);
      continue;
    }
    var best = 0;
    for (var i = 0; i < x.options.length; i++) {
      final o = x.options[i];
      final b = x.options[best];
      if (!o.concern && (b.concern || o.points < b.points)) best = i;
    }
    m[x.key] = Answer.single(best);
  }
  return m;
}

int concernIndex(Question x) => x.options.indexWhere((o) => o.concern);
int maxIndex(Question x) {
  var bi = 0;
  for (var i = 0; i < x.options.length; i++) {
    if (x.options[i].points > x.options[bi].points) bi = i;
  }
  return bi;
}

/// Adds exactly [n] developmental points using C–E first, then at most 2 milestone "No"s (no auto-flag).
Map<String, Answer> withPoints(AgeGroup g, int n) {
  final m = good(g);
  var left = n;
  final pool = [
    ...g.allQuestions.where((x) => x.scoredIn == 'autism_signs'),
    ...g.allQuestions.where((x) => x.scoredIn == 'milestones').take(2),
  ];
  for (final x in pool) {
    if (left == 0) break;
    // choose the option giving min(left, max) points
    var pick = -1;
    for (var i = 0; i < x.options.length; i++) {
      final p = x.options[i].points;
      if (p <= left && (pick == -1 || p > x.options[pick].points)) pick = i;
    }
    if (pick >= 0 && x.options[pick].points > 0) {
      m[x.key] = Answer.single(pick);
      left -= x.options[pick].points;
    }
  }
  expect(left, 0, reason: 'could not build score $n for ${g.id}');
  return m;
}

void setAnswer(Map<String, Answer> m, AgeGroup g, String key, {required bool concern}) {
  final x = g.allQuestions.firstWhere((e) => e.key == key);
  m[key] = Answer.single(x.options.indexWhere((o) => o.concern == concern));
}

void main() {
  setUpAll(() {
    q = Questionnaire.parse(File('assets/questionnaire/questionnaire.json').readAsStringSync());
    engine = ScoringEngine(q.rules);
  });

  test('has the 7 client age groups with 5 sections each', () {
    expect(q.groups.map((g) => g.id), ['g1', 'g2', 'g3', 'g4', 'g5', 'g6', 'g7']);
    for (final g in q.groups) {
      expect(g.sections.map((s) => s.id), ['A', 'B', 'C', 'D', 'E']);
      expect(g.allQuestions.where((x) => x.key == 'B_regression').length, 1);
      expect(g.allQuestions.where((x) => x.key == 'A_worry').length, 1);
    }
  });

  test('age to group: nearest lower group, none under 12 months', () {
    expect(q.groupForAge(11), isNull);
    expect(q.groupForAge(12)!.id, 'g1');
    expect(q.groupForAge(18)!.id, 'g1');
    expect(q.groupForAge(21)!.id, 'g1');
    expect(q.groupForAge(24)!.id, 'g2');
    expect(q.groupForAge(35)!.id, 'g2');
    expect(q.groupForAge(36)!.id, 'g3');
    expect(q.groupForAge(60)!.id, 'g5');
    expect(q.groupForAge(84)!.id, 'g7');
    expect(q.groupForAge(130)!.id, 'g7');
  });

  for (var gi = 0; gi < 7; gi++) {
    group('age group g${gi + 1}', () {
      late AgeGroup g;
      setUp(() => g = q.groups[gi]);

      test('all typical answers -> Green with zero score', () {
        final r = engine.score(g, good(g));
        expect(r.zone, 'Green');
        expect(r.developmental, 0);
        expect(engine.isComplete(g, good(g)), isTrue);
      });

      test('zone boundaries follow the JSON bands', () {
        for (final b in g.bands) {
          expect(engine.score(g, withPoints(g, b.min)).zone, b.zone, reason: 'min of ${b.zone}');
          if (b.max != null) {
            expect(engine.score(g, withPoints(g, b.max!)).zone, b.zone, reason: 'max of ${b.zone}');
            expect(engine.score(g, withPoints(g, b.max! + 1)).zone, isNot(b.zone));
          }
        }
      });

      test('3+ milestone "No" answers -> at least Orange (auto-flag); 2 do not', () {
        final m = good(g);
        final ms = g.allQuestions.where((x) => x.scoredIn == 'milestones').toList();
        for (final x in ms.take(2)) {
          m[x.key] = Answer.single(concernIndex(x));
        }
        expect(engine.score(g, m).zone, 'Green');
        m[ms[2].key] = Answer.single(concernIndex(ms[2]));
        final r = engine.score(g, m);
        expect(r.milestoneNoCount, 3);
        expect(r.zone, 'Orange');
        expect(r.reasons, contains(ZoneReason.milestone));
      });

      test('parent worry lifts Green to Grey only', () {
        final m = good(g);
        setAnswer(m, g, 'A_worry', concern: true);
        expect(engine.score(g, m).zone, 'Grey');
        final orange = withPoints(g, g.bands.firstWhere((b) => b.zone == 'Orange').min);
        setAnswer(orange, g, 'A_worry', concern: true);
        expect(engine.score(g, orange).zone, 'Orange');
      });

      test('background factors: Grey -> Orange at most, never from Green or to Red', () {
        final bg = g.allQuestions.where((x) => x.scoredIn == 'background').map((x) => x.key).toList();
        Map<String, Answer> withBg(Map<String, Answer> m) {
          for (final k in bg) {
            setAnswer(m, g, k, concern: true);
          }
          return m;
        }

        expect(engine.score(g, withBg(good(g))).zone, 'Green');
        final grey = g.bands.firstWhere((b) => b.zone == 'Grey').min;
        expect(engine.score(g, withPoints(g, grey)).zone, 'Grey');
        expect(engine.score(g, withBg(withPoints(g, grey))).zone, 'Orange');
        final orange = g.bands.firstWhere((b) => b.zone == 'Orange').min;
        expect(engine.score(g, withBg(withPoints(g, orange))).zone, 'Orange');
      });

      test('general health answers never change the zone', () {
        final m = withPoints(g, g.bands.firstWhere((b) => b.zone == 'Grey').min);
        final before = engine.score(g, m).zone;
        for (final x in g.allQuestions.where((x) => x.scoredIn == 'health')) {
          m[x.key] = Answer.single(maxIndex(x));
        }
        final r = engine.score(g, m);
        expect(r.zone, before);
        expect(r.healthKeys.length, g.allQuestions.where((x) => x.scoredIn == 'health').length);
      });

      test('loss of skills -> Red and red-flag message', () {
        final m = good(g);
        setAnswer(m, g, 'B_regression', concern: true);
        final r = engine.score(g, m);
        expect(r.zone, 'Red');
        expect(r.redFlagKeys, contains('B_regression'));
        expect(r.developmental, 0);
      });

      test('seizure / hearing / vision red flags do not change the zone', () {
        final m = good(g);
        setAnswer(m, g, 'A_hearing', concern: true);
        final r = engine.score(g, m);
        expect(r.redFlagKeys, contains('A_hearing'));
        expect(r.zone, 'Green');
      });
    });
  }

  test('Urdu translation covers every question, option and result text', () {
    final ur = (jsonDecode(File('assets/questionnaire/i18n/ur.json').readAsStringSync()) as Map).cast<String, String>();
    final missing = <String>{};
    void need(String? s) {
      if (s != null && s.trim().isNotEmpty && !ur.containsKey(s)) missing.add(s);
    }
    for (final g in q.groups) {
      need(g.label);
      for (final s in g.sections) {
        need(s.title);
        need(s.intro);
        for (final x in s.questions) {
          need(x.text);
          need(x.note);
          need(x.example);
          need(x.redFlagAction);
          need(x.healthAdvice);
          for (final o in x.options) {
            need(o.label);
          }
        }
      }
    }
    for (final z in q.zones.values) {
      need(z.title);
      need(z.meaning);
      need(z.message);
    }
    q.recommendations.forEach(need);
    q.doctorChecklist.forEach(need);
    need(q.disclaimer);
    need(q.orangeRedNotice);
    for (final t in q.tips.values) {
      need(t.title);
      t.tips.forEach(need);
    }
    for (final a in q.about) {
      need(a.title);
      need(a.body);
    }
    expect(missing, isEmpty, reason: missing.join('\n'));
  });

  test('v2c: every group has the hearing question and the two pointing items, scored like other autism-signs items', () {
    for (final g in q.groups) {
      final hearing = g.allQuestions.where((x) => x.key == 'A_hearing').toList();
      expect(hearing.length, 1, reason: g.id);
      expect(hearing.single.text, 'Does your child have any hearing problems, or do you worry about their hearing?');
      expect(hearing.single.redFlag, isTrue);
      final c = g.sections.firstWhere((s) => s.id == 'C');
      for (final key in ['C_follow_point', 'C_point_share']) {
        final x = c.questions.where((e) => e.key == key).toList();
        expect(x.length, 1, reason: '${g.id} $key');
        expect(x.single.scoredIn, 'autism_signs');
        final m = good(g);
        m[key] = Answer.single(concernIndex(x.single));
        expect(engine.score(g, m).developmental, 1, reason: '${g.id} $key "No" adds 1 point');
      }
      expect(g.allQuestions.where((x) => x.scoredIn == 'autism_signs').fold<int>(0, (a, x) => a + x.options.map((o) => o.points).reduce((p, n) => p > n ? p : n)), 20, reason: g.id);
    }
  });

  test('localized section letters', () {
    expect(sectionLetter('en', 'C'), 'C');
    expect(sectionLetter('ur', 'A'), 'الف');
    expect(sectionLetter('ps', 'C'), 'ج');
    expect(sectionLetter('pa', 'E'), 'ہ');
    expect(sectionLetter('sd', 'D'), 'د');
    expect(sectionLetter('ar', 'A'), 'أ');
    expect(sectionLetter('ar', 'E'), 'هـ');
    expect(sectionLetter('hi', 'B'), 'ख');
  });
}

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:child_dev_screening/src/questionnaire.dart';
import 'package:child_dev_screening/src/scoring.dart';
import 'package:child_dev_screening/src/storage.dart';

/// A realistic sample screening for a 2.5-year-old with some signs (used for PDF + screenshots).
ScreeningRecord sampleRecord(Questionnaire q, {String id = 'sample', DateTime? at, int extraSigns = 0}) {
  final g = q.groupById('g2')!;
  final answers = <String, Answer>{};
  for (final x in g.allQuestions) {
    if (x.isMulti) {
      answers[x.key] = const Answer.multi([0, 1]);
      continue;
    }
    final typical = x.options.indexWhere((o) => !o.concern && o.points == 0);
    answers[x.key] = Answer.single(typical < 0 ? x.options.length - 1 : typical);
  }
  void concern(String key) {
    final x = g.allQuestions.firstWhere((e) => e.key == key);
    answers[key] = Answer.single(x.options.indexWhere((o) => o.concern));
  }
  for (final k in ['A_worry', 'A_preterm', 'A_vitd', 'A_screen_time', 'B_11', 'B_13', 'C_18', 'C_22', 'D_23', 'E_29', 'E_31', 'A_hearing']) {
    if (g.allQuestions.any((e) => e.key == k)) concern(k);
  }
  final cs = g.allQuestions.where((x) => x.scoredIn == 'autism_signs').toList();
  for (var i = 0; i < extraSigns && i < cs.length; i++) {
    concern(cs[i].key);
  }
  final now = at ?? DateTime(2026, 12, 13, 22, 30);
  final r = ScreeningRecord(
    id: id, createdAt: now, updatedAt: now,
    child: ChildInfo(parentName: 'Muhammad Jawad', childName: 'Ayaan', sex: 'o', dob: DateTime(2024, 5, 20)),
    groupId: 'g2', answers: answers, completed: true,
  );
  r.applyResult(ScoringEngine(q.rules).score(g, answers));
  return r;
}

Questionnaire loadQ() => Questionnaire.parse(File('assets/questionnaire/questionnaire.json').readAsStringSync());
const phoneSize = Size(1080, 2340);

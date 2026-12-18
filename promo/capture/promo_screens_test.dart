// Renders real Grow Awareness screens for the promo video with Flutter's test renderer.
// Copy into app/screenshot_test/ and run:
//   flutter test screenshot_test/promo_screens_test.dart --update-goldens
// Output: app/screenshot_test/promo/<lang>_<name>.png (1080 px wide). Demo data is anonymised.
// ignore_for_file: invalid_use_of_visible_for_testing_member
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:child_dev_screening/main.dart';
import 'package:child_dev_screening/src/app_state.dart';
import 'package:child_dev_screening/src/screens_main.dart';
import 'package:child_dev_screening/src/screens_flow.dart';
import 'package:child_dev_screening/src/storage.dart';
import 'package:child_dev_screening/src/scoring.dart';
import 'package:child_dev_screening/src/learning/catalog.dart';
import 'package:child_dev_screening/src/learning/screens_learn.dart';
import '../test/helpers.dart';
import '../test/sample_data.dart';

ScreeningRecord demo(AppState s, {required String id, required DateTime at, int extra = 0}) {
  final r = sampleRecord(s.questionnaire, id: id, at: at, extraSigns: extra);
  return ScreeningRecord(
    id: r.id, createdAt: r.createdAt, updatedAt: r.updatedAt,
    child: ChildInfo(parentName: 'Sana', childName: 'Ayaan', sex: 'o', dob: DateTime(2024, 5, 20)),
    groupId: r.groupId, answers: r.answers, completed: true,
  )..applyResult(s.engine.score(s.questionnaire.groupById(r.groupId)!, r.answers));
}

/// A calmer demo: typical answers except [keep] concerns.
ScreeningRecord gentle(AppState s, List<String> keep) {
  final base = demo(s, id: 'g', at: DateTime(2026, 12, 15, 17, 10));
  final g = s.questionnaire.groupById(base.groupId)!;
  final answers = <String, Answer>{};
  for (final x in g.allQuestions) {
    if (x.isMulti) {
      answers[x.key] = const Answer.multi([]);
      continue;
    }
    final i = keep.contains(x.key) ? x.options.indexWhere((o) => o.concern) : x.options.indexWhere((o) => !o.concern && o.points == 0);
    answers[x.key] = Answer.single(i < 0 ? x.options.length - 1 : i);
  }
  return ScreeningRecord(id: 'g', createdAt: base.createdAt, updatedAt: base.updatedAt, child: base.child, groupId: base.groupId, answers: answers, completed: true)
    ..applyResult(s.engine.score(g, answers));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadAppFonts);

  Future<AppState> state(String lang) async {
    SharedPreferences.setMockInitialValues({'lang': lang, 'reduceMotion': true, 'onboarded': true});
    final s = await AppState.load();
    await s.repo.save(demo(s, id: 'a', at: DateTime(2026, 6, 10, 10)));
    await s.repo.save(demo(s, id: 'b', at: DateTime(2026, 9, 12, 11), extra: 2));
    await s.repo.save(demo(s, id: 'c', at: DateTime(2026, 12, 13, 18, 30), extra: 4));
    await s.loadCatalog();
    final p = s.learning;
    await p.markOpened('ot-g-hand-play');
    await p.markOpened('st-v-_QLX7Rp2brs');
    await p.savePosition('st-v-_QLX7Rp2brs', 74);
    for (final id in ['bt-g-visual-schedule', 'st-g-choices', 'bt-v-nnI3Lr4S81c', 'ot-g-hand-play']) {
      await p.toggleSaved(id);
    }
    for (final id in ['bt-g-visual-schedule', 'st-g-watch-wait', 'ot-g-movement', 'bt-g-praise', 'st-g-books-songs']) {
      await p.setDone(id, true);
    }
    await p.setAgeGroup('preschool');
    return s;
  }

  ScreeningRecord partial(AppState s, {required int answered}) {
    final base = s.repo.history().first;
    final r = ScreeningRecord(id: 'q', createdAt: base.createdAt, updatedAt: base.updatedAt, child: base.child, groupId: base.groupId, answers: {...base.answers}, completed: false);
    final qs = s.questionnaire.groupById('g2')!.sections[2].questions;
    for (final x in qs.skip(answered)) {
      r.answers.remove(x.key);
    }
    return r;
  }

  Future<void> settle(WidgetTester t) async {
    for (var i = 0; i < 16; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 800)));
    for (var i = 0; i < 8; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  // name -> (builder, tall, action)
  final shots = <String, (Widget Function(AppState), bool, Future<void> Function(WidgetTester)?)>{
    'splash': ((s) => const SplashScreen(), false, null),
    'language': ((s) => const LanguageScreen(firstRun: true), false, null),
    'home': ((s) => const HomeScreen(), false, null),
    'home_tall': ((s) => const HomeScreen(), true, null),
    'child_info': ((s) => const ChildInfoScreen(), false, (t) async {
      await t.enterText(find.byType(TextFormField).at(0), 'Sana');
      await t.enterText(find.byType(TextFormField).at(1), 'Ayaan');
      FocusManager.instance.primaryFocus?.unfocus();
      await t.pump(const Duration(milliseconds: 300));
      final dds = find.byType(DropdownButtonFormField<int>);
      for (final (i, v) in [(0, '5'), (1, '5'), (2, '${DateTime.now().year - 2}')]) {
        await t.tap(dds.at(i));
        await t.pump(const Duration(milliseconds: 500));
        await t.tap(find.text(v).last, warnIfMissed: false);
        await t.pump(const Duration(milliseconds: 500));
      }
    }),
    'questions_a': ((s) => QuestionnaireScreen(record: partial(s, answered: 0)), false, null),
    'questions_b': ((s) => QuestionnaireScreen(record: partial(s, answered: 1)), false, null),
    'result': ((s) => ResultScreen(record: s.repo.history().first), false, null),
    'result_tall': ((s) => ResultScreen(record: s.repo.history().first), true, null),
    'result_green': ((s) => ResultScreen(record: gentle(s, [])), false, null),
    'result_grey': ((s) => ResultScreen(record: gentle(s, ['A_worry', 'C_18'])), false, null),
    'history': ((s) => const HomeScreen(initialTab: 1), false, null),
    'progress': ((s) => ProgressScreen(records: s.repo.byChild().values.first), false, null),
    'settings': ((s) => const HomeScreen(initialTab: 3), false, null),
    'hub': ((s) => const HomeScreen(initialTab: 2), false, null),
    'hub_tall': ((s) => const LearnHubScreen(), true, null),
    'bt': ((s) => const CategoryScreen(categoryId: 'bt'), false, null),
    'bt_tall': ((s) => const CategoryScreen(categoryId: 'bt'), true, null),
    'ot': ((s) => const CategoryScreen(categoryId: 'ot'), false, null),
    'ot_tall': ((s) => const CategoryScreen(categoryId: 'ot'), true, null),
    'st': ((s) => const CategoryScreen(categoryId: 'st'), false, null),
    'st_tall': ((s) => const CategoryScreen(categoryId: 'st'), true, null),
    'videos_ur': ((s) => const BrowseScreen(initial: LessonFilter(audio: {AudioLanguage.ur})), false, null),
    'videos_en': ((s) => const BrowseScreen(initial: LessonFilter(audio: {AudioLanguage.en})), false, null),
    'search': ((s) => const BrowseScreen(), false, null),
    'video_bt': ((s) => const LessonScreen(lessonId: 'bt-v-nnI3Lr4S81c'), false, null),
    'video_st': ((s) => const LessonScreen(lessonId: 'st-v-k9GeAwuu48k'), false, null),
    'video_ot': ((s) => const LessonScreen(lessonId: 'ot-v-syv0qIRY9yE'), false, null),
    'guide_bt': ((s) => const LessonScreen(lessonId: 'bt-g-visual-schedule'), false, null),
    'guide_bt_tall': ((s) => const LessonScreen(lessonId: 'bt-g-visual-schedule'), true, null),
    'guide_ot': ((s) => const LessonScreen(lessonId: 'ot-g-hand-play'), false, null),
    'guide_ot_tall': ((s) => const LessonScreen(lessonId: 'ot-g-hand-play'), true, null),
    'guide_st': ((s) => const LessonScreen(lessonId: 'st-g-choices'), false, null),
    'guide_st_tall': ((s) => const LessonScreen(lessonId: 'st-g-choices'), true, null),
    'saved': ((s) => const SavedScreen(), false, null),
    'my_learning': ((s) => const MyLearningScreen(), false, null),
  };

  for (final lang in const String.fromEnvironment('PROMO_LANGS', defaultValue: 'ur,en').split(',')) {
    for (final e in shots.entries) {
      testWidgets('promo ${e.key} $lang', (t) async {
        final (build, tall, action) = e.value;
        t.view.physicalSize = Size(1080, tall ? 2340 * 3.2 : 2340);
        t.view.devicePixelRatio = 2.75;
        addTearDown(t.view.reset);
        final s = (await t.runAsync(() => state(lang)))!;
        await t.runAsync(() async {
          await t.pumpWidget(GrowCheckApp(state: s, home: build(s)));
          for (final el in find.byType(Image).evaluate()) {
            await precacheImage((el.widget as Image).image, el);
          }
          await Future<void>.delayed(const Duration(milliseconds: 300));
        });
        if (e.key == 'splash') {
          for (var i = 0; i < 10; i++) {
            await t.pump(const Duration(milliseconds: 100));
          }
        } else {
          await settle(t);
        }
        if (action != null) {
          await action(t);
          await settle(t);
        }
        await expectLater(find.byType(GrowCheckApp), matchesGoldenFile('promo/${lang}_${e.key}.png'));
      });
    }
  }
}

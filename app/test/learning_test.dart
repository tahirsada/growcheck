import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:child_dev_screening/main.dart';
import 'package:child_dev_screening/l10n/gen/app_localizations.dart';
import 'package:child_dev_screening/src/app_state.dart';
import 'package:child_dev_screening/src/learning/catalog.dart';
import 'package:child_dev_screening/src/learning/progress.dart';
import 'package:child_dev_screening/src/learning/screens_learn.dart';
import 'package:child_dev_screening/src/learning/services.dart';
import 'package:child_dev_screening/src/screens_main.dart';

/// Grow Together: catalog integrity, filters, local progress and the learning screens.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final raw = File('assets/learning/catalog.json').readAsStringSync();
  final catalog = LearningCatalog.parse(raw);

  Future<AppState> load(WidgetTester t, [Map<String, Object> prefs = const {}]) async {
    final s = (await t.runAsync(() async {
      SharedPreferences.setMockInitialValues({'lang': 'en', 'reduceMotion': true, ...prefs});
      final s = await AppState.load();
      await s.loadCatalog();
      return s;
    }))!;
    return s;
  }

  Future<void> wait(WidgetTester t, [int ms = 800]) async {
    for (var i = 0; i < ms ~/ 100; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> show(WidgetTester t, AppState s, Widget home) async {
    t.view.physicalSize = const Size(1080, 2340);
    t.view.devicePixelRatio = 2.75;
    addTearDown(t.view.reset);
    await t.pumpWidget(GrowCheckApp(state: s, home: home));
    await wait(t);
  }

  Future<void> reveal(WidgetTester t, Finder f, [double delta = 250]) async {
    await t.scrollUntilVisible(f, delta, scrollable: find.byType(Scrollable).first);
    await t.ensureVisible(f);
    await t.pump(const Duration(milliseconds: 100));
  }

  Future<void> expectCount(WidgetTester t, int n) async {
    final f = find.byKey(const Key('result_count'));
    await reveal(t, f);
    expect((t.widget<Text>(f)).data, '$n lessons');
  }

  setUp(() {
    LearnServices.isOnline = () async => true;
    LearnServices.openExternal = (_) async => true;
    LearnServices.playerBuilder = (context, {required videoId, required startSeconds, required onPosition, required onEnded, required onProblem}) =>
        Container(key: Key('fake_player_$videoId@$startSeconds'), color: Colors.black);
  });

  group('catalog', () {
    test('ids are unique and every reference resolves', () {
      final ids = catalog.lessons.map((l) => l.id).toList();
      expect(ids.toSet().length, ids.length);
      final topics = catalog.topics.map((t) => t.id).toSet();
      final cats = catalog.categories.map((c) => c.id).toSet();
      final concerns = catalog.concerns.map((c) => c.id).toSet();
      for (final l in catalog.lessons) {
        expect(topics, contains(l.topic), reason: l.id);
        expect(cats, contains(l.category), reason: l.id);
        expect(catalog.topic(l.topic)!.category, l.category, reason: l.id);
        expect(l.ages, isNotEmpty, reason: l.id);
        expect(l.ages.every(ageIds.contains), isTrue, reason: l.id);
        expect(l.concerns.every(concerns.contains), isTrue, reason: l.id);
        for (final r in l.related) {
          expect(catalog.lesson(r), isNotNull, reason: '${l.id} -> $r');
        }
        expect(l.sources, isNotEmpty, reason: l.id);
        for (final src in l.sources) {
          expect(src.url, startsWith('https://'), reason: l.id);
        }
        expect(l.reviewStatus, 'pending_clinical_review', reason: 'nothing is marked clinically approved');
      }
      for (final c in catalog.concerns) {
        expect(c.topics.every(topics.contains), isTrue, reason: c.id);
      }
    });

    test('every lesson has English and Urdu text', () {
      for (final l in catalog.lessons) {
        for (final x in [l.title, l.summary]) {
          expect(x.en.trim(), isNotEmpty, reason: l.id);
          expect(x.ur.trim(), isNotEmpty, reason: l.id);
          expect(RegExp(r'[\u0600-\u06FF]').hasMatch(x.ur), isTrue, reason: '${l.id} Urdu text is in Urdu script');
        }
        final g = l.guide;
        if (g != null) {
          for (final list in [g.objectives, g.need, g.steps, g.observe, g.adapt, g.seekHelp]) {
            expect(list.en, isNotEmpty, reason: l.id);
            expect(list.ur.length, list.en.length, reason: l.id);
          }
          expect(l.safety, isNotNull, reason: '${l.id} has a safety note');
        }
      }
    });

    test('videos use official YouTube watch links with valid ids and attribution', () {
      final videos = catalog.lessons.where((l) => l.isVideo).toList();
      expect(videos.length, greaterThanOrEqualTo(30));
      for (final l in videos) {
        final v = l.video!;
        expect(v.provider, 'youtube');
        expect(RegExp(r'^[A-Za-z0-9_-]{11}$').hasMatch(v.id), isTrue, reason: l.id);
        expect(v.url, 'https://www.youtube.com/watch?v=${v.id}');
        expect(v.originalTitle, isNotEmpty);
        expect(v.channel, isNotEmpty);
        expect(v.organization, isNotEmpty);
      }
      expect(videos.map((l) => l.video!.id).toSet().length, videos.length, reason: 'no duplicate videos');
    });

    test('each area has guides and videos; Urdu videos exist for behaviour and communication', () {
      for (final c in catalog.categories) {
        final all = catalog.inCategory(c.id);
        expect(all.where((l) => l.isVideo), isNotEmpty, reason: c.id);
        expect(all.where((l) => !l.isVideo).length, greaterThanOrEqualTo(5), reason: c.id);
      }
      for (final c in ['bt', 'st']) {
        expect(catalog.inCategory(c).where((l) => l.video?.audio == AudioLanguage.ur), isNotEmpty, reason: c);
      }
    });

    test('content never promises cures and only mentions punishment to advise against it', () {
      final text = raw.toLowerCase();
      for (final w in ['cure', 'guaranteed', 'ilaj', 'recover from autism', 'force eye contact']) {
        expect(text.contains(w), isFalse, reason: w);
      }
      for (final m in RegExp('punish|smack|time-out').allMatches(text)) {
        final before = text.substring((m.start - 40).clamp(0, m.start), m.start);
        expect(RegExp('avoid|instead of|never|not ').hasMatch(before), isTrue, reason: before);
      }
    });

    test('a newer schema is refused rather than misread', () {
      final j = jsonDecode(raw) as Map<String, dynamic>..['schemaVersion'] = 99;
      expect(() => LearningCatalog.parse(jsonEncode(j)), throwsFormatException);
    });
  });

  group('filters and search', () {
    test('by area, type, audio, age and concern', () {
      expect(catalog.filter(const LessonFilter(categories: {'ot'})).every((l) => l.category == 'ot'), isTrue);
      expect(catalog.filter(const LessonFilter(type: LessonType.guide)).length, 17);
      final ur = catalog.filter(const LessonFilter(audio: {AudioLanguage.ur}));
      expect(ur, isNotEmpty);
      expect(ur.every((l) => l.video?.audio == AudioLanguage.ur), isTrue);
      expect(catalog.filter(const LessonFilter(ages: {'school'})).every((l) => l.ages.contains('school')), isTrue);
      expect(catalog.filter(const LessonFilter(concerns: {'sensory'})).every((l) => l.concerns.contains('sensory')), isTrue);
      expect(catalog.filter(const LessonFilter()).length, catalog.lessons.length);
    });

    test('search matches English, Urdu, organisations and skills', () {
      expect(catalog.filter(const LessonFilter(query: 'hanen')).map((l) => l.category).toSet(), {'st'});
      expect(catalog.filter(const LessonFilter(query: 'play dough')).map((l) => l.id), contains('ot-v-bguxGo9lZ6o'));
      expect(catalog.filter(const LessonFilter(query: 'تصویری')), isNotEmpty);
      expect(catalog.filter(const LessonFilter(query: 'zzzz-nothing')), isEmpty);
    });

    test('saved only uses the saved set', () {
      expect(catalog.filter(const LessonFilter(savedOnly: true), saved: {'st-g-choices'}).single.id, 'st-g-choices');
    });
  });

  testWidgets('neighbouring age groups read as one range', (t) async {
    final s = await load(t);
    await show(t, s, const SizedBox());
    final l = AppLocalizations.of(t.element(find.byType(SizedBox)));
    expect(agesLabel(l, ['toddler', 'preschool']), '1–5 years');
    expect(agesLabel(l, ['preschool', 'school']), '3–7+ years');
    expect(agesLabel(l, ['toddler', 'school']), '1–3 years · 5–7+ years');
    expect(agesLabel(l, ['toddler', 'preschool', 'school']), 'All ages');
  });

  group('progress store', () {
    test('saved, done, recent and positions stay on the device', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      var changes = 0;
      final p = LearningProgress(prefs, () => changes++);
      await p.toggleSaved('a');
      await p.toggleSaved('b');
      expect(p.savedOrdered, ['b', 'a']);
      await p.toggleSaved('a');
      expect(p.saved, {'b'});
      await p.setDone('x', true);
      expect(p.isDone('x'), isTrue);
      await p.setDone('x', false);
      expect(p.isDone('x'), isFalse);
      for (var i = 0; i < 20; i++) {
        await p.markOpened('l$i');
      }
      await p.markOpened('l3');
      expect(p.recent.first, 'l3');
      expect(p.recent.length, LearningProgress.recentLimit);
      await p.savePosition('l3', 42);
      expect(p.position('l3'), 42);
      expect(p.inProgress, ['l3']);
      await p.setDone('l3', true);
      expect(p.inProgress, isEmpty);
      expect(p.textLanguage('ur'), 'ur');
      expect(p.textLanguage('ar'), 'en');
      await p.setAgeGroup('preschool');
      expect(p.ageGroup, 'preschool');
      expect(changes, greaterThan(0));
      await p.clear();
      expect(p.saved, isEmpty);
      expect(p.recent, isEmpty);
      expect(p.position('l3'), 0);
      expect(p.ageGroup, isNull);
    });

    test('a corrupt position record does not crash', () async {
      SharedPreferences.setMockInitialValues({'learn.pos': 'not json'});
      final p = LearningProgress(await SharedPreferences.getInstance(), () {});
      expect(p.position('x'), 0);
    });
  });

  group('screens', () {
    testWidgets('Learn tab shows the hub, the three areas and the credits', (t) async {
      final s = await load(t);
      await show(t, s, const HomeScreen(initialTab: 2));
      expect(find.text('Grow Together'), findsWidgets);
      for (final c in ['bt', 'ot', 'st']) {
        await t.scrollUntilVisible(find.byKey(Key('cat_$c')), 300, scrollable: find.byType(Scrollable).last);
      }
      await t.scrollUntilVisible(find.byKey(const Key('credits')), 400, scrollable: find.byType(Scrollable).last);
      expect(find.text('App is Created By: Muhammad Jawad (ECE Specialist/ Educationalist)'), findsOneWidget);
    });

    testWidgets('home card opens Grow Together', (t) async {
      final s = await load(t);
      await show(t, s, const HomeScreen());
      await reveal(t, find.byKey(const Key('home_grow_together')));
      await t.tap(find.byKey(const Key('home_grow_together')));
      await wait(t);
      expect(find.byType(LearnHubScreen), findsOneWidget);
      expect(find.text('Therapy & learning for parents'), findsWidgets);
    });

    testWidgets('area -> guide: sections, save and mark as done', (t) async {
      final s = await load(t);
      await show(t, s, const LearnHubScreen());
      await reveal(t, find.byKey(const Key('cat_ot')));
      await t.tap(find.byKey(const Key('cat_ot')));
      await wait(t);
      expect(find.byType(CategoryScreen), findsOneWidget);
      await t.tap(find.byKey(const Key('catfilter_guide')));
      await wait(t);
      expect(find.byKey(const Key('lesson_ot-v-bguxGo9lZ6o')), findsNothing);
      await reveal(t, find.byKey(const Key('lesson_ot-g-hand-play')));
      await t.tap(find.byKey(const Key('lesson_ot-g-hand-play')));
      await wait(t);
      expect(find.byType(LessonScreen), findsOneWidget);
      expect(find.byKey(const Key('section_steps'), skipOffstage: false), findsOneWidget);
      expect(find.text('Not yet reviewed by a clinician'), findsOneWidget);
      expect(s.learning.recent.first, 'ot-g-hand-play');
      await t.tap(find.byKey(const Key('lesson_save')));
      await t.tap(find.byKey(const Key('mark_done')));
      await wait(t, 300);
      expect(s.learning.isSaved('ot-g-hand-play'), isTrue);
      expect(s.learning.isDone('ot-g-hand-play'), isTrue);
    });

    testWidgets('video: nothing loads before play; offline message, then retry plays from the saved position', (t) async {
      final s = await load(t);
      await t.runAsync(() => s.learning.savePosition('st-v-_QLX7Rp2brs', 30));
      var online = false;
      LearnServices.isOnline = () async => online;
      await show(t, s, const LessonScreen(lessonId: 'st-v-_QLX7Rp2brs'));
      expect(find.byKey(const Key('fake_player__QLX7Rp2brs@30')), findsNothing);
      expect(find.text('Resume at 0:30'), findsOneWidget);
      await t.tap(find.byKey(const Key('video_play')));
      await wait(t, 300);
      expect(find.byKey(const Key('video_offline')), findsOneWidget);
      online = true;
      await t.tap(find.byKey(const Key('video_retry')));
      await wait(t, 300);
      expect(find.byKey(const Key('fake_player__QLX7Rp2brs@30')), findsOneWidget);
    });

    testWidgets('video that cannot be embedded falls back to Open in YouTube', (t) async {
      final s = await load(t);
      LearnServices.playerBuilder = (context, {required videoId, required startSeconds, required onPosition, required onEnded, required onProblem}) {
        WidgetsBinding.instance.addPostFrameCallback((_) => onProblem(PlayerProblem.notEmbeddable));
        return const SizedBox();
      };
      Uri? opened;
      LearnServices.openExternal = (u) async {
        opened = u;
        return true;
      };
      await show(t, s, const LessonScreen(lessonId: 'bt-v-nnI3Lr4S81c'));
      await t.tap(find.byKey(const Key('video_play')));
      await wait(t, 300);
      expect(find.byKey(const Key('video_problem')), findsOneWidget);
      await t.tap(find.byKey(const Key('open_youtube')));
      await wait(t, 200);
      expect(opened.toString(), 'https://www.youtube.com/watch?v=nnI3Lr4S81c');
    });

    testWidgets('playing to the end marks the video done', (t) async {
      final s = await load(t);
      LearnServices.playerBuilder = (context, {required videoId, required startSeconds, required onPosition, required onEnded, required onProblem}) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          onPosition(12);
          onEnded();
        });
        return const SizedBox();
      };
      await show(t, s, const LessonScreen(lessonId: 'ot-v-syv0qIRY9yE'));
      await t.tap(find.byKey(const Key('video_play')));
      await wait(t, 300);
      expect(s.learning.isDone('ot-v-syv0qIRY9yE'), isTrue);
      expect(s.learning.position('ot-v-syv0qIRY9yE'), 0);
    });

    testWidgets('search and filters narrow results; clearing restores them', (t) async {
      final s = await load(t);
      await show(t, s, const BrowseScreen());
      await t.enterText(find.byKey(const Key('search_field')), 'hanen');
      await wait(t, 200);
      await expectCount(t, 4);
      await reveal(t, find.byKey(const Key('search_field')), -250);
      await t.enterText(find.byKey(const Key('search_field')), 'qqqqq');
      await wait(t, 200);
      await reveal(t, find.text('No lessons found'));
      await reveal(t, find.byKey(const Key('clear_filters')));
      await t.tap(find.byKey(const Key('clear_filters')));
      await wait(t, 200);
      await expectCount(t, catalog.lessons.length);
      await reveal(t, find.byKey(const Key('f_audio_ur')), -250);
      await t.tap(find.byKey(const Key('f_audio_ur')));
      await wait(t, 200);
      final n = catalog.filter(const LessonFilter(audio: {AudioLanguage.ur})).length;
      await expectCount(t, n);
    });

    testWidgets('concern tile opens a filtered list', (t) async {
      final s = await load(t);
      await show(t, s, const LearnHubScreen());
      await reveal(t, find.byKey(const Key('concern_sensory')));
      await t.tap(find.byKey(const Key('concern_sensory')));
      await wait(t);
      final n = catalog.filter(const LessonFilter(concerns: {'sensory'})).length;
      await expectCount(t, n);
    });

    testWidgets('saved and progress screens, including empty states', (t) async {
      final s = await load(t);
      await show(t, s, const SavedScreen());
      expect(find.text('Nothing saved yet'), findsOneWidget);
      await t.runAsync(() async {
        await s.learning.toggleSaved('bt-g-praise');
        await s.learning.setDone('bt-g-praise', true);
      });
      await wait(t, 200);
      expect(find.byKey(const Key('lesson_bt-g-praise')), findsOneWidget);
      await show(t, s, const MyLearningScreen());
      expect(find.text('1 of ${catalog.inCategory('bt').length} done'), findsOneWidget);
    });

    testWidgets('Urdu interface is right-to-left with Urdu lesson text; lesson text can switch to English', (t) async {
      final s = await load(t, {'lang': 'ur'});
      await show(t, s, const LessonScreen(lessonId: 'bt-g-visual-schedule'));
      final title = catalog.lesson('bt-g-visual-schedule')!.title;
      expect(find.text(title.ur), findsOneWidget);
      expect(Directionality.of(t.element(find.text(title.ur))), TextDirection.rtl);
      await t.runAsync(() => s.learning.setTextLanguage('en'));
      await wait(t, 200);
      expect(find.text(title.en), findsOneWidget);
      expect(Directionality.of(t.element(find.text(title.en))), TextDirection.ltr);
    });

    testWidgets('Arabic interface shows English lesson text by default, laid out left-to-right', (t) async {
      final s = await load(t, {'lang': 'ar'});
      await t.runAsync(() => s.loadTranslations('ar'));
      await show(t, s, const LessonScreen(lessonId: 'st-g-choices'));
      final title = catalog.lesson('st-g-choices')!.title.en;
      expect(find.text(title), findsOneWidget);
      expect(Directionality.of(t.element(find.text(title))), TextDirection.ltr);
      // Headings inside the lesson text follow the lesson language, so they never fall into a font without their script.
      await reveal(t, find.text('Safety'));
      expect(find.text('Safety'), findsOneWidget);
    });

    testWidgets('large text does not overflow the hub, area or lesson screens', (t) async {
      final s = await load(t, {'textScale': 1.6});
      for (final w in [const LearnHubScreen(), const CategoryScreen(categoryId: 'st'), const LessonScreen(lessonId: 'st-v-r3m8_YmTDDM'), const BrowseScreen()]) {
        await show(t, s, w);
        expect(t.takeException(), isNull);
      }
    });

    testWidgets('lesson buttons have labels for screen readers', (t) async {
      final s = await load(t);
      final h = t.ensureSemantics();
      await show(t, s, const LessonScreen(lessonId: 'st-v-r3m8_YmTDDM'));
      expect(find.bySemanticsLabel(RegExp('Play video')), findsOneWidget);
      expect(find.byTooltip('Save'), findsOneWidget);
      await expectLater(t, meetsGuideline(androidTapTargetGuideline));
      h.dispose();
    });
  });
}

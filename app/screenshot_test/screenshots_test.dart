// ignore_for_file: invalid_use_of_visible_for_testing_member
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:child_dev_screening/main.dart';
import 'package:child_dev_screening/src/app_state.dart';
import 'package:child_dev_screening/src/screens_main.dart';
import 'package:child_dev_screening/src/screens_flow.dart';
import 'package:child_dev_screening/src/learning/catalog.dart';
import 'package:child_dev_screening/src/learning/screens_learn.dart';
import 'package:child_dev_screening/src/learning/services.dart';
import '../test/helpers.dart';
import '../test/sample_data.dart';

/// Renders key screens to PNG (run: flutter test --update-goldens screenshot_test/).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadAppFonts);

  Future<AppState> state(String lang, {bool still = false}) async {
    SharedPreferences.setMockInitialValues({'lang': lang, 'reduceMotion': still});
    final s = await AppState.load();
    final q = s.questionnaire;
    await s.repo.save(sampleRecord(q, id: 'a', at: DateTime(2026, 6, 10, 10), extraSigns: 0));
    await s.repo.save(sampleRecord(q, id: 'b', at: DateTime(2026, 9, 12, 11), extraSigns: 2));
    await s.repo.save(sampleRecord(q, id: 'c', at: DateTime(2026, 12, 13, 22, 30), extraSigns: 4));
    // Grow Together: a little local progress so the hub and progress screens are not empty.
    await s.loadCatalog();
    final p = s.learning;
    await p.markOpened('ot-g-hand-play');
    await p.markOpened('st-v-_QLX7Rp2brs');
    await p.savePosition('st-v-_QLX7Rp2brs', 74);
    for (final id in ['bt-g-visual-schedule', 'st-g-choices', 'bt-v-nnI3Lr4S81c', 'ot-g-hand-play']) {
      await p.toggleSaved(id);
    }
    for (final id in ['bt-g-visual-schedule', 'st-g-watch-wait', 'ot-g-movement']) {
      await p.setDone(id, true);
    }
    await p.setAgeGroup('preschool');
    return s;
  }

  final screens = <String, Widget Function(AppState)>{
    '1_splash': (s) => const SplashScreen(),
    '2_language': (s) => const LanguageScreen(firstRun: true),
    '2b_onboarding_1': (s) => const OnboardingScreen(),
    '2c_onboarding_2': (s) => const OnboardingScreen(initialPage: 1),
    '2d_onboarding_3': (s) => const OnboardingScreen(initialPage: 2),
    '3_home': (s) => const HomeScreen(),
    '4_questions': (s) {
      final r = sampleRecord(s.questionnaire, id: 'q');
      r.completed = false;
      for (final x in s.questionnaire.groupById('g2')!.sections[2].questions.skip(2)) {
        r.answers.remove(x.key);
      }
      return QuestionnaireScreen(record: r);
    },
    '5_result': (s) => ResultScreen(record: s.repo.history().first),
    '6_history': (s) => const HomeScreen(initialTab: 1),
    '7_about': (s) => const AboutScreen(),
    '7_about_credits': (s) => const AboutScreen(),
    '8_child_info': (s) => const ChildInfoScreen(),
    '9_settings': (s) => const HomeScreen(initialTab: 3),
    '11_learn_tab': (s) => const HomeScreen(initialTab: 2),
    '10_progress': (s) => ProgressScreen(records: s.repo.byChild().values.first),
    '12_gt_hub': (s) => const HomeScreen(initialTab: 2),
    '13_gt_bt': (s) => const CategoryScreen(categoryId: 'bt'),
    '13_gt_ot': (s) => const CategoryScreen(categoryId: 'ot'),
    '13_gt_st': (s) => const CategoryScreen(categoryId: 'st'),
    '14_gt_urdu_videos': (s) => const BrowseScreen(initial: LessonFilter(audio: {AudioLanguage.ur})),
    '14_gt_english_videos': (s) => const BrowseScreen(initial: LessonFilter(audio: {AudioLanguage.en}, categories: {'st'})),
    '15_gt_video': (s) => const LessonScreen(lessonId: 'bt-v-nnI3Lr4S81c'),
    '15_gt_video_about': (s) => const LessonScreen(lessonId: 'st-v-_QLX7Rp2brs'),
    '16_gt_guide': (s) => const LessonScreen(lessonId: 'bt-g-visual-schedule'),
    '16_gt_guide_steps': (s) => const LessonScreen(lessonId: 'ot-g-hand-play'),
    '17_gt_saved': (s) => const SavedScreen(),
    '17_gt_my_learning': (s) => const MyLearningScreen(),
    '18_gt_offline': (s) => const LessonScreen(lessonId: 'st-v-k9GeAwuu48k'),
    '19_gt_search': (s) => const BrowseScreen(focusSearch: false),
  };

  // --dart-define=SHOT_DEVICE=tablet renders at 13" iPad size into goldens/tablet/.
  const tablet = String.fromEnvironment('SHOT_DEVICE') == 'tablet';

  for (final lang in const String.fromEnvironment('SHOT_LANGS', defaultValue: 'en,ur').split(',')) {
    for (final e in screens.entries) {
      testWidgets('screenshot ${e.key} $lang', (tester) async {
        tester.view.physicalSize = tablet ? const Size(2064, 2752) : phoneSize;
        tester.view.devicePixelRatio = tablet ? 2.0 : 2.75;
        addTearDown(tester.view.reset);
        final s = (await tester.runAsync(() => state(lang, still: e.key == '1_splash')))!;
        await tester.runAsync(() async {
          await tester.pumpWidget(GrowCheckApp(state: s, home: e.value(s)));
          for (final el in find.byType(Image).evaluate()) {
            final img = el.widget as Image;
            await precacheImage(img.image, el);
          }
          await Future<void>.delayed(const Duration(milliseconds: 300));
        });
        // Step frame by frame so entrance animations finish. The splash leaves at 1.3 s,
        // so it is captured once its name has faded in, just before that.
        final splash = e.key == '1_splash';
        for (var i = 0; i < (splash ? 10 : 16); i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        if (!splash) {
          // Some entrance delays were scheduled during the real-time wait above; let them fire too.
          await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 800)));
          for (var i = 0; i < 8; i++) {
            await tester.pump(const Duration(milliseconds: 100));
          }
        }
        if (e.key == '18_gt_offline') {
          LearnServices.isOnline = () async => false;
          await tester.tap(find.byKey(const Key('video_play')));
          for (var i = 0; i < 6; i++) {
            await tester.pump(const Duration(milliseconds: 100));
          }
        }
        if (e.key == '16_gt_guide_steps') {
          await tester.scrollUntilVisible(find.byKey(const Key('section_steps')), 300, scrollable: find.byType(Scrollable).first);
          await tester.pump(const Duration(milliseconds: 200));
        }
        if (e.key == '15_gt_video_about') {
          await tester.scrollUntilVisible(find.byKey(const Key('about_video')), 300, scrollable: find.byType(Scrollable).first);
          await tester.pump(const Duration(milliseconds: 200));
        }
        if (e.key.endsWith('_credits')) {
          // Scroll to the very bottom so the credits footer is visible.
          await tester.scrollUntilVisible(find.byKey(const Key('credits')), 300, scrollable: find.byType(Scrollable).first);
          for (var i = 0; i < 4; i++) {
            final st = tester.state<ScrollableState>(find.byType(Scrollable).first);
            st.position.jumpTo(st.position.maxScrollExtent);
            await tester.pump(const Duration(milliseconds: 200));
          }
          expect(find.text('App is Created By: Muhammad Jawad (ECE Specialist/ Educationalist)'), findsOneWidget);
        }
        await expectLater(find.byType(GrowCheckApp), matchesGoldenFile('goldens/${tablet ? 'tablet/' : ''}${lang}_${e.key}.png'));
      });
    }
  }
}

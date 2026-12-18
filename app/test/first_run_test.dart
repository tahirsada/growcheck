import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:child_dev_screening/main.dart';
import 'package:child_dev_screening/src/app_state.dart';
import 'package:child_dev_screening/src/screens_main.dart';

/// First-run flow: language, then onboarding once, then home.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<AppState> load(Map<String, Object> prefs) async {
    SharedPreferences.setMockInitialValues(prefs);
    return AppState.load();
  }

  // Steps time forward without pumpAndSettle (illustrations float continuously).
  Future<void> wait(WidgetTester t, [int ms = 1600]) async {
    for (var i = 0; i < ms ~/ 100; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('new install: language, onboarding, then home; onboarding is not shown again', (t) async {
    final s = (await t.runAsync(() => load({})))!;
    await t.pumpWidget(GrowCheckApp(state: s));
    await wait(t);
    expect(find.byType(LanguageScreen), findsOneWidget);

    await t.tap(find.text('Continue'));
    await wait(t);
    expect(find.byType(OnboardingScreen), findsOneWidget);
    expect(s.needsOnboarding, isTrue);

    await t.tap(find.text('Skip'));
    await wait(t);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(s.needsOnboarding, isFalse);
    expect(s.hasChosenLanguage, isTrue);
  });

  testWidgets('existing install (language chosen before onboarding existed) goes straight home', (t) async {
    final s = (await t.runAsync(() => load({'lang': 'ur'})))!;
    await t.pumpWidget(GrowCheckApp(state: s));
    await wait(t);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byType(OnboardingScreen), findsNothing);
    await wait(t, 4000); // let one-shot timers (entrance animations, snackbars) finish
  });

  testWidgets('choosing a language applies it at once, including direction', (t) async {
    final s = (await t.runAsync(() => load({})))!;
    await t.pumpWidget(GrowCheckApp(state: s, home: const LanguageScreen(firstRun: true)));
    await wait(t, 600);
    await t.tap(find.text('العربية'));
    // Translations load from the asset bundle, which needs real async time.
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    await wait(t, 600);
    expect(s.languageCode, 'ar');
    final dir = Directionality.of(t.element(find.byType(LanguageList)));
    expect(dir, TextDirection.rtl);
  });
}

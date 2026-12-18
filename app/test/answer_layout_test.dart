import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:child_dev_screening/main.dart';
import 'package:child_dev_screening/src/app_state.dart';
import 'package:child_dev_screening/src/questionnaire.dart';
import 'package:child_dev_screening/src/screens_flow.dart';

/// Answer buttons sit side by side only when the labels fit; otherwise they stack.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Question question(List<String> labels) => Question(
    id: 'q',
    key: 'q',
    text: 'How often does your child engage socially with caregivers?',
    type: 'single_choice',
    scoredIn: 'none',
    number: 41,
    options: [for (final l in labels) AnswerOption(l, 0, false)],
    redFlag: false,
    milestone: false,
  );

  Future<void> show(WidgetTester t, List<String> labels, {double textScale = 1}) async {
    t.view.physicalSize = const Size(360 * 3, 800 * 3);
    t.view.devicePixelRatio = 3;
    addTearDown(t.view.reset);
    SharedPreferences.setMockInitialValues({'lang': 'en', 'textScale': textScale});
    final s = (await t.runAsync(AppState.load))!;
    await t.pumpWidget(
      GrowCheckApp(
        state: s,
        home: Scaffold(
          body: SingleChildScrollView(
            child: QuestionCard(q: question(labels), answer: null, tr: ContentTranslator.identity, showError: false, onAnswer: (_) {}),
          ),
        ),
      ),
    );
    await t.pump();
  }

  bool sideBySide(WidgetTester t, String a, String b) => (t.getTopLeft(find.text(a)).dy - t.getTopLeft(find.text(b)).dy).abs() < 4;

  testWidgets('Yes / No sit side by side', (t) async {
    await show(t, ['Yes', 'No']);
    expect(sideBySide(t, 'Yes', 'No'), isTrue);
  });

  testWidgets('three options stack, so words never break', (t) async {
    await show(t, ['Never', 'Sometimes', 'Often / Always']);
    expect(sideBySide(t, 'Never', 'Sometimes'), isFalse);
    expect(sideBySide(t, 'Sometimes', 'Often / Always'), isFalse);
  });

  testWidgets('two options stack when large text no longer fits', (t) async {
    await show(t, ['Sometimes', 'Often / Always'], textScale: 1.6);
    expect(sideBySide(t, 'Sometimes', 'Often / Always'), isFalse);
  });
}

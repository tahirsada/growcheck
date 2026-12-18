// Writes an anonymised (Sana / Ayaan) report PDF for the promo video.
// Copy into app/screenshot_test/ and run: flutter test screenshot_test/promo_pdf_test.dart
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:child_dev_screening/l10n/gen/app_localizations.dart';
import 'package:child_dev_screening/src/app_state.dart';
import 'package:child_dev_screening/src/questionnaire.dart';
import 'package:child_dev_screening/src/report_pdf.dart';
import 'package:child_dev_screening/src/scoring.dart';
import 'package:child_dev_screening/src/storage.dart';
import '../test/helpers.dart';
import '../test/sample_data.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadAppFonts);
  testWidgets('promo pdf ur', (tester) async {
    final q = loadQ();
    final r = sampleRecord(q);
    final g = q.groupById(r.groupId)!;
    final rec = ScreeningRecord(id: r.id, createdAt: r.createdAt, updatedAt: r.updatedAt,
        child: ChildInfo(parentName: 'Sana', childName: 'Ayaan', sex: 'o', dob: DateTime(2024, 5, 20)),
        groupId: r.groupId, answers: r.answers, completed: true);
    final res = ScoringEngine(q.rules).score(g, rec.answers);
    final tr = ContentTranslator((jsonDecode(File('assets/questionnaire/i18n/ur.json').readAsStringSync()) as Map).cast<String, String>());
    final bytes = await tester.runAsync(() => ReportBuilder(l: lookupAppLocalizations(const Locale('ur')), lang: languageFor('ur'), tr: tr, q: q)
        .build(record: rec, group: g, result: res));
    File('screenshot_test/promo/report_ur.pdf').writeAsBytesSync(bytes!);
  });
}

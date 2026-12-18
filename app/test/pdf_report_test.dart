import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:child_dev_screening/l10n/gen/app_localizations.dart';
import 'package:child_dev_screening/src/app_state.dart';
import 'package:child_dev_screening/src/questionnaire.dart';
import 'package:child_dev_screening/src/report_pdf.dart';
import 'package:child_dev_screening/src/scoring.dart';
import 'helpers.dart';
import 'sample_data.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadAppFonts);

  for (final code in ['en', 'ur']) {
    testWidgets('PDF report is generated in $code', (tester) async {
      final q = loadQ();
      final rec = sampleRecord(q);
      final g = q.groupById(rec.groupId)!;
      final res = ScoringEngine(q.rules).score(g, rec.answers);
      final tr = code == 'en'
          ? ContentTranslator.identity
          : ContentTranslator((jsonDecode(File('assets/questionnaire/i18n/$code.json').readAsStringSync()) as Map).cast<String, String>());
      final bytes = await tester.runAsync(() => ReportBuilder(l: lookupAppLocalizations(Locale(code)), lang: languageFor(code), tr: tr, q: q)
          .build(record: rec, group: g, result: res));
      expect(bytes, isNotNull);
      expect(String.fromCharCodes(bytes!.sublist(0, 5)), '%PDF-');
      expect(bytes.length, greaterThan(20000));
      final dir = Directory('../sample-reports')..createSync(recursive: true);
      File('${dir.path}/GrowAwareness_sample_report_$code.pdf').writeAsBytesSync(bytes);
    });
  }
}

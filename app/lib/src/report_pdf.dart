import 'dart:ui' as ui;
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../l10n/gen/app_localizations.dart';
import 'app_state.dart';
import 'questionnaire.dart';
import 'scoring.dart';
import 'storage.dart';
import 'zones.dart';

/// Builds the branded PDF report. English uses vector text; other languages are typeset with
/// Flutter's text engine (full Arabic-script / Nastaliq / Devanagari shaping) and embedded as
/// high-resolution images, so Urdu and other scripts never render as boxes.
class ReportBuilder {
  final AppLocalizations l;
  final AppLanguage lang;
  final ContentTranslator tr;
  final Questionnaire q;
  ReportBuilder({required this.l, required this.lang, required this.tr, required this.q});

  static const double pageWidth = 595.28 - 72; // A4 minus margins
  static const double scale = 2.6;
  late pw.Font _latin, _latinBold;

  bool get _vector => lang.code == 'en';

  Future<pw.Widget> t(String text, {double size = 10, bool bold = false, PdfColor color = PdfColors.black, double? width, bool center = false}) async {
    width ??= pageWidth;
    if (_vector) {
      return pw.Text(text,
          textAlign: center ? pw.TextAlign.center : pw.TextAlign.left,
          style: pw.TextStyle(font: bold ? _latinBold : _latin, fontSize: size, color: color, lineSpacing: 2));
    }
    final style = ui.ParagraphStyle(
      textDirection: lang.rtl ? ui.TextDirection.rtl : ui.TextDirection.ltr,
      textAlign: center ? ui.TextAlign.center : ui.TextAlign.start,
      fontFamily: lang.font,
      fontSize: size * scale,
      fontWeight: bold ? ui.FontWeight.w700 : ui.FontWeight.w400,
      height: lang.lineHeight,
      textHeightBehavior: const ui.TextHeightBehavior(leadingDistribution: ui.TextLeadingDistribution.even),
    );
    final b = ui.ParagraphBuilder(style)
      ..pushStyle(ui.TextStyle(
          color: ui.Color.fromARGB(255, (color.red * 255).round(), (color.green * 255).round(), (color.blue * 255).round()),
          fontFamily: lang.font,
          fontFamilyFallback: const ['NotoSans'],
          fontSize: size * scale,
          fontWeight: bold ? ui.FontWeight.w700 : ui.FontWeight.w400,
          height: lang.lineHeight,
          leadingDistribution: ui.TextLeadingDistribution.even))
      ..addText(text);
    final para = b.build()..layout(ui.ParagraphConstraints(width: width * scale));
    final w = width * scale;
    final pad = (lang.tallScript ? 6 : 3) * scale;
    final h = para.height.ceilToDouble() + 2 * pad;
    final rec = ui.PictureRecorder();
    ui.Canvas(rec).drawParagraph(para, ui.Offset(0, pad));
    final img = await rec.endRecording().toImage(w.ceil(), h.ceil());
    final bytes = (await img.toByteData(format: ui.ImageByteFormat.png))!.buffer.asUint8List();
    return pw.Image(pw.MemoryImage(bytes), width: width, height: h / scale);
  }

  PdfColor _pc(int argb) => PdfColor.fromInt(argb);

  Future<Uint8List> build({required ScreeningRecord record, required AgeGroup group, required ScreeningResult result}) async {
    _latin = pw.Font.ttf(await rootBundle.load('assets/fonts/NotoSans-Regular.ttf'));
    _latinBold = pw.Font.ttf(await rootBundle.load('assets/fonts/NotoSans-Bold.ttf'));
    final logo = pw.MemoryImage((await rootBundle.load('assets/branding/logo_full.png')).buffer.asUint8List());
    final dir = lang.rtl ? pw.TextDirection.rtl : pw.TextDirection.ltr;
    final zoneColor = _pc(zoneColors[result.zone]!.toARGB32());
    final zm = q.zones[result.zone]!;
    final df = DateFormat('yyyy-MM-dd HH:mm');
    final teal = PdfColor.fromInt(0xFF2A8C82);
    final out = <pw.Widget>[];

    Future<pw.Widget> heading(String s) async => pw.Container(
        margin: const pw.EdgeInsets.only(top: 14, bottom: 6),
        padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        decoration: pw.BoxDecoration(color: PdfColor.fromInt(0xFFE6F2F0), borderRadius: pw.BorderRadius.circular(4)),
        child: await t(s, size: 12.5, bold: true, color: teal, width: pageWidth - 16));
    Future<pw.Widget> bullet(String s, {PdfColor? color}) async => pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 3),
        child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Container(width: 5, height: 5, margin: const pw.EdgeInsets.only(top: 5, right: 6, left: 6), decoration: pw.BoxDecoration(color: color ?? teal, shape: pw.BoxShape.circle)),
          pw.Expanded(child: await t(s, size: 10, width: pageWidth - 20)),
        ]));

    // Header
    out.add(pw.Row(children: [
      pw.Image(logo, width: 64, height: 44),
      pw.SizedBox(width: 10),
      pw.Expanded(
          child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        await t('Grow Awareness', size: 18, bold: true, color: teal, width: 300),
        await t(l.reportTitle, size: 11, color: PdfColors.grey700, width: 380),
      ])),
    ]));
    out.add(pw.Divider(color: teal, thickness: 1.2));
    final age = record.child.ageMonthsAt(record.createdAt);
    final info = <List<String>>[
      [l.reportDate, df.format(record.createdAt)],
      [l.reportChild, record.child.childName.isEmpty ? l.notProvided : record.child.childName],
      [l.reportParent, record.child.parentName],
      if (sexLabel(l, record.child.sex) != null) [l.reportSex, sexLabel(l, record.child.sex)!],
      [l.reportAge, age >= 24 ? '${l.years((age ~/ 12).toString())} ${age % 12 > 0 ? l.months((age % 12).toString()) : ''}' : l.months(age.toString())],
      [l.reportGroup, tr(group.label)],
      [l.reportLanguage, lang.nativeName],
    ];
    for (final row in info) {
      out.add(pw.Padding(
          padding: const pw.EdgeInsets.only(bottom: 2),
          child: pw.Row(children: [
            pw.SizedBox(width: 130, child: await t(row[0], size: 10, bold: true, width: 130, color: PdfColors.grey800)),
            pw.Expanded(child: await t(row[1], size: 10, width: pageWidth - 140)),
          ])));
    }
    // Zone card
    out.add(pw.Container(
        margin: const pw.EdgeInsets.only(top: 12),
        padding: const pw.EdgeInsets.all(12),
        decoration: pw.BoxDecoration(color: zoneColor, borderRadius: pw.BorderRadius.circular(8)),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          await t('${zoneLabel(l, result.zone)} · ${tr(zm.title)}', size: 15, bold: true, color: PdfColors.white, width: pageWidth - 24),
          pw.SizedBox(height: 4),
          await t(tr(zm.message), size: 10, color: PdfColors.white, width: pageWidth - 24),
        ])));
    if (result.zone == 'Orange' || result.zone == 'Red') {
      out.add(pw.Container(
          margin: const pw.EdgeInsets.only(top: 6),
          padding: const pw.EdgeInsets.all(8),
          decoration: pw.BoxDecoration(border: pw.Border.all(color: zoneColor), borderRadius: pw.BorderRadius.circular(6)),
          child: await t(tr(q.orangeRedNotice), size: 10, bold: true, width: pageWidth - 16)));
    }
    // Scores
    out.add(await heading(l.sectionBreakdown));
    final scoreRows = <List<String>>[
      [l.autismSignsScore, l.scoreOf(result.autismSigns.toString(), result.autismSignsMax.toString())],
      [l.milestonesScore, l.scoreOf(result.milestones.toString(), result.milestonesMax.toString())],
      [l.backgroundFactors, l.backgroundItemsFound(result.backgroundKeys.length.toString())],
      [l.healthCheck, l.healthItemsFound(result.healthKeys.length.toString(), group.allQuestions.where((x) => x.scoredIn == 'health').length.toString())],
    ];
    for (final s in result.sections) {
      final sec = group.sections.firstWhere((x) => x.id == s.id);
      if (s.max > 0 && s.id != 'A') scoreRows.add([l.sectionHeading(sectionLetter(lang.code, sec.id), tr(sec.name)), l.scoreOf(s.score.toString(), s.max.toString())]);
    }
    for (final r in scoreRows) {
      out.add(pw.Container(
          padding: const pw.EdgeInsets.symmetric(vertical: 3),
          decoration: const pw.BoxDecoration(border: pw.Border(bottom: pw.BorderSide(color: PdfColors.grey300, width: 0.5))),
          child: pw.Row(children: [
            pw.Expanded(child: await t(r[0], size: 10, width: 330)),
            pw.SizedBox(width: 160, child: await t(r[1], size: 10, bold: true, width: 160)),
          ])));
    }
    out.add(pw.SizedBox(height: 3));
    out.add(await t(l.lowerIsBetter, size: 8.5, color: PdfColors.grey700));
    // Red flags
    out.add(await heading(l.importantSigns));
    if (result.redFlagKeys.isEmpty) {
      out.add(await t(l.noRedFlags, size: 10));
    } else {
      for (final k in result.redFlagKeys) {
        final qq = group.allQuestions.firstWhere((x) => x.key == k);
        out.add(await bullet(tr(qq.redFlagAction), color: PdfColor.fromInt(0xFFC4554D)));
      }
    }
    // Health advice
    if (result.healthKeys.isNotEmpty) {
      out.add(await heading(l.healthCheck));
      out.add(await t(tr(q.healthNote), size: 9, color: PdfColors.grey700));
      final seen = <String>{};
      for (final k in result.healthKeys) {
        final adv = group.allQuestions.firstWhere((x) => x.key == k).healthAdvice;
        if (adv != null && seen.add(adv)) out.add(await bullet(tr(adv)));
      }
    }
    // Tips
    if (result.weakDomains.isNotEmpty) {
      out.add(await heading(l.homeTips));
      for (final d in ['communication', 'social', 'sensory', 'routines', 'everyday']) {
        if (!result.weakDomains.contains(d) || q.tips[d] == null) continue;
        out.add(pw.Padding(padding: const pw.EdgeInsets.only(top: 4, bottom: 2), child: await t(tr(q.tips[d]!.title), size: 10.5, bold: true)));
        for (final tip in q.tips[d]!.tips) {
          out.add(await bullet(tr(tip)));
        }
      }
    }
    if (result.zone != 'Green') {
      out.add(await heading(l.doctorChecklist));
      for (final c in q.doctorChecklist) {
        out.add(await bullet(tr(c)));
      }
    }
    out.add(await heading(l.recommendations));
    for (final r in q.recommendations) {
      out.add(await bullet(tr(r)));
    }
    // All answers
    out.add(await heading(l.reportAnswers));
    for (final s in group.sections) {
      out.add(pw.Padding(padding: const pw.EdgeInsets.only(top: 6, bottom: 3), child: await t(l.sectionHeading(sectionLetter(lang.code, s.id), tr(s.name)), size: 11, bold: true, color: teal)));
      for (final qq in s.questions) {
        final a = record.answers[qq.key];
        String ans;
        if (a == null || !a.isAnswered) {
          ans = '-';
        } else if (qq.isMulti) {
          ans = a.multi.where((i) => i < qq.options.length).map((i) => tr(qq.options[i].label)).join(lang.rtl ? '، ' : ', ');
        } else {
          ans = tr(qq.options[a.option!].label);
        }
        final concern = a?.option != null && a!.option! < qq.options.length && qq.options[a.option!].concern;
        out.add(pw.Container(
            padding: const pw.EdgeInsets.symmetric(vertical: 2.5),
            decoration: const pw.BoxDecoration(border: pw.Border(bottom: pw.BorderSide(color: PdfColors.grey200, width: 0.5))),
            child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              pw.SizedBox(width: 22, child: pw.Text('${qq.number}.', style: pw.TextStyle(font: _latin, fontSize: 9, color: PdfColors.grey700))),
              pw.Expanded(child: await t(tr(qq.text), size: 9.5, width: pageWidth - 132)),
              pw.SizedBox(width: 100, child: await t(ans, size: 9.5, bold: true, width: 100, color: concern ? PdfColor.fromInt(0xFFB5652A) : PdfColors.black)),
            ])));
      }
    }
    out.add(await heading(l.disclaimerTitle));
    out.add(await t(tr(q.disclaimer), size: 9.5));

    final doc = pw.Document(title: 'Grow Awareness report', author: 'Grow Awareness');
    doc.addPage(pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(36),
      textDirection: dir,
      footer: (ctx) => pw.Container(
          alignment: pw.Alignment.center,
          margin: const pw.EdgeInsets.only(top: 8),
          child: pw.Text('Grow Awareness · ${ctx.pageNumber} / ${ctx.pagesCount}', style: pw.TextStyle(font: _latin, fontSize: 8, color: PdfColors.grey600))),
      build: (ctx) => out,
    ));
    return doc.save();
  }
}

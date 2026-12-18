import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';
import '../l10n/gen/app_localizations.dart';
import 'app_state.dart';
import 'questionnaire.dart';
import 'report_pdf.dart';
import 'scoring.dart';
import 'screens_main.dart';
import 'storage.dart';
import 'zones.dart';

const _teal = Color(0xFF2A8C82);
const _deep = Color(0xFF1E4F4A);

class QuestionnaireScreen extends StatefulWidget {
  final ScreeningRecord record;
  const QuestionnaireScreen({super.key, required this.record});
  @override
  State<QuestionnaireScreen> createState() => _QuestionnaireScreenState();
}

class _QuestionnaireScreenState extends State<QuestionnaireScreen> {
  int _section = 0;
  int _focusIndex = 0;
  bool _showErrors = false;
  final _scroll = ScrollController();

  ScreeningRecord get r => widget.record;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final g = AppScope.of(context).questionnaire.groupById(r.groupId)!;
      // Resume at the first section with unanswered questions.
      for (var i = 0; i < g.sections.length; i++) {
        if (g.sections[i].questions.any((q) => r.answers[q.key]?.isAnswered != true)) {
          setState(() => _section = i);
          break;
        }
      }
    });
  }

  Future<void> _answer(Question q, Answer a) async {
    setState(() => r.answers[q.key] = a);
    await AppScope.of(context).repo.save(r); // autosave draft
  }

  Future<void> _next(AgeGroup g) async {
    final s = AppScope.of(context);
    final sec = g.sections[_section];
    final missing = sec.questions.where((q) => r.answers[q.key]?.isAnswered != true).toList();
    if (missing.isNotEmpty) {
      setState(() => _showErrors = true);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).pleaseAnswerAll)));
      return;
    }
    _showErrors = false;
    if (_section < g.sections.length - 1) {
      setState(() {
        _section++;
        _focusIndex = 0;
      });
      if (_scroll.hasClients) _scroll.jumpTo(0);
      return;
    }
    final result = s.engine.score(g, r.answers);
    r.completed = true;
    r.language = s.languageCode;
    r.applyResult(result);
    await s.repo.save(r); // auto-save to History
    if (!mounted) return;
    go(context, ResultScreen(record: r, fresh: true), replace: true);
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final tr = s.tr;
    final g = s.questionnaire.groupById(r.groupId)!;
    final sec = g.sections[_section];
    final total = g.allQuestions.length;
    final answered = g.allQuestions.where((q) => r.answers[q.key]?.isAnswered == true).length;
    final focus = s.focusMode;
    final qs = sec.questions;
    if (_focusIndex >= qs.length) _focusIndex = qs.length - 1;
    return Scaffold(
      appBar: AppBar(title: Text(tr(g.label))),
      body: Column(children: [
        // Progress header
        Container(
          margin: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: const Color(0xFFE6F2F0), borderRadius: BorderRadius.circular(18)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              for (var i = 0; i < g.sections.length; i++)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: Column(children: [
                      CircleAvatar(
                        radius: 15,
                        backgroundColor: i < _section ? _teal : (i == _section ? _deep : Colors.white),
                        child: i < _section
                            ? const Icon(Icons.check, size: 16, color: Colors.white)
                            : Text(sectionLetter(s.languageCode, g.sections[i].id), style: TextStyle(fontSize: sectionLetter(s.languageCode, g.sections[i].id).length > 1 ? 13 : 16, height: 1.0, color: i == _section ? Colors.white : _deep, fontWeight: FontWeight.w700)),
                      ),
                    ]),
                  ),
                ),
            ]),
            const SizedBox(height: 10),
            ClipRRect(borderRadius: BorderRadius.circular(8), child: LinearProgressIndicator(value: answered / total, minHeight: 8, backgroundColor: Colors.white, color: _teal)),
            const SizedBox(height: 6),
            Text('${l.sectionOf('${_section + 1}', '${g.sections.length}')} · ${l.answeredCount('$answered', '$total')}', style: const TextStyle(fontSize: 13)),
          ]),
        ),
        Expanded(
          child: ListView(controller: _scroll, padding: const EdgeInsets.fromLTRB(16, 0, 16, 16), children: [
            Text(l.sectionHeading(sectionLetter(s.languageCode, sec.id), tr(sec.name)), style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700, color: _deep)),
            const SizedBox(height: 4),
            Text(tr(sec.intro)),
            const SizedBox(height: 12),
            if (focus) ...[
              Text(l.questionOf('${_focusIndex + 1}', '${qs.length}'), style: const TextStyle(color: Colors.black54)),
              const SizedBox(height: 6),
              QuestionCard(q: qs[_focusIndex], answer: r.answers[qs[_focusIndex].key], tr: tr, showError: _showErrors, onAnswer: (a) async {
                await _answer(qs[_focusIndex], a);
                if (!qs[_focusIndex].isMulti && _focusIndex < qs.length - 1) setState(() => _focusIndex++);
              }),
              Row(children: [
                if (_focusIndex > 0) TextButton.icon(onPressed: () => setState(() => _focusIndex--), icon: const Icon(Icons.chevron_left), label: Text(l.back)),
                const Spacer(),
                if (_focusIndex < qs.length - 1) TextButton.icon(onPressed: () => setState(() => _focusIndex++), icon: const Icon(Icons.chevron_right), label: Text(l.next)),
              ]),
            ] else
              for (final q in qs) QuestionCard(q: q, answer: r.answers[q.key], tr: tr, showError: _showErrors, onAnswer: (a) => _answer(q, a)),
          ]),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
            child: Row(children: [
              if (_section > 0)
                Expanded(child: OutlinedButton(onPressed: () => setState(() { _section--; _focusIndex = 0; }), child: Text(l.back))),
              if (_section > 0) const SizedBox(width: 12),
              Expanded(flex: 2, child: FilledButton(onPressed: () => _next(g), child: Text(_section == g.sections.length - 1 ? l.finish : l.next))),
            ]),
          ),
        ),
      ]),
    );
  }
}

class QuestionCard extends StatelessWidget {
  final Question q;
  final Answer? answer;
  final ContentTranslator tr;
  final bool showError;
  final ValueChanged<Answer> onAnswer;
  const QuestionCard({super.key, required this.q, required this.answer, required this.tr, required this.showError, required this.onAnswer});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final done = answer?.isAnswered == true;
    final err = showError && !done;
    String? badge;
    if (q.category == 'background') badge = l.backgroundFactor;
    if (q.category == 'general_health') badge = l.generalHealth;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: err ? const Color(0xFFB5652A) : (done ? const Color(0xFF8CC5BC) : const Color(0xFFE1ECEA)), width: err || done ? 1.6 : 1)),
      color: done ? const Color(0xFFF3FAF8) : Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (badge != null || q.redFlag)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Wrap(spacing: 6, children: [
                if (badge != null) Chip(label: Text(badge, style: const TextStyle(fontSize: 12)), visualDensity: VisualDensity.compact, backgroundColor: const Color(0xFFEFF3F6)),
                if (q.redFlag) Chip(label: Text(l.redFlagBadge, style: const TextStyle(fontSize: 12)), visualDensity: VisualDensity.compact, backgroundColor: const Color(0xFFFBEDE6)),
              ]),
            ),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('${q.number}. ', style: const TextStyle(fontFamily: 'NotoSans', fontWeight: FontWeight.w700, color: _teal, fontSize: 16)),
            Expanded(child: Text(tr(q.text), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600))),
          ]),
          if (q.example != null)
            Container(
              margin: const EdgeInsets.only(top: 10),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: const Color(0xFFEEF4FA), borderRadius: BorderRadius.circular(12)),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Icon(Icons.lightbulb_outline, size: 20, color: Color(0xFF4A6E9B)),
                const SizedBox(width: 8),
                Expanded(child: Text(tr(q.example), style: const TextStyle(fontSize: 14))),
              ]),
            ),
          if (q.note != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(tr(q.note), style: const TextStyle(fontSize: 13, color: Colors.black54, fontStyle: FontStyle.italic)),
            ),
          const SizedBox(height: 12),
          Wrap(spacing: 10, runSpacing: 10, children: [
            for (var i = 0; i < q.options.length; i++)
              _chip(context, i, q.isMulti ? (answer?.multi.contains(i) ?? false) : answer?.option == i),
          ]),
          if (err) Padding(padding: const EdgeInsets.only(top: 8), child: Text(l.unanswered, style: const TextStyle(color: Color(0xFFB5652A), fontSize: 13))),
        ]),
      ),
    );
  }

  Widget _chip(BuildContext context, int i, bool selected) {
    return ChoiceChip(
      label: Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6), child: Text(tr(q.options[i].label), style: TextStyle(fontSize: 16, color: selected ? Colors.white : _deep))),
      selected: selected,
      showCheckmark: false,
      avatar: selected ? const Icon(Icons.check, color: Colors.white, size: 18) : null,
      selectedColor: _teal,
      backgroundColor: Colors.white,
      side: BorderSide(color: selected ? _teal : const Color(0xFFB9D3CF)),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      onSelected: (_) {
        HapticFeedback.selectionClick();
        if (q.isMulti) {
          final cur = [...(answer?.multi ?? const <int>[])];
          cur.contains(i) ? cur.remove(i) : cur.add(i);
          cur.sort();
          onAnswer(Answer.multi(cur));
        } else {
          onAnswer(Answer.single(i));
        }
      },
    );
  }
}

/// PDF generation + saving (Downloads on Android, Files on iOS) + open/share.
class ReportActions {
  static Future<Uint8List> buildPdf(BuildContext context, ScreeningRecord r) async {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final g = s.questionnaire.groupById(r.groupId)!;
    final result = s.engine.score(g, r.answers);
    return ReportBuilder(l: l, lang: s.language, tr: s.tr, q: s.questionnaire).build(record: r, group: g, result: result);
  }

  static String fileName(ScreeningRecord r) {
    final name = (r.child.childName.isEmpty ? 'child' : r.child.childName).replaceAll(RegExp(r'[^A-Za-z0-9]+'), '_');
    return 'GrowAwareness_${name}_${DateFormat('yyyyMMdd_HHmm').format(r.createdAt)}.pdf';
  }

  static Future<void> download(BuildContext context, ScreeningRecord r) async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final bytes = await buildPdf(context, r);
      final name = fileName(r);
      final docs = await getApplicationDocumentsDirectory();
      final local = File('${docs.path}/$name');
      await local.writeAsBytes(bytes);
      String where = local.path;
      if (Platform.isAndroid) {
        try {
          where = await const MethodChannel('growcheck/files').invokeMethod<String>('saveToDownloads', {'name': name, 'bytes': bytes}) ?? where;
        } catch (_) {}
      } else if (Platform.isIOS) {
        where = 'Files › On My iPhone › Grow Awareness › $name';
      }
      if (!context.mounted) return;
      await showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        builder: (c) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [const Icon(Icons.check_circle, color: _teal, size: 32), const SizedBox(width: 10), Text(l.pdfSaved, style: Theme.of(c).textTheme.titleLarge)]),
              const SizedBox(height: 8),
              Text(l.pdfSavedTo(where)),
              const SizedBox(height: 16),
              Row(children: [
                Expanded(child: FilledButton.icon(onPressed: () => OpenFilex.open(local.path, type: 'application/pdf'), icon: const Icon(Icons.open_in_new), label: Text(l.open))),
                const SizedBox(width: 10),
                Expanded(child: OutlinedButton.icon(onPressed: () => Printing.sharePdf(bytes: bytes, filename: name), icon: const Icon(Icons.share), label: Text(l.share))),
              ]),
            ]),
          ),
        ),
      );
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(l.pdfFailed)));
    }
  }

  static Future<void> share(BuildContext context, ScreeningRecord r) async {
    final bytes = await buildPdf(context, r);
    await Printing.sharePdf(bytes: bytes, filename: fileName(r));
  }

  static Future<void> printIt(BuildContext context, ScreeningRecord r) async {
    final bytes = await buildPdf(context, r);
    await Printing.layoutPdf(onLayout: (_) async => bytes, name: fileName(r));
  }
}

class ResultScreen extends StatefulWidget {
  final ScreeningRecord record;
  final bool fresh;
  const ResultScreen({super.key, required this.record, this.fresh = false});
  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  bool _busy = false;
  Future<void> _run(Future<void> Function() f) async {
    setState(() => _busy = true);
    try {
      await f();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final tr = s.tr;
    final r = widget.record;
    final q = s.questionnaire;
    final g = q.groupById(r.groupId)!;
    final res = s.engine.score(g, r.answers);
    final zm = q.zones[res.zone]!;
    final color = zoneColors[res.zone]!;
    final df = DateFormat.yMMMd(s.languageCode == 'pa' || s.languageCode == 'sd' || s.languageCode == 'ps' ? 'ur' : s.languageCode);
    Widget title(String t) => Padding(padding: const EdgeInsets.fromLTRB(4, 18, 4, 8), child: Text(t, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: _deep)));
    Widget bullet(String t, {IconData icon = Icons.circle, Color c = _teal, double size = 8}) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Padding(padding: const EdgeInsets.only(top: 7), child: Icon(icon, size: size, color: c)), const SizedBox(width: 10), Expanded(child: Text(t))]));
    Widget scoreTile(String label, int v, int max, IconData icon) => Expanded(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(icon, color: _teal),
                const SizedBox(height: 6),
                Text(label, style: const TextStyle(fontSize: 13)),
                Text(l.scoreOf('$v', '$max'), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                LinearProgressIndicator(value: max == 0 ? 0 : v / max, color: _teal, backgroundColor: const Color(0xFFE6F2F0), minHeight: 6, borderRadius: BorderRadius.circular(4)),
              ]),
            ),
          ),
        );
    final reasonText = {
      ZoneReason.base: l.reasonBase('${res.developmental}', '${res.developmentalMax}'),
      ZoneReason.milestone: l.reasonMilestone,
      ZoneReason.parentConcern: l.reasonWorry,
      ZoneReason.background: l.reasonBackground,
      ZoneReason.regression: l.reasonRegression,
    };
    final next = res.zone == 'Green'
        ? l.rescreenGreen(df.format(DateTime.now().add(const Duration(days: 182))))
        : res.zone == 'Grey'
            ? l.rescreenGrey(df.format(DateTime.now().add(const Duration(days: 91))))
            : l.rescreenDoctor;
    return Scaffold(
      appBar: AppBar(title: Text(l.resultTitle), actions: [
        if (!widget.fresh)
          IconButton(
            tooltip: l.delete,
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              final ok = await showDialog<bool>(
                  context: context,
                  builder: (c) => AlertDialog(title: Text(l.deleteConfirmTitle), content: Text(l.deleteConfirmBody), actions: [
                        TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l.cancel)),
                        FilledButton(onPressed: () => Navigator.pop(c, true), child: Text(l.delete)),
                      ]));
              if (ok == true) {
                await s.repo.delete(r.id);
                if (context.mounted) Navigator.of(context).pop(true);
              }
            },
          ),
      ]),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 32), children: [
        Text('${r.child.childName.isEmpty ? l.noName : r.child.childName}${sexLabel(l, r.child.sex) == null ? '' : ' · ${sexLabel(l, r.child.sex)}'} · ${tr(g.label)} · ${DateFormat('yyyy-MM-dd HH:mm').format(r.createdAt)}', style: const TextStyle(color: Colors.black54)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(24)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(zoneIcons[res.zone], color: Colors.white, size: 40),
              const SizedBox(width: 12),
              Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(zoneLabel(l, res.zone), style: const TextStyle(color: Colors.white70, fontSize: 14)),
                SizedBox(height: s.language.tallScript ? 8 : 2),
                Text(tr(zm.title), style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
              ])),
            ]),
            const SizedBox(height: 12),
            Text(tr(zm.message), style: const TextStyle(color: Colors.white, fontSize: 15)),
          ]),
        ),
        if (res.zone == 'Orange' || res.zone == 'Red')
          Card(color: const Color(0xFFFFF6EE), child: Padding(padding: const EdgeInsets.all(14), child: Row(children: [const Icon(Icons.hearing, color: Color(0xFFA9622A)), const SizedBox(width: 10), Expanded(child: Text(tr(q.orangeRedNotice), style: const TextStyle(fontWeight: FontWeight.w600)))]))),
        if (widget.fresh) Padding(padding: const EdgeInsets.only(top: 8), child: Row(children: [const Icon(Icons.bookmark_added_outlined, size: 18, color: _teal), const SizedBox(width: 6), Text(l.savedToHistory, style: const TextStyle(color: _teal))])),
        const SizedBox(height: 12),
        FilledButton.icon(onPressed: _busy ? null : () => _run(() => ReportActions.download(context, r)), icon: _busy ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.download), label: Text(l.downloadPdf)),
        const SizedBox(height: 8),
        Row(children: [
          Expanded(child: OutlinedButton.icon(onPressed: _busy ? null : () => _run(() => ReportActions.share(context, r)), icon: const Icon(Icons.share), label: Text(l.share))),
          const SizedBox(width: 8),
          Expanded(child: OutlinedButton.icon(onPressed: _busy ? null : () => _run(() => ReportActions.printIt(context, r)), icon: const Icon(Icons.print_outlined), label: Text(l.print))),
        ]),
        Row(children: [
          scoreTile(l.autismSignsScore, res.autismSigns, res.autismSignsMax, Icons.forum_outlined),
          scoreTile(l.milestonesScore, res.milestones, res.milestonesMax, Icons.flag_outlined),
        ]),
        Text(l.lowerIsBetter, style: const TextStyle(fontSize: 12, color: Colors.black54)),
        title(l.whyThisResult),
        for (final rs in res.reasons) bullet(reasonText[rs]!),
        title(l.sectionBreakdown),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(children: [
              for (final sc in res.sections.where((x) => x.id != 'A'))
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(children: [
                    Expanded(flex: 3, child: Text(tr(g.sections.firstWhere((x) => x.id == sc.id).title))),
                    Expanded(flex: 2, child: LinearProgressIndicator(value: sc.max == 0 ? 0 : sc.score / sc.max, color: _teal, backgroundColor: const Color(0xFFE6F2F0), minHeight: 8, borderRadius: BorderRadius.circular(4))),
                    SizedBox(width: 56, child: Text(' ${sc.score}/${sc.max}', textAlign: TextAlign.end, style: const TextStyle(fontFamily: 'NotoSans'))),
                  ]),
                ),
            ]),
          ),
        ),
        title(l.importantSigns),
        if (res.redFlagKeys.isEmpty) bullet(l.noRedFlags, icon: Icons.check, size: 16),
        for (final k in res.redFlagKeys) bullet(tr(g.allQuestions.firstWhere((x) => x.key == k).redFlagAction), icon: Icons.priority_high, c: const Color(0xFFA6463F), size: 18),
        title('${l.backgroundFactors} · ${l.backgroundItemsFound('${res.backgroundKeys.length}')}'),
        Text(tr(q.backgroundNote), style: const TextStyle(fontSize: 13, color: Colors.black54)),
        for (final k in res.backgroundKeys) bullet(tr(g.allQuestions.firstWhere((x) => x.key == k).text)),
        title('${l.healthCheck} · ${l.healthItemsFound('${res.healthKeys.length}', '${g.allQuestions.where((x) => x.scoredIn == 'health').length}')}'),
        Text(tr(q.healthNote), style: const TextStyle(fontSize: 13, color: Colors.black54)),
        if (res.healthKeys.isEmpty) bullet(l.noHealthItems, icon: Icons.check, size: 16),
        for (final adv in {for (final k in res.healthKeys) g.allQuestions.firstWhere((x) => x.key == k).healthAdvice}.whereType<String>()) bullet(tr(adv), icon: Icons.health_and_safety_outlined, size: 18),
        if (res.weakDomains.isNotEmpty) title(l.homeTips),
        for (final d in ['communication', 'social', 'sensory', 'routines', 'everyday'])
          if (res.weakDomains.contains(d) && q.tips[d] != null)
            Card(
              child: ExpansionTile(
                shape: const Border(),
                leading: const Icon(Icons.spa_outlined, color: _teal),
                title: Text(tr(q.tips[d]!.title), style: const TextStyle(fontWeight: FontWeight.w600)),
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                children: [for (final t in q.tips[d]!.tips) bullet(tr(t))],
              ),
            ),
        if (res.zone != 'Green') ...[
          title(l.doctorChecklist),
          Card(child: Padding(padding: const EdgeInsets.all(12), child: Column(children: [for (final c in q.doctorChecklist) bullet(tr(c), icon: Icons.check_box_outline_blank, size: 18)]))),
        ],
        title(l.recommendations),
        for (final rc in q.recommendations) bullet(tr(rc)),
        title(l.rescreenTitle),
        Card(child: ListTile(leading: const Icon(Icons.event_repeat, color: _teal), title: Text(next))),
        const SizedBox(height: 8),
        InfoCardWidget(icon: Icons.info_outline, title: l.disclaimerTitle, body: tr(q.disclaimer), color: const Color(0xFFFFFBF2)),
      ]),
    );
  }
}

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});
  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String? _child;
  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final tr = s.tr;
    final byChild = s.repo.byChild();
    final items = s.repo.history().where((r) => _child == null || r.child.childKey == _child).toList();
    String nameOf(ScreeningRecord r) => r.child.childName.isEmpty ? l.noName : r.child.childName;
    return Scaffold(
      appBar: AppBar(title: Text(l.history)),
      body: items.isEmpty && _child == null
          ? Center(child: Padding(padding: const EdgeInsets.all(32), child: Text(l.historyEmpty, textAlign: TextAlign.center)))
          : ListView(padding: const EdgeInsets.all(16), children: [
              SizedBox(
                height: 48,
                child: ListView(scrollDirection: Axis.horizontal, children: [
                  Padding(padding: const EdgeInsetsDirectional.only(end: 8), child: ChoiceChip(label: Text(l.allChildren), selected: _child == null, onSelected: (_) => setState(() => _child = null))),
                  for (final e in byChild.entries)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 8),
                      child: ChoiceChip(label: Text('${nameOf(e.value.first)} (${e.value.length})'), selected: _child == e.key, onSelected: (_) => setState(() => _child = e.key)),
                    ),
                ]),
              ),
              if (_child != null && (byChild[_child]?.length ?? 0) >= 2)
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.show_chart, color: _teal),
                    title: Text(l.viewProgress),
                    subtitle: Text(l.screeningsCount('${byChild[_child]!.length}')),
                    onTap: () => go(context, ProgressScreen(records: byChild[_child]!)),
                  ),
                ),
              for (final r in items)
                Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    leading: CircleAvatar(backgroundColor: zoneColors[r.zone] ?? Colors.grey, child: Icon(zoneIcons[r.zone] ?? Icons.circle, color: Colors.white)),
                    title: Text(sexLabel(l, r.child.sex) == null ? nameOf(r) : '${nameOf(r)} · ${sexLabel(l, r.child.sex)}', style: const TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text('${tr(s.questionnaire.groupById(r.groupId)?.label ?? '')}\n${DateFormat('yyyy-MM-dd HH:mm').format(r.createdAt)} · ${zoneLabel(l, r.zone ?? 'Green')} · ${l.scoreOf('${r.scores['developmental'] ?? 0}', '${r.scores['developmentalMax'] ?? 0}')}'),
                    isThreeLine: true,
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () async {
                      await go(context, ResultScreen(record: r));
                      setState(() {});
                    },
                  ),
                ),
            ]),
    );
  }
}

class ProgressScreen extends StatelessWidget {
  final List<ScreeningRecord> records;
  const ProgressScreen({super.key, required this.records});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final sorted = [...records]..sort((a, b) => a.createdAt.compareTo(b.createdAt));
    return Scaffold(
      appBar: AppBar(title: Text(l.progressTitle)),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(height: 220, child: Directionality(textDirection: TextDirection.ltr, child: CustomPaint(painter: _ProgressPainter(sorted), size: Size.infinite))),
          ),
        ),
        for (final r in sorted.reversed)
          Card(
            child: ListTile(
              leading: CircleAvatar(backgroundColor: zoneColors[r.zone] ?? Colors.grey, child: Icon(zoneIcons[r.zone] ?? Icons.circle, color: Colors.white, size: 20)),
              title: Text('${zoneLabel(l, r.zone ?? 'Green')} · ${l.scoreOf('${r.scores['developmental'] ?? 0}', '${r.scores['developmentalMax'] ?? 0}')}'),
              subtitle: Text(DateFormat('yyyy-MM-dd').format(r.createdAt)),
            ),
          ),
      ]),
    );
  }
}

class _ProgressPainter extends CustomPainter {
  final List<ScreeningRecord> rs;
  _ProgressPainter(this.rs);
  @override
  void paint(Canvas canvas, Size size) {
    final maxV = rs.map((r) => r.scores['developmentalMax'] ?? 25).fold<int>(1, (m, v) => v > m ? v : m).toDouble();
    final grid = Paint()..color = const Color(0xFFE1ECEA)..strokeWidth = 1;
    for (var i = 0; i <= 4; i++) {
      final y = size.height * i / 4;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
    final pts = <Offset>[];
    for (var i = 0; i < rs.length; i++) {
      final x = rs.length == 1 ? size.width / 2 : 12 + (size.width - 24) * i / (rs.length - 1);
      final y = size.height - (size.height - 16) * (rs[i].scores['developmental'] ?? 0) / maxV - 8;
      pts.add(Offset(x, y));
    }
    final line = Paint()..color = const Color(0xFF2A8C82)..strokeWidth = 3..style = PaintingStyle.stroke;
    if (pts.length > 1) canvas.drawPath(Path()..addPolygon(pts, false), line);
    for (var i = 0; i < pts.length; i++) {
      canvas.drawCircle(pts[i], 9, Paint()..color = zoneColors[rs[i].zone] ?? Colors.grey);
      canvas.drawCircle(pts[i], 9, Paint()..color = Colors.white..style = PaintingStyle.stroke..strokeWidth = 2);
    }
  }

  @override
  bool shouldRepaint(covariant _ProgressPainter old) => old.rs != rs;
}

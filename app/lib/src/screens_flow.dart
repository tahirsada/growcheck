import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';
import '../l10n/gen/app_localizations.dart';
import 'app_state.dart';
import 'design/components.dart';
import 'design/theme.dart';
import 'design/tokens.dart';
import 'questionnaire.dart';
import 'report_pdf.dart';
import 'scoring.dart';
import 'screens_main.dart';
import 'storage.dart';
import 'zones.dart';

// ───────────────────────────── Questionnaire ──────────────────────────────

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
  final _cardKeys = <String, GlobalKey>{};

  ScreeningRecord get r => widget.record;

  /// Brings a question card into view (centred a little above the middle).
  void _reveal(String key) {
    final ctx = _cardKeys[key]?.currentContext;
    if (ctx == null) return;
    final reduce = MediaQuery.of(context).disableAnimations;
    Scrollable.ensureVisible(ctx, alignment: 0.15, duration: reduce ? Duration.zero : Motion.slow, curve: Curves.easeOutCubic);
  }

  /// Saves the answer; for single-choice questions, moves on to the next unanswered one.
  Future<void> _answerAndAdvance(List<Question> qs, Question q, Answer a) async {
    final wasAnswered = r.answers[q.key]?.isAnswered == true;
    await _answer(q, a);
    if (q.isMulti || wasAnswered || !mounted) return;
    final i = qs.indexOf(q);
    final next = qs.skip(i + 1).where((x) => r.answers[x.key]?.isAnswered != true).firstOrNull;
    if (next != null) {
      await Future<void>.delayed(const Duration(milliseconds: 220));
      if (mounted) _reveal(next.key);
    }
  }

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

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _answer(Question q, Answer a) async {
    setState(() => r.answers[q.key] = a);
    await AppScope.of(context).repo.save(r); // autosave draft
  }

  void _goSection(int i) {
    setState(() {
      _section = i;
      _focusIndex = 0;
      _showErrors = false;
    });
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  Future<void> _next(AgeGroup g) async {
    final s = AppScope.of(context);
    final sec = g.sections[_section];
    final missing = sec.questions.where((q) => r.answers[q.key]?.isAnswered != true).toList();
    if (missing.isNotEmpty) {
      setState(() => _showErrors = true);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).pleaseAnswerAll)));
      if (s.focusMode) {
        setState(() => _focusIndex = sec.questions.indexOf(missing.first));
      } else {
        _reveal(missing.first.key);
      }
      return;
    }
    if (_section < g.sections.length - 1) {
      _goSection(_section + 1);
      return;
    }
    final result = s.engine.score(g, r.answers);
    r.completed = true;
    r.language = s.languageCode;
    r.applyResult(result);
    await s.repo.save(r); // auto-save to History
    s.refresh();
    if (!mounted) return;
    go(context, ResultScreen(record: r, fresh: true), replace: true);
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final t = context.type;
    final tr = s.tr;
    final g = s.questionnaire.groupById(r.groupId)!;
    final sec = g.sections[_section];
    final total = g.allQuestions.length;
    final answered = g.allQuestions.where((q) => r.answers[q.key]?.isAnswered == true).length;
    final focus = s.focusMode;
    final qs = sec.questions;
    if (_focusIndex >= qs.length) _focusIndex = qs.length - 1;
    final secDone = qs.where((q) => r.answers[q.key]?.isAnswered == true).length;
    final reduce = MediaQuery.of(context).disableAnimations;
    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop && !r.completed && answered > 0) {
          ScaffoldMessenger.maybeOf(context)?.showSnackBar(SnackBar(content: Text(l.progressSaved), duration: const Duration(seconds: 3)));
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(tr(g.label))),
        body: Column(
          children: [
            // Progress header
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.page, 0, Space.page, Space.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(l.sectionOf('${_section + 1}', '${g.sections.length}'), style: t.label.copyWith(color: AppColors.primary)),
                      ),
                      Text(l.answeredCount('$answered', '$total'), style: t.caption),
                    ],
                  ),
                  const SizedBox(height: Space.sm),
                  Semantics(
                    label: l.answeredCount('$answered', '$total'),
                    child: SegmentedProgress(count: g.sections.length, value: _section + (qs.isEmpty ? 1 : secDone / qs.length)),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                controller: _scroll,
                padding: const EdgeInsets.fromLTRB(Space.page, Space.xs, Space.page, Space.xl),
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      l.sectionHeading(sectionLetter(s.languageCode, sec.id), tr(sec.name)),
                      style: t.title.copyWith(fontSize: (t.title.fontSize ?? 24) - 2),
                    ),
                  ),
                  const SizedBox(height: Space.xs),
                  Text(tr(sec.intro), style: t.body.copyWith(color: AppColors.textMuted)),
                  const SizedBox(height: Space.lg),
                  if (focus) ...[
                    Text(l.questionOf('${_focusIndex + 1}', '${qs.length}'), style: t.label),
                    const SizedBox(height: Space.sm),
                    AnimatedSwitcher(
                      duration: reduce ? Duration.zero : Motion.normal,
                      child: QuestionCard(
                        key: ValueKey(qs[_focusIndex].key),
                        q: qs[_focusIndex],
                        answer: r.answers[qs[_focusIndex].key],
                        tr: tr,
                        showError: _showErrors,
                        onAnswer: (a) async {
                          await _answer(qs[_focusIndex], a);
                          if (!qs[_focusIndex].isMulti && _focusIndex < qs.length - 1) setState(() => _focusIndex++);
                        },
                      ),
                    ),
                    Row(
                      children: [
                        if (_focusIndex > 0)
                          TextButton.icon(onPressed: () => setState(() => _focusIndex--), icon: const Icon(Icons.chevron_left_rounded), label: Text(l.back)),
                        const Spacer(),
                        if (_focusIndex < qs.length - 1)
                          TextButton.icon(onPressed: () => setState(() => _focusIndex++), icon: const Icon(Icons.chevron_right_rounded), label: Text(l.next)),
                      ],
                    ),
                  ] else
                    for (final (i, q) in qs.indexed)
                      FadeSlideIn(
                        key: ValueKey(q.key),
                        index: i,
                        child: QuestionCard(
                          key: _cardKeys.putIfAbsent(q.key, GlobalKey.new),
                          q: q,
                          answer: r.answers[q.key],
                          tr: tr,
                          showError: _showErrors,
                          onAnswer: (a) => _answerAndAdvance(qs, q, a),
                        ),
                      ),
                ],
              ),
            ),
            BottomActionBar(
              children: [
                if (_section > 0) ...[
                  Expanded(
                    child: OutlinedButton(onPressed: () => _goSection(_section - 1), child: Text(l.back)),
                  ),
                  const SizedBox(width: Space.md),
                ],
                Expanded(
                  flex: 2,
                  child: FilledButton(
                    onPressed: () => _next(g),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(child: Text(_section == g.sections.length - 1 ? l.finish : l.next, textAlign: TextAlign.center)),
                        const SizedBox(width: Space.sm),
                        const Icon(Icons.arrow_forward_rounded, size: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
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
    final t = context.type;
    final done = answer?.isAnswered == true;
    final err = showError && !done;
    String? badge;
    if (q.category == 'background') badge = l.backgroundFactor;
    if (q.category == 'general_health') badge = l.generalHealth;
    final options = [
      for (var i = 0; i < q.options.length; i++)
        AnswerTile(
          label: tr(q.options[i].label),
          multi: q.isMulti,
          selected: q.isMulti ? (answer?.multi.contains(i) ?? false) : answer?.option == i,
          onTap: () {
            if (q.isMulti) {
              final cur = [...(answer?.multi ?? const <int>[])];
              cur.contains(i) ? cur.remove(i) : cur.add(i);
              cur.sort();
              onAnswer(Answer.multi(cur));
            } else {
              onAnswer(Answer.single(i));
            }
          },
        ),
    ];
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.md),
      child: SurfaceCard(
        borderColor: err ? AppColors.caution : AppColors.border,
        padding: const EdgeInsets.all(Space.lg + 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (badge != null || q.redFlag)
              Padding(
                padding: const EdgeInsets.only(bottom: Space.md),
                child: Wrap(
                  spacing: Space.sm,
                  runSpacing: Space.xs,
                  children: [
                    if (badge != null) Pill(badge, icon: Icons.info_outline_rounded, color: AppColors.textMuted, background: AppColors.background),
                    if (q.redFlag) Pill(l.redFlagBadge, icon: Icons.flag_outlined, color: AppColors.accentText, background: AppColors.accentSoft),
                  ],
                ),
              ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 30,
                  height: 30,
                  margin: const EdgeInsetsDirectional.only(end: Space.md, top: 1),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: done ? AppColors.primary : AppColors.mint, shape: BoxShape.circle),
                  child: done
                      ? const Icon(Icons.check_rounded, size: 18, color: Colors.white)
                      : Text(
                          '${q.number}',
                          style: const TextStyle(fontFamily: 'NotoSans', fontWeight: FontWeight.w700, color: AppColors.deep, fontSize: 12.5, height: 1),
                        ),
                ),
                Expanded(child: Text(tr(q.text), style: t.question)),
              ],
            ),
            if (q.example != null)
              Container(
                margin: const EdgeInsets.only(top: Space.md),
                padding: const EdgeInsets.all(Space.md),
                decoration: BoxDecoration(color: AppColors.mintSoft, borderRadius: BorderRadius.circular(Radii.md)),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.lightbulb_outline_rounded, size: IconSizes.sm, color: AppColors.primary),
                    const SizedBox(width: Space.sm),
                    Expanded(child: Text(tr(q.example), style: t.body.copyWith(fontSize: 14))),
                  ],
                ),
              ),
            if (q.note != null)
              Padding(
                padding: const EdgeInsets.only(top: Space.sm),
                child: Text(tr(q.note), style: t.caption.copyWith(fontStyle: FontStyle.italic)),
              ),
            const SizedBox(height: Space.lg),
            LayoutBuilder(
              builder: (context, box) {
                if (_fitsSideBySide(context, q.options.map((o) => tr(o.label)).toList(), box.maxWidth)) {
                  return Row(
                    children: [
                      for (var i = 0; i < options.length; i++) ...[if (i > 0) const SizedBox(width: Space.sm), Expanded(child: options[i])],
                    ],
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = 0; i < options.length; i++) ...[if (i > 0) const SizedBox(height: Space.sm), options[i]],
                  ],
                );
              },
            ),
            if (err)
              Padding(
                padding: const EdgeInsets.only(top: Space.sm),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline_rounded, size: 16, color: AppColors.caution),
                    const SizedBox(width: Space.xs),
                    Text(l.unanswered, style: t.caption.copyWith(color: AppColors.caution)),
                  ],
                ),
              ),
          ],
        ),
      ),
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
        builder: (c) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(Space.page, 0, Space.page, Space.page),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const IconBadge(Icons.check_rounded),
                    const SizedBox(width: Space.md),
                    Expanded(child: Text(l.pdfSaved, style: c.type.section)),
                  ],
                ),
                const SizedBox(height: Space.md),
                Text(l.pdfSavedTo(where), style: c.type.body),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () => OpenFilex.open(local.path, type: 'application/pdf'),
                        icon: const Icon(Icons.open_in_new_rounded),
                        label: Text(l.open),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => Printing.sharePdf(bytes: bytes, filename: name),
                        icon: const Icon(Icons.ios_share_rounded),
                        label: Text(l.share),
                      ),
                    ),
                  ],
                ),
              ],
            ),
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

// ──────────────────────────────── Result ──────────────────────────────────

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
    final t = context.type;
    final tr = s.tr;
    final r = widget.record;
    final q = s.questionnaire;
    final g = q.groupById(r.groupId)!;
    final res = s.engine.score(g, r.answers);
    final zm = q.zones[res.zone]!;
    final zc = zoneColors[res.zone]!;
    final df = dateFormat(s.languageCode);
    final name = r.child.childName.isEmpty ? l.noName : r.child.childName;
    final sex = sexLabel(l, r.child.sex);
    Widget card(List<Widget> children) => SurfaceCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
    );
    Widget scoreTile(String label, int v, int max, IconData icon) => Expanded(
      child: SurfaceCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconBadge(icon, size: 36),
            const SizedBox(height: Space.md),
            Text(label, style: t.caption.copyWith(color: AppColors.text)),
            const SizedBox(height: Space.xxs),
            CountUp(
              value: v,
              builder: (c, n) => Text(l.scoreOf('$n', '$max'), style: t.section.copyWith(fontSize: 21)),
            ),
            const SizedBox(height: Space.sm),
            AnimatedBar(value: max == 0 ? 0 : v / max),
          ],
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
      appBar: AppBar(
        title: Text(l.resultTitle),
        actions: [
          if (!widget.fresh)
            IconButton(
              tooltip: l.delete,
              icon: const Icon(Icons.delete_outline_rounded),
              onPressed: () async {
                final ok = await showDialog<bool>(
                  context: context,
                  builder: (c) => AlertDialog(
                    title: Text(l.deleteConfirmTitle),
                    content: Text(l.deleteConfirmBody),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l.cancel)),
                      FilledButton(
                        style: FilledButton.styleFrom(backgroundColor: AppColors.destructive),
                        onPressed: () => Navigator.pop(c, true),
                        child: Text(l.delete),
                      ),
                    ],
                  ),
                );
                if (ok == true) {
                  await s.repo.delete(r.id);
                  s.refresh();
                  if (context.mounted) Navigator.of(context).pop(true);
                }
              },
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(Space.page, 0, Space.page, Space.xxl),
        children: stagger([
          // Who and when
          Wrap(
            spacing: Space.sm,
            runSpacing: Space.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(sex == null ? name : '$name · $sex', style: t.cardTitle),
              Text('· ${tr(g.label)} · ${DateFormat('yyyy-MM-dd HH:mm').format(r.createdAt)}', style: t.caption),
            ],
          ),
          const SizedBox(height: Space.md),
          // Zone summary: calm white card, the zone colour as an accent band and badge.
          Semantics(
            container: true,
            label: '${zoneLabel(l, res.zone)}. ${tr(zm.title)}',
            child: SurfaceCard(
              padding: EdgeInsets.zero,
              borderColor: zc.withValues(alpha: 0.35),
              shadow: Elevations.soft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(height: 8, color: zc),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(Space.xl - 4, Space.lg, Space.xl - 4, Space.xl - 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            IconBadge(zoneIcons[res.zone]!, color: zc, background: zc.withValues(alpha: 0.12), size: 52),
                            const SizedBox(width: Space.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Pill(zoneLabel(l, res.zone), color: Colors.white, background: zc),
                                  SizedBox(height: s.language.tallScript ? Space.sm : Space.xs),
                                  Text(tr(zm.title), style: t.section.copyWith(fontSize: 21, color: AppColors.text)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: Space.md),
                        Text(tr(zm.message), style: t.body.copyWith(fontSize: 15.5)),
                        const SizedBox(height: Space.lg),
                        Text(l.resultScale, style: t.label),
                        const SizedBox(height: Space.sm),
                        _ZoneScale(current: res.zone),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (res.zone == 'Orange' || res.zone == 'Red') ...[
            const SizedBox(height: Space.md),
            InfoBanner(icon: Icons.hearing_rounded, body: tr(q.orangeRedNotice), tone: BannerTone.caution),
          ],
          if (widget.fresh)
            Padding(
              padding: const EdgeInsets.only(top: Space.md),
              child: Row(
                children: [
                  const Icon(Icons.bookmark_added_outlined, size: IconSizes.sm, color: AppColors.primary),
                  const SizedBox(width: Space.xs + 2),
                  Expanded(
                    child: Text(l.savedToHistory, style: t.caption.copyWith(color: AppColors.primary)),
                  ),
                ],
              ),
            ),
          SectionHeader(l.whyThisResult),
          card([for (final rs in res.reasons) BulletRow(reasonText[rs]!)]),
          const SizedBox(height: Space.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              scoreTile(l.autismSignsScore, res.autismSigns, res.autismSignsMax, Icons.forum_outlined),
              const SizedBox(width: Space.md),
              scoreTile(l.milestonesScore, res.milestones, res.milestonesMax, Icons.flag_outlined),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(Space.xs, Space.sm, Space.xs, 0),
            child: Text(l.lowerIsBetter, style: t.caption),
          ),
          // Report
          SectionHeader(l.yourReport),
          SurfaceCard(
            color: AppColors.mintSoft,
            borderColor: AppColors.mint,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const IconBadge(Icons.picture_as_pdf_outlined, background: AppColors.surface),
                    const SizedBox(width: Space.md),
                    Expanded(child: Text(l.yourReportBody, style: t.body)),
                  ],
                ),
                const SizedBox(height: Space.lg),
                FilledButton.icon(
                  onPressed: _busy ? null : () => _run(() => ReportActions.download(context, r)),
                  icon: _busy
                      ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                      : const Icon(Icons.download_rounded),
                  label: Text(l.downloadPdf),
                ),
                const SizedBox(height: Space.sm),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _busy ? null : () => _run(() => ReportActions.share(context, r)),
                        icon: const Icon(Icons.ios_share_rounded, size: 20),
                        label: Text(l.share),
                      ),
                    ),
                    const SizedBox(width: Space.sm),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _busy ? null : () => _run(() => ReportActions.printIt(context, r)),
                        icon: const Icon(Icons.print_outlined, size: 20),
                        label: Text(l.print),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SectionHeader(l.sectionBreakdown),
          card([
            for (final sc in res.sections.where((x) => x.id != 'A'))
              Padding(
                padding: const EdgeInsets.symmetric(vertical: Space.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(tr(g.sections.firstWhere((x) => x.id == sc.id).title), style: t.body.copyWith(fontWeight: FontWeight.w600)),
                        ),
                        Text(
                          '${sc.score}/${sc.max}',
                          style: const TextStyle(fontFamily: 'NotoSans', fontWeight: FontWeight.w700, color: AppColors.deep),
                        ),
                      ],
                    ),
                    const SizedBox(height: Space.xs + 2),
                    AnimatedBar(value: sc.max == 0 ? 0 : sc.score / sc.max, height: 8),
                  ],
                ),
              ),
          ]),
          SectionHeader(l.importantSigns),
          card([
            if (res.redFlagKeys.isEmpty) BulletRow(l.noRedFlags, icon: Icons.check_circle_outline_rounded, color: AppColors.primary),
            for (final k in res.redFlagKeys)
              BulletRow(tr(g.allQuestions.firstWhere((x) => x.key == k).redFlagAction), icon: Icons.flag_outlined, color: AppColors.caution),
          ]),
          SectionHeader('${l.backgroundFactors} · ${l.backgroundItemsFound('${res.backgroundKeys.length}')}'),
          card([
            Text(tr(q.backgroundNote), style: t.caption),
            if (res.backgroundKeys.isNotEmpty) const SizedBox(height: Space.md),
            for (final k in res.backgroundKeys) BulletRow(tr(g.allQuestions.firstWhere((x) => x.key == k).text)),
          ]),
          SectionHeader(
            '${l.healthCheck} · ${l.healthItemsFound('${res.healthKeys.length}', '${g.allQuestions.where((x) => x.scoredIn == 'health').length}')}',
          ),
          card([
            Text(tr(q.healthNote), style: t.caption),
            const SizedBox(height: Space.md),
            if (res.healthKeys.isEmpty) BulletRow(l.noHealthItems, icon: Icons.check_circle_outline_rounded, color: AppColors.primary),
            for (final adv in {for (final k in res.healthKeys) g.allQuestions.firstWhere((x) => x.key == k).healthAdvice}.whereType<String>())
              BulletRow(tr(adv), icon: Icons.health_and_safety_outlined, color: AppColors.primary),
          ]),
          if (res.weakDomains.isNotEmpty) ...[
            SectionHeader(l.homeTips),
            SurfaceCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  for (final (i, d) in [
                    'communication',
                    'social',
                    'sensory',
                    'routines',
                    'everyday',
                  ].where((d) => res.weakDomains.contains(d) && q.tips[d] != null).indexed) ...[
                    if (i > 0) const Divider(),
                    ExpansionTile(
                      leading: const IconBadge(Icons.spa_outlined, size: 36),
                      title: Text(tr(q.tips[d]!.title), style: t.cardTitle.copyWith(fontWeight: FontWeight.w600)),
                      childrenPadding: const EdgeInsets.fromLTRB(Space.lg, 0, Space.lg, Space.md),
                      children: [for (final tip in q.tips[d]!.tips) BulletRow(tr(tip))],
                    ),
                  ],
                ],
              ),
            ),
          ],
          if (res.zone != 'Green') ...[
            SectionHeader(l.doctorChecklist),
            card([for (final c in q.doctorChecklist) BulletRow(tr(c), icon: Icons.check_box_outline_blank_rounded, color: AppColors.primary)]),
          ],
          SectionHeader(l.recommendations),
          card([for (final rc in q.recommendations) BulletRow(tr(rc))]),
          SectionHeader(l.rescreenTitle),
          SurfaceCard(
            child: Row(
              children: [
                const IconBadge(Icons.event_repeat_rounded),
                const SizedBox(width: Space.md),
                Expanded(
                  child: Text(next, style: t.body.copyWith(fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),
          const SizedBox(height: Space.xl),
          InfoBanner(icon: Icons.info_outline_rounded, title: l.disclaimerTitle, body: tr(q.disclaimer), tone: BannerTone.warm),
        ]),
      ),
    );
  }
}

/// The four result zones in order, with the current one emphasised.
class _ZoneScale extends StatelessWidget {
  final String current;
  const _ZoneScale({required this.current});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    const zones = ['Green', 'Grey', 'Orange', 'Red'];
    final reduce = MediaQuery.of(context).disableAnimations;
    return ExcludeSemantics(
      child: Row(
        children: [
          for (final z in zones) ...[
            if (z != 'Green') const SizedBox(width: Space.xs),
            Expanded(
              child: Column(
                children: [
                  SizedBox(
                    height: 10,
                    child: Center(
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(begin: reduce || z != current ? 1 : 0, end: 1),
                        duration: reduce ? Duration.zero : const Duration(milliseconds: 700),
                        curve: Curves.easeOutBack,
                        builder: (context, k, _) => Container(
                          height: z == current ? 6 + 4 * k : 6,
                          decoration: BoxDecoration(
                            color: z == current
                                ? Color.lerp(zoneColors[z]!.withValues(alpha: 0.28), zoneColors[z], k.clamp(0, 1))
                                : zoneColors[z]!.withValues(alpha: 0.28),
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: Space.xs + 2),
                  Text(
                    zoneLabel(l, z),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: context.type.caption.copyWith(
                      fontSize: 11.5,
                      color: z == current ? AppColors.text : AppColors.textMuted,
                      fontWeight: z == current ? FontWeight.w700 : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ──────────────────────────────── History ─────────────────────────────────

class HistoryScreen extends StatefulWidget {
  /// Starts a new screening (shown in the empty state).
  final VoidCallback? onStart;
  const HistoryScreen({super.key, this.onStart});
  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String? _child;
  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final byChild = s.repo.byChild();
    if (_child != null && !byChild.containsKey(_child)) _child = null;
    final items = s.repo.history().where((r) => _child == null || r.child.childKey == _child).toList();
    String nameOf(ScreeningRecord r) => r.child.childName.isEmpty ? l.noName : r.child.childName;
    return Scaffold(
      appBar: AppBar(title: Text(l.history)),
      body: items.isEmpty && _child == null
          ? EmptyState(
              icon: Icons.history_rounded,
              title: l.historyEmptyTitle,
              body: l.historyEmpty,
              actionLabel: l.startScreening,
              onAction: widget.onStart ?? () => go(context, const ChildInfoScreen()),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(Space.page, 0, Space.page, Space.xxl),
              children: stagger([
                SizedBox(
                  height: 48,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      Padding(
                        padding: const EdgeInsetsDirectional.only(end: Space.sm),
                        child: ChoiceChip(label: Text(l.allChildren), selected: _child == null, onSelected: (_) => setState(() => _child = null)),
                      ),
                      for (final e in byChild.entries)
                        Padding(
                          padding: const EdgeInsetsDirectional.only(end: Space.sm),
                          child: ChoiceChip(
                            label: Text('${nameOf(e.value.first)} (${e.value.length})'),
                            selected: _child == e.key,
                            onSelected: (_) => setState(() => _child = e.key),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: Space.md),
                if (_child != null && (byChild[_child]?.length ?? 0) >= 2) ...[
                  SurfaceCard(
                    color: AppColors.mintSoft,
                    borderColor: AppColors.mint,
                    onTap: () => go(context, ProgressScreen(records: byChild[_child]!)),
                    child: Row(
                      children: [
                        const IconBadge(Icons.show_chart_rounded, background: AppColors.surface),
                        const SizedBox(width: Space.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(l.viewProgress, style: context.type.cardTitle),
                              Text(l.screeningsCount('${byChild[_child]!.length}'), style: context.type.caption),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
                      ],
                    ),
                  ),
                  const SizedBox(height: Space.md),
                ],
                for (final r in items) ...[
                  // Swipe a result away to delete it (asks first).
                  Dismissible(
                    key: ValueKey('h_${r.id}'),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      alignment: AlignmentDirectional.centerEnd,
                      padding: const EdgeInsetsDirectional.only(end: Space.xl),
                      decoration: BoxDecoration(color: const Color(0xFFF8E9E7), borderRadius: BorderRadius.circular(Radii.lg)),
                      child: const Icon(Icons.delete_outline_rounded, color: AppColors.destructive),
                    ),
                    confirmDismiss: (_) async =>
                        await showDialog<bool>(
                          context: context,
                          builder: (c) => AlertDialog(
                            title: Text(l.deleteConfirmTitle),
                            content: Text(l.deleteConfirmBody),
                            actions: [
                              TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l.cancel)),
                              FilledButton(
                                style: FilledButton.styleFrom(backgroundColor: AppColors.destructive),
                                onPressed: () => Navigator.pop(c, true),
                                child: Text(l.delete),
                              ),
                            ],
                          ),
                        ) ??
                        false,
                    onDismissed: (_) async {
                      await s.repo.delete(r.id);
                      s.refresh();
                    },
                    child: RecordTile(
                      record: r,
                      onTap: () async {
                        await go(context, ResultScreen(record: r));
                        if (mounted) setState(() {});
                      },
                    ),
                  ),
                  const SizedBox(height: Space.md),
                ],
              ]),
            ),
    );
  }
}

// ──────────────────────────────── Progress ────────────────────────────────

class ProgressScreen extends StatelessWidget {
  final List<ScreeningRecord> records;
  const ProgressScreen({super.key, required this.records});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = context.type;
    final sorted = [...records]..sort((a, b) => a.createdAt.compareTo(b.createdAt));
    final name = sorted.isEmpty || sorted.first.child.childName.isEmpty ? l.noName : sorted.first.child.childName;
    return Scaffold(
      appBar: AppBar(title: Text(l.progressTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(Space.page, 0, Space.page, Space.xxl),
        children: stagger([
          Text(name, style: t.cardTitle),
          Text(l.screeningsCount('${sorted.length}'), style: t.caption),
          const SizedBox(height: Space.md),
          SurfaceCard(
            padding: const EdgeInsets.fromLTRB(Space.md, Space.lg, Space.lg, Space.md),
            child: Column(
              children: [
                SizedBox(
                  height: 220,
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(begin: MediaQuery.of(context).disableAnimations ? 1 : 0, end: 1),
                      duration: MediaQuery.of(context).disableAnimations ? Duration.zero : const Duration(milliseconds: 1000),
                      curve: Curves.easeInOutCubic,
                      builder: (context, k, _) => CustomPaint(painter: _ProgressPainter(sorted, k), size: Size.infinite),
                    ),
                  ),
                ),
                const SizedBox(height: Space.sm),
                Text(l.lowerIsBetter, style: t.caption, textAlign: TextAlign.center),
              ],
            ),
          ),
          const SizedBox(height: Space.lg),
          for (final r in sorted.reversed) ...[
            RecordTile(
              record: r,
              onTap: () => go(context, ResultScreen(record: r)),
            ),
            const SizedBox(height: Space.md),
          ],
        ]),
      ),
    );
  }
}

class _ProgressPainter extends CustomPainter {
  final List<ScreeningRecord> rs;

  /// How much of the line is drawn (0..1), for the draw-in animation.
  final double progress;
  _ProgressPainter(this.rs, [this.progress = 1]);
  @override
  void paint(Canvas canvas, Size size) {
    const left = 34.0, bottom = 26.0, top = 10.0;
    final plotW = size.width - left - 8, plotH = size.height - bottom - top;
    final maxV = rs.map((r) => r.scores['developmentalMax'] ?? 25).fold<int>(1, (m, v) => v > m ? v : m).toDouble();
    final grid = Paint()
      ..color = AppColors.border
      ..strokeWidth = 1;
    void label(String text, Offset at, {TextAlign align = TextAlign.right, double width = 30}) {
      final tp = TextPainter(
        text: TextSpan(
          text: text,
          style: const TextStyle(fontFamily: 'NotoSans', fontSize: 10.5, color: AppColors.textMuted),
        ),
        textDirection: TextDirection.ltr,
        textAlign: align,
      )..layout(minWidth: width, maxWidth: width);
      tp.paint(canvas, at - Offset(align == TextAlign.center ? width / 2 : 0, tp.height / 2));
    }

    for (var i = 0; i <= 4; i++) {
      final y = top + plotH * i / 4;
      canvas.drawLine(Offset(left, y), Offset(size.width, y), grid);
      label('${(maxV * (4 - i) / 4).round()}', Offset(0, y));
    }
    final pts = <Offset>[];
    for (var i = 0; i < rs.length; i++) {
      final x = left + (rs.length == 1 ? plotW / 2 : 14 + (plotW - 28) * i / (rs.length - 1));
      final y = top + plotH - plotH * (rs[i].scores['developmental'] ?? 0) / maxV;
      pts.add(Offset(x, y));
      label(DateFormat('MMM yy').format(rs[i].createdAt), Offset(x, size.height - bottom / 2 + 4), align: TextAlign.center, width: 60);
    }
    if (pts.length > 1) {
      // Only the first [progress] of the line, ending at an interpolated point.
      final reach = progress * (pts.length - 1);
      final whole = reach.floor();
      final shown = [...pts.take(whole + 1), if (whole < pts.length - 1) Offset.lerp(pts[whole], pts[whole + 1], reach - whole)!];
      pts
        ..clear()
        ..addAll(shown);
      final fill = Path()
        ..moveTo(pts.first.dx, top + plotH)
        ..addPolygon(pts, false)
        ..lineTo(pts.last.dx, top + plotH)
        ..close();
      canvas.drawPath(fill, Paint()..color = AppColors.mint.withValues(alpha: 0.6));
      canvas.drawPath(
        Path()..addPolygon(pts, false),
        Paint()
          ..color = AppColors.primary
          ..strokeWidth = 3
          ..style = PaintingStyle.stroke
          ..strokeJoin = StrokeJoin.round,
      );
    }
    for (var i = 0; i < pts.length; i++) {
      canvas.drawCircle(pts[i], 9, Paint()..color = zoneColors[rs[i].zone] ?? AppColors.textMuted);
      canvas.drawCircle(
        pts[i],
        9,
        Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ProgressPainter old) => old.rs != rs || old.progress != progress;
}

/// Answers sit side by side only when there are two and each label fits on one line in
/// its half of the card, at the current text size. Otherwise they stack, so words never
/// break mid-way (three options, long labels, large text, narrow phones).
bool _fitsSideBySide(BuildContext context, List<String> labels, double width) {
  if (labels.length != 2) return false;
  // AnswerTile chrome: 12 px padding on each side, a 20 px radio, an 8 px gap and the border.
  const chrome = Space.md * 2 + 20 + Space.sm + 4;
  final tile = (width - Space.sm) / 2 - chrome;
  final style = context.type.body.copyWith(fontSize: 16, fontWeight: FontWeight.w600);
  final scaler = MediaQuery.textScalerOf(context);
  final dir = Directionality.of(context);
  for (final label in labels) {
    final tp = TextPainter(
      text: TextSpan(text: label, style: style),
      textDirection: dir,
      textScaler: scaler,
      maxLines: 1,
    )..layout();
    final fits = tp.width <= tile;
    tp.dispose();
    if (!fits) return false;
  }
  return true;
}

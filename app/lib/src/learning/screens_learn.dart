import 'package:flutter/material.dart';

import '../../l10n/gen/app_localizations.dart';
import '../app_state.dart';
import '../design/components.dart';
import '../design/theme.dart';
import '../design/tokens.dart';
import '../screens_main.dart' show go, CreditsFooter;
import 'catalog.dart';
import 'services.dart';

// ───────────────────────────── Visual identity ─────────────────────────────

/// Each area has its own colour and icon. None of these are result-zone colours.
class CategoryLook {
  final Color fg, soft, border;
  final IconData icon;
  const CategoryLook(this.fg, this.soft, this.border, this.icon);
}

const categoryLooks = <String, CategoryLook>{
  'bt': CategoryLook(Color(0xFF65529E), Color(0xFFF0ECF8), Color(0xFFDDD5EF), Icons.favorite_rounded),
  'ot': CategoryLook(AppColors.accentText, AppColors.accentSoft, Color(0xFFF2DFC2), Icons.back_hand_rounded),
  'st': CategoryLook(Color(0xFF276A8A), Color(0xFFE5F1F6), Color(0xFFCDE3EC), Icons.forum_rounded),
};
CategoryLook lookOf(String category) => categoryLooks[category] ?? categoryLooks['bt']!;

String categoryName(AppLocalizations l, String id) => switch (id) {
      'bt' => l.gtCatBt,
      'ot' => l.gtCatOt,
      _ => l.gtCatSt,
    };
String categoryClinical(AppLocalizations l, String id) => switch (id) {
      'bt' => l.gtCatBtClinical,
      'ot' => l.gtCatOtClinical,
      _ => l.gtCatStClinical,
    };
String concernName(AppLocalizations l, String id) => switch (id) {
      'communicate' => l.gtConcernCommunicate,
      'routines' => l.gtConcernRoutines,
      'feelings' => l.gtConcernFeelings,
      'sensory' => l.gtConcernSensory,
      'play' => l.gtConcernPlay,
      _ => l.gtConcernHelp,
    };
const concernIcons = <String, IconData>{
  'communicate': Icons.chat_bubble_outline_rounded,
  'routines': Icons.wb_sunny_outlined,
  'feelings': Icons.favorite_border_rounded,
  'sensory': Icons.hearing_rounded,
  'play': Icons.extension_outlined,
  'help': Icons.support_agent_rounded,
};
String ageName(AppLocalizations l, String id) => switch (id) {
      'toddler' => l.gtAgeToddler,
      'preschool' => l.gtAgePreschool,
      _ => l.gtAgeSchool,
    };
const ageIds = ['toddler', 'preschool', 'school'];
/// One range for neighbouring age groups: "1–3 years" + "3–5 years" reads as "1–5 years".
String agesLabel(AppLocalizations l, List<String> ages) {
  if (ages.length >= ageIds.length) return l.gtAgeAll;
  final idx = ages.map(ageIds.indexOf).where((i) => i >= 0).toList()..sort();
  if (idx.isEmpty) return '';
  final contiguous = idx.last - idx.first == idx.length - 1;
  if (idx.length == 1 || !contiguous) return idx.map((i) => ageName(l, ageIds[i])).join(' · ');
  final first = ageName(l, ageIds[idx.first]), last = ageName(l, ageIds[idx.last]);
  final a = first.indexOf('–'), b = last.indexOf('–');
  if (a < 0 || b < 0) return '$first · $last';
  return first.substring(0, a) + last.substring(b);
}
String audioName(AppLocalizations l, AudioLanguage a) => switch (a) {
      AudioLanguage.en => l.gtAudioEn,
      AudioLanguage.ur => l.gtAudioUr,
      AudioLanguage.hiUr => l.gtAudioHiUr,
      AudioLanguage.unconfirmed => l.gtAudioUnconfirmed,
    };
String clock(int seconds) => '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';

/// Guide section headings are part of the lesson text, so they follow the lesson language.
const _sectionTitles = <String, LText>{
  'objectives': LText('What you will learn', 'آپ کیا سیکھیں گے'),
  'need': LText('What you need', 'آپ کو کیا چاہیے'),
  'steps': LText('How to try it', 'کیسے کریں'),
  'observe': LText('What to notice', 'کن باتوں پر دھیان دیں'),
  'adapt': LText('Helpful changes', 'مددگار تبدیلیاں'),
  'seekHelp': LText('When to ask a professional', 'ماہر سے کب مشورہ کریں'),
  'safety': LText('Safety', 'حفاظت'),
};

/// Shows lesson text in its own language (font, line height and direction), even when the
/// interface is in another language.
class ContentScope extends StatelessWidget {
  final Widget child;
  const ContentScope({super.key, required this.child});
  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final lang = languageFor(s.lessonLanguage);
    if (lang.code == s.languageCode) return child;
    return Theme(
      data: buildTheme(lang),
      child: Directionality(textDirection: lang.rtl ? TextDirection.rtl : TextDirection.ltr, child: child),
    );
  }
}

// ──────────────────────────────── Hub ────────────────────────────────

/// The Learn tab: Grow Together, the therapy and learning centre.
class LearnHubScreen extends StatefulWidget {
  const LearnHubScreen({super.key});
  @override
  State<LearnHubScreen> createState() => _LearnHubScreenState();
}

class _LearnHubScreenState extends State<LearnHubScreen> {
  late Future<LearningCatalog> _load;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_started) {
      _started = true;
      _load = AppScope.of(context).loadCatalog();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = AppScope.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.gtName)),
      body: s.catalog != null
          ? _HubBody(catalog: s.catalog!)
          : FutureBuilder<LearningCatalog>(
              future: _load,
              builder: (context, snap) {
                if (snap.hasError) {
                  return EmptyState(
                    icon: Icons.cloud_off_rounded,
                    title: l.gtLoadError,
                    body: l.gtLoadErrorBody,
                    actionLabel: l.gtRetry,
                    onAction: () => setState(() => _load = s.loadCatalog()),
                  );
                }
                if (!snap.hasData) return const Center(child: CircularProgressIndicator());
                return _HubBody(catalog: snap.data!);
              },
            ),
    );
  }
}

class _HubBody extends StatelessWidget {
  final LearningCatalog catalog;
  const _HubBody({required this.catalog});
  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final t = context.type;
    final p = s.learning;
    final age = p.ageGroup;
    final continueIds = p.inProgress.where((id) => catalog.lesson(id) != null).take(2).toList();
    final recent = p.recent.where((id) => catalog.lesson(id) != null && !continueIds.contains(id)).take(3).toList();
    final suggested = age == null
        ? const <Lesson>[]
        : (catalog.filter(LessonFilter(ages: {age})).where((x) => x.level == 'start').toList()
              ..sort((a, b) => (a.isVideo ? 1 : 0).compareTo(b.isVideo ? 1 : 0)))
            .take(3)
            .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(Space.page, Space.xs, Space.page, Space.xxl),
      children: stagger([
        // Hero
        Container(
          decoration: BoxDecoration(color: AppColors.mint, borderRadius: BorderRadius.circular(Radii.xl)),
          padding: const EdgeInsets.fromLTRB(Space.xl, Space.lg, Space.xl, Space.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(child: FloatingArt(amplitude: 4, child: Illustration('learn_hub', height: 150))),
              const SizedBox(height: Space.md),
              Semantics(header: true, child: Text(l.gtSubtitle, style: t.title)),
              const SizedBox(height: Space.xs),
              Text(l.gtHeroBody, style: t.body),
              const SizedBox(height: Space.lg),
              _SearchLauncher(onTap: () => go(context, const BrowseScreen(focusSearch: true))),
            ],
          ),
        ),
        // Continue watching
        if (continueIds.isNotEmpty) ...[
          SectionHeader(l.gtContinue),
          for (final id in continueIds) ...[
            LessonCard(lesson: catalog.lesson(id)!, resumeAt: p.position(id)),
            const SizedBox(height: Space.sm),
          ],
        ],
        // Concerns
        SectionHeader(l.gtHelpWith),
        _ConcernGrid(catalog: catalog),
        // Areas
        SectionHeader(l.gtExplore),
        for (final c in catalog.categories) ...[
          CategoryCard(category: c, catalog: catalog),
          const SizedBox(height: Space.md),
        ],
        // Age path
        SectionHeader(l.gtChildAge),
        Text(l.gtChildAgeHint, style: t.caption),
        const SizedBox(height: Space.md),
        Wrap(
          spacing: Space.sm,
          runSpacing: Space.sm,
          children: [
            for (final a in ageIds)
              ChoiceChip(
                key: Key('age_$a'),
                label: Text(ageName(l, a)),
                selected: age == a,
                onSelected: (v) => p.setAgeGroup(v ? a : null),
              ),
          ],
        ),
        if (suggested.isNotEmpty) ...[
          SectionHeader(l.gtSuggestedFor(ageName(l, age!)),
              actionLabel: l.gtAll, onAction: () => go(context, BrowseScreen(initial: LessonFilter(ages: {age})))),
          for (final x in suggested) ...[LessonCard(lesson: x), const SizedBox(height: Space.sm)],
        ],
        // Personal
        SectionHeader(l.gtMyLearning),
        RowGroup(
          children: [
            ListRow(
              key: const Key('open_saved'),
              icon: Icons.bookmark_outline_rounded,
              title: l.gtSaved,
              subtitle: '${p.savedOrdered.where((id) => catalog.lesson(id) != null).length}',
              onTap: () => go(context, const SavedScreen()),
            ),
            ListRow(
              key: const Key('open_progress'),
              icon: Icons.insights_rounded,
              title: l.gtProgress,
              subtitle: l.gtDoneOf(p.done.where((id) => catalog.lesson(id) != null).length, catalog.lessons.length),
              onTap: () => go(context, const MyLearningScreen()),
            ),
          ],
        ),
        if (recent.isNotEmpty) ...[
          SectionHeader(l.gtRecent),
          for (final id in recent) ...[LessonCard(lesson: catalog.lesson(id)!), const SizedBox(height: Space.sm)],
        ],
        // Autism information (the original Learn content)
        SectionHeader(l.aboutAutism),
        SurfaceCard(
          key: const Key('open_autism'),
          color: AppColors.mintSoft,
          borderColor: AppColors.mint,
          onTap: () => go(context, const AutismInfoScreen()),
          child: Row(
            children: [
              const IconBadge(Icons.auto_stories_rounded, size: 48, background: AppColors.mint),
              const SizedBox(width: Space.lg),
              Expanded(child: Text(l.learnTeaserBody, style: t.body.copyWith(color: AppColors.text))),
              const Icon(Icons.chevron_right_rounded, color: AppColors.primary),
            ],
          ),
        ),
        // Lesson text language
        SectionHeader(l.gtLessonText),
        const LessonLanguagePicker(),
        if (s.languageCode != 'en' && s.languageCode != 'ur') ...[
          const SizedBox(height: Space.sm),
          Text(l.gtLessonTextNote, style: t.caption),
        ],
        const SizedBox(height: Space.xl),
        InfoBanner(icon: Icons.info_outline_rounded, title: l.gtDisclaimerTitle, body: l.gtDisclaimerBody, tone: BannerTone.warm),
        const SizedBox(height: Space.md),
        InfoBanner(icon: Icons.lock_outline_rounded, body: l.privacyBody),
        const SizedBox(height: Space.lg),
        Center(
          child: Text(
            'Grow Awareness · ${s.questionnaire.version} · content ${catalog.contentVersion}',
            style: const TextStyle(fontFamily: 'NotoSans', fontSize: 11.5, color: AppColors.textMuted),
          ),
        ),
        const SizedBox(height: Space.lg),
        const CreditsFooter(),
      ]),
    );
  }
}

class _SearchLauncher extends StatelessWidget {
  final VoidCallback onTap;
  const _SearchLauncher({required this.onTap});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Semantics(
      button: true,
      label: l.gtSearchHint,
      excludeSemantics: true,
      child: Material(
        key: const Key('hub_search'),
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(Radii.pill),
        child: InkWell(
          borderRadius: BorderRadius.circular(Radii.pill),
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: kTouchTarget),
            padding: const EdgeInsets.symmetric(horizontal: Space.lg),
            child: Row(
              children: [
                const Icon(Icons.search_rounded, color: AppColors.primary),
                const SizedBox(width: Space.md),
                Expanded(child: Text(l.gtSearchHint, style: context.type.body.copyWith(color: AppColors.textMuted))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ConcernGrid extends StatelessWidget {
  final LearningCatalog catalog;
  const _ConcernGrid({required this.catalog});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return LayoutBuilder(
      builder: (context, box) {
        final cols = box.maxWidth > 560 ? 3 : 2;
        final w = (box.maxWidth - Space.sm * (cols - 1)) / cols;
        return Wrap(
          spacing: Space.sm,
          runSpacing: Space.sm,
          children: [
            for (final c in catalog.concerns)
              SizedBox(
                width: w,
                child: SurfaceCard(
                  key: Key('concern_${c.id}'),
                  padding: const EdgeInsets.all(Space.md),
                  onTap: () => go(context, BrowseScreen(initial: LessonFilter(concerns: {c.id}), title: concernName(l, c.id))),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 84),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        IconBadge(concernIcons[c.id] ?? Icons.help_outline_rounded, size: 36, background: AppColors.mintSoft),
                        const SizedBox(height: Space.sm),
                        Text(concernName(l, c.id), style: context.type.body.copyWith(fontWeight: FontWeight.w700, fontSize: 14.5)),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// A large card for one area (BT, OT or ST).
class CategoryCard extends StatelessWidget {
  final LearnCategory category;
  final LearningCatalog catalog;
  const CategoryCard({super.key, required this.category, required this.catalog});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = context.type;
    final look = lookOf(category.id);
    final all = catalog.inCategory(category.id);
    final videos = all.where((x) => x.isVideo).length;
    final done = AppScope.of(context).learning.done;
    final finished = all.where((x) => done.contains(x.id)).length;
    return SurfaceCard(
      key: Key('cat_${category.id}'),
      color: look.soft,
      borderColor: look.border,
      padding: EdgeInsets.zero,
      onTap: () => go(context, CategoryScreen(categoryId: category.id)),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(Space.lg, Space.lg, Space.sm, Space.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ShortBadge(category.short, look),
                  const SizedBox(height: Space.sm),
                  Text(categoryName(l, category.id), style: t.cardTitle.copyWith(color: AppColors.text, fontSize: 17.5)),
                  Text(categoryClinical(l, category.id), style: t.caption.copyWith(color: look.fg)),
                  const SizedBox(height: Space.sm),
                  Text(l.gtLessonCount(videos, all.length - videos), style: t.caption),
                  if (finished > 0) ...[
                    const SizedBox(height: Space.sm),
                    AnimatedBar(value: finished / all.length, color: look.fg, background: Colors.white),
                  ],
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: Space.md),
            child: Illustration(category.illustration, height: 104),
          ),
        ],
      ),
    );
  }
}

class _ShortBadge extends StatelessWidget {
  final String text;
  final CategoryLook look;
  const _ShortBadge(this.text, this.look);
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: Space.sm, vertical: 2),
        decoration: BoxDecoration(color: look.fg, borderRadius: BorderRadius.circular(Radii.sm)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(look.icon, size: 13, color: Colors.white),
            const SizedBox(width: Space.xs),
            Text(text, style: const TextStyle(fontFamily: 'NotoSans', fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white, height: 1.4)),
          ],
        ),
      );
}

/// Switch between English and Urdu lesson text.
class LessonLanguagePicker extends StatelessWidget {
  const LessonLanguagePicker({super.key});
  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    return SegmentedButton<String>(
      key: const Key('lesson_lang'),
      segments: const [
        ButtonSegment(value: 'en', label: Text('English', style: TextStyle(fontFamily: 'NotoSans'))),
        ButtonSegment(value: 'ur', label: Text('اردو', style: TextStyle(fontFamily: 'NotoNastaliqUrdu', height: 1.6))),
      ],
      selected: {s.lessonLanguage},
      showSelectedIcon: false,
      onSelectionChanged: (v) => s.learning.setTextLanguage(v.first),
    );
  }
}

// ─────────────────────────────── Lesson card ───────────────────────────────

class LessonCard extends StatelessWidget {
  final Lesson lesson;
  final int resumeAt;
  const LessonCard({super.key, required this.lesson, this.resumeAt = 0});
  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final t = context.type;
    final look = lookOf(lesson.category);
    final lang = s.lessonLanguage;
    final saved = s.learning.isSaved(lesson.id);
    final done = s.learning.isDone(lesson.id);
    final v = lesson.video;
    final meta = [
      lesson.isVideo ? l.gtVideo : l.gtGuide,
      if (v != null) audioName(l, v.audio),
      agesLabel(l, lesson.ages),
    ].join(' · ');
    return SurfaceCard(
      key: Key('lesson_${lesson.id}'),
      padding: const EdgeInsetsDirectional.fromSTEB(Space.md, Space.md, Space.xs, Space.md),
      onTap: () => go(context, LessonScreen(lessonId: lesson.id)),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(color: look.soft, borderRadius: BorderRadius.circular(Radii.md)),
            child: Icon(lesson.isVideo ? Icons.play_circle_fill_rounded : Icons.checklist_rounded, color: look.fg, size: 28),
          ),
          const SizedBox(width: Space.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ContentScope(
                  child: Builder(
                    builder: (context) => Text(
                      lesson.title.resolve(lang),
                      style: context.type.cardTitle.copyWith(fontSize: 15.5),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                const SizedBox(height: Space.xxs),
                Text(resumeAt > 0 ? '${l.gtResumeAt(clock(resumeAt))} · $meta' : meta, style: t.caption, maxLines: 2, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          if (done)
            Padding(
              padding: const EdgeInsetsDirectional.only(start: Space.xs),
              child: Semantics(label: l.gtDone, child: const Icon(Icons.check_circle_rounded, color: AppColors.primary, size: 22)),
            ),
          IconButton(
            key: Key('save_${lesson.id}'),
            tooltip: saved ? l.gtUnsave : l.gtSave,
            onPressed: () => s.learning.toggleSaved(lesson.id),
            icon: Icon(saved ? Icons.bookmark_rounded : Icons.bookmark_outline_rounded, color: saved ? look.fg : AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────── Category ───────────────────────────────

class CategoryScreen extends StatefulWidget {
  final String categoryId;
  const CategoryScreen({super.key, required this.categoryId});
  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  LessonType? _type;
  AudioLanguage? _audio;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final t = context.type;
    final catalog = s.catalog!;
    final c = catalog.category(widget.categoryId);
    final look = lookOf(c.id);
    final lang = s.lessonLanguage;
    bool keep(Lesson x) {
      if (_type != null && x.type != _type) return false;
      if (_audio != null && (!x.isVideo || x.video!.audio != _audio)) return false;
      return true;
    }

    final topics = catalog.topicsOf(c.id);
    return Scaffold(
      appBar: AppBar(title: Text(categoryName(l, c.id))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(Space.page, Space.xs, Space.page, Space.xxl),
        children: [
          Container(
            decoration: BoxDecoration(color: look.soft, borderRadius: BorderRadius.circular(Radii.xl), border: Border.all(color: look.border)),
            padding: const EdgeInsets.fromLTRB(Space.xl, Space.lg, Space.xl, Space.xl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: Illustration(c.illustration, height: 140)),
                const SizedBox(height: Space.md),
                _ShortBadge(c.short, look),
                const SizedBox(height: Space.sm),
                Semantics(header: true, child: Text(categoryName(l, c.id), style: t.title)),
                Text(categoryClinical(l, c.id), style: t.caption.copyWith(color: look.fg)),
                const SizedBox(height: Space.sm),
                ContentScope(child: Builder(builder: (context) => Text(c.tagline.resolve(lang), style: context.type.body))),
              ],
            ),
          ),
          const SizedBox(height: Space.lg),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final (key, label, type, audio) in [
                  ('all', l.gtAll, null, null),
                  ('guide', l.gtGuides, LessonType.guide, null),
                  ('video', l.gtVideos, LessonType.video, null),
                  ('ur', '${l.gtVideos}: ${l.gtAudioUr}', LessonType.video, AudioLanguage.ur),
                  ('en', '${l.gtVideos}: ${l.gtAudioEn}', LessonType.video, AudioLanguage.en),
                ])
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: Space.sm),
                    child: ChoiceChip(
                      key: Key('catfilter_$key'),
                      label: Text(label),
                      selected: _type == type && _audio == audio,
                      onSelected: (_) => setState(() {
                        _type = type;
                        _audio = audio;
                      }),
                    ),
                  ),
              ],
            ),
          ),
          for (final topic in topics)
            if (catalog.inTopic(topic.id).where(keep).isNotEmpty) ...[
              ContentScope(
                child: Builder(builder: (context) => SectionHeader(topic.title.resolve(lang))),
              ),
              for (final x in catalog.inTopic(topic.id).where(keep)) ...[LessonCard(lesson: x), const SizedBox(height: Space.sm)],
            ],
          if (catalog.inCategory(c.id).where(keep).isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: Space.xxl),
              child: Text(l.gtNoResults, textAlign: TextAlign.center, style: t.body.copyWith(color: AppColors.textMuted)),
            ),
          const SizedBox(height: Space.lg),
          InfoBanner(icon: Icons.info_outline_rounded, title: l.gtDisclaimerTitle, body: l.gtDisclaimerBody, tone: BannerTone.warm),
        ],
      ),
    );
  }
}

// ──────────────────────────────── Lesson ────────────────────────────────

class LessonScreen extends StatefulWidget {
  final String lessonId;
  const LessonScreen({super.key, required this.lessonId});
  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  bool _marked = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_marked) {
      _marked = true;
      final s = AppScope.of(context);
      WidgetsBinding.instance.addPostFrameCallback((_) => s.learning.markOpened(widget.lessonId));
    }
  }

  Future<void> _open(BuildContext context, String url) async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    var ok = false;
    try {
      ok = await LearnServices.openExternal(Uri.parse(url));
    } catch (_) {}
    if (!ok) messenger.showSnackBar(SnackBar(content: Text(l.gtLinkFailed)));
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final t = context.type;
    final catalog = s.catalog!;
    final x = catalog.lesson(widget.lessonId)!;
    final look = lookOf(x.category);
    final lang = s.lessonLanguage;
    final saved = s.learning.isSaved(x.id);
    final done = s.learning.isDone(x.id);
    final v = x.video;
    final related = x.related.map(catalog.lesson).whereType<Lesson>().toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName(l, x.category)),
        actions: [
          IconButton(
            key: const Key('lesson_save'),
            tooltip: saved ? l.gtUnsave : l.gtSave,
            onPressed: () => s.learning.toggleSaved(x.id),
            icon: Icon(saved ? Icons.bookmark_rounded : Icons.bookmark_outline_rounded, color: saved ? look.fg : null),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(Space.page, Space.xs, Space.page, Space.xxl),
        children: [
          Wrap(
            spacing: Space.sm,
            runSpacing: Space.sm,
            children: [
              _ShortBadge(catalog.category(x.category).short, look),
              Pill(x.isVideo ? l.gtVideo : l.gtGuide,
                  icon: x.isVideo ? Icons.play_circle_outline_rounded : Icons.checklist_rounded, color: look.fg, background: look.soft),
              Pill(agesLabel(l, x.ages), icon: Icons.cake_outlined, color: look.fg, background: look.soft),
              if (x.level == 'start') Pill(l.gtBeginner, icon: Icons.flag_outlined, color: look.fg, background: look.soft),
              if (x.level != 'start') Pill(l.gtNext, icon: Icons.trending_up_rounded, color: look.fg, background: look.soft),
            ],
          ),
          const SizedBox(height: Space.md),
          ContentScope(
            child: Builder(
              builder: (context) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(header: true, child: Text(x.title.resolve(lang), style: context.type.title)),
                ],
              ),
            ),
          ),
          const SizedBox(height: Space.lg),
          if (v != null) ...[
            LessonVideoPanel(lesson: x),
            const SizedBox(height: Space.lg),
          ],
          ContentScope(child: Builder(builder: (context) => Text(x.summary.resolve(lang), style: context.type.body.copyWith(fontSize: 16)))),
          const SizedBox(height: Space.lg),
          InfoBanner(icon: Icons.medical_information_outlined, title: l.gtReviewPending, body: l.gtReviewBody, tone: BannerTone.warm),
          if (x.safety != null) ...[
            const SizedBox(height: Space.md),
            ContentScope(
              child: Builder(
                builder: (context) => InfoBanner(
                  icon: Icons.health_and_safety_outlined,
                  title: _sectionTitles['safety']!.resolve(lang),
                  body: x.safety!.resolve(lang),
                  tone: BannerTone.caution,
                ),
              ),
            ),
          ],
          if (x.guide != null) ...[
            const SizedBox(height: Space.md),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Pill(l.gtAtHome, icon: Icons.home_outlined, color: AppColors.primary, background: AppColors.mintSoft),
            ),
            ContentScope(child: _GuideSections(guide: x.guide!, look: look)),
          ],
          if (v != null) ...[
            SectionHeader(l.gtAboutVideo, key: const Key('about_video')),
            _VideoFacts(video: v),
          ],
          if (related.isNotEmpty) ...[
            SectionHeader(l.gtRelated),
            for (final r in related) ...[LessonCard(lesson: r), const SizedBox(height: Space.sm)],
          ],
          SectionHeader(l.gtSources),
          Text(x.isVideo ? l.gtAttributionVideo : l.gtAttributionGuide, style: t.caption),
          const SizedBox(height: Space.sm),
          RowGroup(
            children: [
              for (final src in x.sources)
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: ListRow(
                    icon: Icons.open_in_new_rounded,
                    title: src.title,
                    subtitle: '${src.organization} · ${Uri.parse(src.url).host}',
                    onTap: () => _open(context, src.url),
                  ),
                ),
            ],
          ),
          const SizedBox(height: Space.xs),
          Text(l.gtExternalLink, style: t.caption),
        ],
      ),
      bottomNavigationBar: BottomActionBar(
        children: [
          if (v != null) ...[
            Expanded(
              child: OutlinedButton.icon(
                key: const Key('open_youtube'),
                onPressed: () => _open(context, v.url),
                icon: const Icon(Icons.open_in_new_rounded, size: 18),
                label: Text(l.gtOpenYoutube, textAlign: TextAlign.center),
              ),
            ),
            const SizedBox(width: Space.sm),
          ],
          Expanded(
            child: done
                ? FilledButton.tonalIcon(
                    key: const Key('mark_done'),
                    onPressed: () => s.learning.setDone(x.id, false),
                    icon: const Icon(Icons.check_circle_rounded, size: 20),
                    label: Text(l.gtDone),
                  )
                : FilledButton.icon(
                    key: const Key('mark_done'),
                    onPressed: () => s.learning.setDone(x.id, true),
                    icon: const Icon(Icons.check_rounded, size: 20),
                    label: Text(l.gtMarkDone, textAlign: TextAlign.center),
                  ),
          ),
        ],
      ),
    );
  }
}

class _GuideSections extends StatelessWidget {
  final GuideBody guide;
  final CategoryLook look;
  const _GuideSections({required this.guide, required this.look});
  @override
  Widget build(BuildContext context) {
    final lang = AppScope.of(context).lessonLanguage;
    final t = context.type;
    final sections = <(String, List<String>, IconData)>[
      ('objectives', guide.objectives.resolve(lang), Icons.lightbulb_outline_rounded),
      ('need', guide.need.resolve(lang), Icons.inventory_2_outlined),
      ('steps', guide.steps.resolve(lang), Icons.format_list_numbered_rounded),
      ('observe', guide.observe.resolve(lang), Icons.visibility_outlined),
      ('adapt', guide.adapt.resolve(lang), Icons.tune_rounded),
      ('seekHelp', guide.seekHelp.resolve(lang), Icons.support_agent_rounded),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (key, items, icon) in sections)
          if (items.isNotEmpty) ...[
            const SizedBox(height: Space.lg),
            SurfaceCard(
              key: Key('section_$key'),
              color: key == 'seekHelp' ? AppColors.mintSoft : AppColors.surface,
              borderColor: key == 'seekHelp' ? AppColors.mint : AppColors.border,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(icon, color: look.fg, size: IconSizes.md),
                      const SizedBox(width: Space.sm),
                      Expanded(child: Semantics(header: true, child: Text(_sectionTitles[key]!.resolve(lang), style: t.cardTitle))),
                    ],
                  ),
                  const SizedBox(height: Space.md),
                  if (key == 'steps')
                    for (final (i, step) in items.indexed) _NumberedStep(index: i + 1, text: step, color: look.fg, bg: look.soft)
                  else
                    for (final item in items) BulletRow(item, color: look.fg),
                ],
              ),
            ),
          ],
      ],
    );
  }
}

class _NumberedStep extends StatelessWidget {
  final int index;
  final String text;
  final Color color, bg;
  const _NumberedStep({required this.index, required this.text, required this.color, required this.bg});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: Space.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
              child: Text('$index', style: TextStyle(fontFamily: 'NotoSans', fontWeight: FontWeight.w700, fontSize: 13, color: color, height: 1)),
            ),
            const SizedBox(width: Space.md),
            Expanded(child: Text(text, style: context.type.body)),
          ],
        ),
      );
}

class _VideoFacts extends StatelessWidget {
  final VideoInfo video;
  const _VideoFacts({required this.video});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = context.type;
    final confirmed = video.audio != AudioLanguage.unconfirmed && video.audioConfidence != 'low';
    Widget fact(String label, Widget value) => Padding(
          padding: const EdgeInsets.only(bottom: Space.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text(label, style: t.label.copyWith(color: AppColors.textMuted)), const SizedBox(height: 2), value],
          ),
        );
    Widget ltr(String s, {TextStyle? style}) => Directionality(
          textDirection: TextDirection.ltr,
          child: Text(s, style: style ?? const TextStyle(fontFamily: 'NotoSans', fontSize: 14.5, height: 1.4, color: AppColors.text)),
        );
    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          fact(l.gtMadeBy, Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            ltr(video.organization, style: const TextStyle(fontFamily: 'NotoSans', fontSize: 15, fontWeight: FontWeight.w700, height: 1.4, color: AppColors.text)),
            ltr(video.credential, style: const TextStyle(fontFamily: 'NotoSans', fontSize: 13, height: 1.4, color: AppColors.textMuted)),
          ])),
          fact(l.gtOriginalTitle, Text(video.originalTitle, style: const TextStyle(fontFamily: 'NotoSans', fontFamilyFallback: ['NotoNastaliqUrdu'], fontSize: 14.5, height: 1.5, color: AppColors.text))),
          fact(
            l.gtSpokenIn,
            Row(
              children: [
                Icon(confirmed ? Icons.record_voice_over_outlined : Icons.help_outline_rounded, size: 18, color: AppColors.textMuted),
                const SizedBox(width: Space.xs),
                Flexible(child: Text(confirmed ? audioName(l, video.audio) : '${audioName(l, video.audio)} · ${l.gtAudioUnconfirmed}', style: t.body)),
              ],
            ),
          ),
          Text('YouTube · ${video.channel}', style: const TextStyle(fontFamily: 'NotoSans', fontSize: 12, color: AppColors.textMuted)),
        ],
      ),
    );
  }
}

// ───────────────────────────── Video panel ─────────────────────────────

enum _VideoState { idle, checking, offline, playing, problem }

/// Poster first: nothing is requested from YouTube until the parent presses play.
class LessonVideoPanel extends StatefulWidget {
  final Lesson lesson;
  const LessonVideoPanel({super.key, required this.lesson});
  @override
  State<LessonVideoPanel> createState() => _LessonVideoPanelState();
}

class _LessonVideoPanelState extends State<LessonVideoPanel> {
  _VideoState _state = _VideoState.idle;
  int _start = 0;

  Future<void> _play() async {
    final p = AppScope.of(context).learning;
    setState(() => _state = _VideoState.checking);
    final online = await LearnServices.isOnline();
    if (!mounted) return;
    setState(() {
      _start = p.position(widget.lesson.id);
      _state = online ? _VideoState.playing : _VideoState.offline;
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final look = lookOf(widget.lesson.category);
    final id = widget.lesson.id;
    final resume = s.learning.position(id);
    final Widget inner = switch (_state) {
      _VideoState.playing => LearnServices.playerBuilder(
          context,
          videoId: widget.lesson.video!.id,
          startSeconds: _start,
          onPosition: (sec) => s.learning.savePosition(id, sec),
          onEnded: () async {
            await s.learning.savePosition(id, 0);
            await s.learning.setDone(id, true);
          },
          onProblem: (_) {
            if (mounted) setState(() => _state = _VideoState.problem);
          },
        ),
      _VideoState.offline => _VideoMessage(
          key: const Key('video_offline'),
          icon: Icons.wifi_off_rounded,
          title: l.gtOffline,
          body: l.gtOfflineBody,
          action: l.gtRetry,
          onAction: _play,
          look: look,
        ),
      _VideoState.problem => _VideoMessage(
          key: const Key('video_problem'),
          icon: Icons.ondemand_video_rounded,
          title: l.gtCantPlay,
          body: l.gtCantPlayBody,
          look: look,
        ),
      _ => _Poster(
          lesson: widget.lesson,
          busy: _state == _VideoState.checking,
          onPlay: _play,
          resumeLabel: resume > 0 ? l.gtResumeAt(clock(resume)) : null,
        ),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(Radii.lg),
          child: ColoredBox(
            color: look.soft,
            // Messages size to their text (large text, Nastaliq); the poster and player keep 16:9.
            child: _state == _VideoState.offline || _state == _VideoState.problem ? inner : AspectRatio(aspectRatio: 16 / 9, child: inner),
          ),
        ),
        const SizedBox(height: Space.sm),
        Row(
          children: [
            const Icon(Icons.shield_outlined, size: 15, color: AppColors.textMuted),
            const SizedBox(width: Space.xs),
            Expanded(child: Text(l.gtPlayNote, style: context.type.caption)),
          ],
        ),
      ],
    );
  }
}

class _Poster extends StatelessWidget {
  final Lesson lesson;
  final bool busy;
  final VoidCallback onPlay;
  final String? resumeLabel;
  const _Poster({required this.lesson, required this.busy, required this.onPlay, this.resumeLabel});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final look = lookOf(lesson.category);
    final illus = AppScope.of(context).catalog!.category(lesson.category).illustration;
    return Semantics(
      button: true,
      label: resumeLabel ?? l.gtPlay,
      excludeSemantics: true,
      child: InkWell(
        key: const Key('video_play'),
        onTap: busy ? null : onPlay,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Padding(padding: const EdgeInsets.all(Space.lg), child: Opacity(opacity: 0.55, child: Illustration(illus))),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 68,
                    height: 68,
                    decoration: BoxDecoration(color: look.fg, shape: BoxShape.circle, boxShadow: Elevations.raised),
                    child: busy
                        ? const Padding(padding: EdgeInsets.all(22), child: CircularProgressIndicator(strokeWidth: 3, color: Colors.white))
                        : const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 40),
                  ),
                  const SizedBox(height: Space.sm),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: Space.md, vertical: Space.xs),
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.92), borderRadius: BorderRadius.circular(Radii.pill)),
                    child: Text(resumeLabel ?? l.gtPlay, style: context.type.label.copyWith(color: look.fg)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VideoMessage extends StatelessWidget {
  final IconData icon;
  final String title, body;
  final String? action;
  final VoidCallback? onAction;
  final CategoryLook look;
  const _VideoMessage({super.key, required this.icon, required this.title, required this.body, this.action, this.onAction, required this.look});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.all(Space.lg),
        child: Column(
          children: [
            Icon(icon, color: look.fg, size: 32),
            const SizedBox(height: Space.sm),
            Text(title, textAlign: TextAlign.center, style: context.type.cardTitle),
            Text(body, textAlign: TextAlign.center, style: context.type.caption.copyWith(color: AppColors.text)),
            if (action != null) ...[
              const SizedBox(height: Space.sm),
              TextButton.icon(key: const Key('video_retry'), onPressed: onAction, icon: const Icon(Icons.refresh_rounded), label: Text(action!)),
            ],
          ],
        ),
      );
}

// ─────────────────────────────── Browse ───────────────────────────────

/// Search and filters across all lessons.
class BrowseScreen extends StatefulWidget {
  final LessonFilter initial;
  final bool focusSearch;
  final String? title;
  const BrowseScreen({super.key, this.initial = const LessonFilter(), this.focusSearch = false, this.title});
  @override
  State<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends State<BrowseScreen> {
  late LessonFilter _f = widget.initial;
  late final _q = TextEditingController(text: widget.initial.query);

  @override
  void dispose() {
    _q.dispose();
    super.dispose();
  }

  Set<T> _toggle<T>(Set<T> set, T v) => set.contains(v) ? ({...set}..remove(v)) : {...set, v};

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final t = context.type;
    final catalog = s.catalog!;
    final results = catalog.filter(_f, saved: s.learning.saved);

    Widget group(String title, List<Widget> chips) => Padding(
          padding: const EdgeInsets.only(top: Space.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: t.label.copyWith(color: AppColors.textMuted)),
              const SizedBox(height: Space.xs),
              Wrap(spacing: Space.sm, runSpacing: Space.xs, children: chips),
            ],
          ),
        );
    FilterChip chip(String key, String label, bool on, VoidCallback tap) =>
        FilterChip(key: Key('f_$key'), label: Text(label), selected: on, onSelected: (_) => tap());

    return Scaffold(
      appBar: AppBar(title: Text(widget.title ?? l.gtSearchHint)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(Space.page, Space.xs, Space.page, Space.xxl),
        children: [
          TextField(
            key: const Key('search_field'),
            controller: _q,
            autofocus: widget.focusSearch,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: l.gtSearchHint,
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _q.text.isEmpty
                  ? null
                  : IconButton(
                      tooltip: l.gtClear,
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => setState(() {
                        _q.clear();
                        _f = _f.copyWith(query: '');
                      }),
                    ),
            ),
            onChanged: (v) => setState(() => _f = _f.copyWith(query: v)),
          ),
          ExpansionTile(
            key: const Key('filters'),
            tilePadding: EdgeInsets.zero,
            childrenPadding: const EdgeInsets.only(bottom: Space.md),
            initiallyExpanded: !widget.focusSearch && widget.initial.isEmpty,
            title: Text(_f.activeCount == 0 ? l.gtFilters : '${l.gtFilters} (${_f.activeCount})', style: t.cardTitle),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              group(l.gtArea, [
                for (final c in catalog.categories)
                  chip('cat_${c.id}', '${c.short} · ${categoryName(l, c.id)}', _f.categories.contains(c.id),
                      () => setState(() => _f = _f.copyWith(categories: _toggle(_f.categories, c.id)))),
              ]),
              group(l.gtHelpTopic, [
                for (final c in catalog.concerns)
                  chip('concern_${c.id}', concernName(l, c.id), _f.concerns.contains(c.id),
                      () => setState(() => _f = _f.copyWith(concerns: _toggle(_f.concerns, c.id)))),
              ]),
              group(l.gtAge, [
                for (final a in ageIds)
                  chip('age_$a', ageName(l, a), _f.ages.contains(a), () => setState(() => _f = _f.copyWith(ages: _toggle(_f.ages, a)))),
              ]),
              group(l.gtType, [
                chip('type_guide', l.gtGuides, _f.type == LessonType.guide,
                    () => setState(() => _f = _f.type == LessonType.guide ? _f.copyWith(clearType: true) : _f.copyWith(type: LessonType.guide))),
                chip('type_video', l.gtVideos, _f.type == LessonType.video,
                    () => setState(() => _f = _f.type == LessonType.video ? _f.copyWith(clearType: true) : _f.copyWith(type: LessonType.video))),
                chip('saved', l.gtSavedOnly, _f.savedOnly, () => setState(() => _f = _f.copyWith(savedOnly: !_f.savedOnly))),
              ]),
              group(l.gtAudio, [
                for (final a in [AudioLanguage.ur, AudioLanguage.en, AudioLanguage.hiUr])
                  chip('audio_${a.name}', audioName(l, a), _f.audio.contains(a), () => setState(() => _f = _f.copyWith(audio: _toggle(_f.audio, a)))),
              ]),
            ],
          ),
          Row(
            children: [
              Expanded(child: Text(l.gtResults(results.length), key: const Key('result_count'), style: t.label)),
              if (!_f.isEmpty)
                TextButton(
                  key: const Key('clear_filters'),
                  onPressed: () => setState(() {
                    _q.clear();
                    _f = const LessonFilter();
                  }),
                  child: Text(l.gtClear),
                ),
            ],
          ),
          const SizedBox(height: Space.sm),
          if (results.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: Space.xl),
              child: Column(
                children: [
                  const Icon(Icons.search_off_rounded, size: IconSizes.xl, color: AppColors.sage),
                  const SizedBox(height: Space.sm),
                  Text(l.gtNoResults, style: t.section),
                  Text(l.gtNoResultsBody, textAlign: TextAlign.center, style: t.caption),
                ],
              ),
            )
          else
            for (final x in results) ...[LessonCard(lesson: x), const SizedBox(height: Space.sm)],
        ],
      ),
    );
  }
}

// ─────────────────────────── Saved & progress ───────────────────────────

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final catalog = s.catalog!;
    final saved = s.learning.savedOrdered.map(catalog.lesson).whereType<Lesson>().toList();
    return Scaffold(
      appBar: AppBar(title: Text(l.gtSaved)),
      body: saved.isEmpty
          ? EmptyState(icon: Icons.bookmark_outline_rounded, title: l.gtEmptySaved, body: l.gtEmptySavedBody)
          : ListView(
              padding: const EdgeInsets.fromLTRB(Space.page, Space.sm, Space.page, Space.xxl),
              children: [for (final x in saved) ...[LessonCard(lesson: x), const SizedBox(height: Space.sm)]],
            ),
    );
  }
}

class MyLearningScreen extends StatelessWidget {
  const MyLearningScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final t = context.type;
    final catalog = s.catalog!;
    final p = s.learning;
    List<Lesson> ids(Iterable<String> v) => v.map(catalog.lesson).whereType<Lesson>().toList();
    final going = ids(p.inProgress);
    final done = ids(p.done);
    final recent = ids(p.recent);
    final saved = ids(p.savedOrdered);
    final empty = going.isEmpty && done.isEmpty && recent.isEmpty && saved.isEmpty;
    return Scaffold(
      appBar: AppBar(title: Text(l.gtMyLearning)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(Space.page, Space.xs, Space.page, Space.xxl),
        children: [
          SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.gtProgress, style: t.section),
                const SizedBox(height: Space.md),
                for (final c in catalog.categories) ...[
                  Builder(builder: (context) {
                    final all = catalog.inCategory(c.id);
                    final n = all.where((x) => p.done.contains(x.id)).length;
                    final look = lookOf(c.id);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: Space.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              _ShortBadge(c.short, look),
                              const SizedBox(width: Space.sm),
                              Expanded(child: Text(categoryName(l, c.id), style: t.body.copyWith(fontWeight: FontWeight.w600))),
                              Text(l.gtDoneOf(n, all.length), style: t.caption),
                            ],
                          ),
                          const SizedBox(height: Space.xs),
                          AnimatedBar(value: all.isEmpty ? 0 : n / all.length, color: look.fg, background: look.soft),
                        ],
                      ),
                    );
                  }),
                ],
              ],
            ),
          ),
          if (empty) ...[
            const SizedBox(height: Space.xl),
            Icon(Icons.auto_stories_outlined, size: IconSizes.xl, color: AppColors.sage.withValues(alpha: 0.9)),
            const SizedBox(height: Space.sm),
            Text(l.gtEmptyLearning, textAlign: TextAlign.center, style: t.section),
            Text(l.gtEmptyLearningBody, textAlign: TextAlign.center, style: t.caption),
          ],
          if (going.isNotEmpty) ...[
            SectionHeader(l.gtContinue),
            for (final x in going) ...[LessonCard(lesson: x, resumeAt: p.position(x.id)), const SizedBox(height: Space.sm)],
          ],
          if (saved.isNotEmpty) ...[
            SectionHeader(l.gtSaved),
            for (final x in saved.take(5)) ...[LessonCard(lesson: x), const SizedBox(height: Space.sm)],
          ],
          if (done.isNotEmpty) ...[
            SectionHeader(l.gtDone),
            for (final x in done) ...[LessonCard(lesson: x), const SizedBox(height: Space.sm)],
          ],
          if (recent.isNotEmpty) ...[
            SectionHeader(l.gtRecent),
            for (final x in recent.take(6)) ...[LessonCard(lesson: x), const SizedBox(height: Space.sm)],
          ],
        ],
      ),
    );
  }
}

// ─────────────────────────── Autism information ───────────────────────────

/// The original Learn content: short articles about autism and neurodiversity with sources.
class AutismInfoScreen extends StatelessWidget {
  const AutismInfoScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final tr = s.tr;
    final t = context.type;
    final cards = s.questionnaire.about;
    return Scaffold(
      appBar: AppBar(title: Text(l.learn)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(Space.page, Space.xs, Space.page, Space.xxl),
        children: stagger([
          Container(
            decoration: BoxDecoration(color: AppColors.mint, borderRadius: BorderRadius.circular(Radii.xl)),
            padding: const EdgeInsets.fromLTRB(Space.xl, Space.lg, Space.xl, Space.xl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(child: FloatingArt(amplitude: 4, child: Illustration('onboard_understand', height: 150))),
                const SizedBox(height: Space.md),
                Semantics(header: true, child: Text(l.aboutAutism, style: t.title)),
                const SizedBox(height: Space.xs),
                Text(l.learnTeaserBody, style: t.body),
              ],
            ),
          ),
          const SizedBox(height: Space.lg),
          for (var i = 0; i < cards.length; i++) ...[
            SurfaceCard(
              padding: const EdgeInsets.all(Space.xl - 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 4,
                        height: 22,
                        margin: const EdgeInsetsDirectional.only(end: Space.md, top: 4),
                        decoration: BoxDecoration(color: i.isEven ? AppColors.sage : AppColors.accent, borderRadius: BorderRadius.circular(2)),
                      ),
                      Expanded(child: Text(tr(cards[i].title), style: t.cardTitle.copyWith(color: AppColors.deep, fontSize: 17.5))),
                    ],
                  ),
                  const SizedBox(height: Space.sm),
                  Text(tr(cards[i].body), style: t.body),
                  if (cards[i].sources.isNotEmpty) ...[
                    const SizedBox(height: Space.md),
                    const Divider(),
                    const SizedBox(height: Space.sm),
                    Text(l.sourcesLabel, style: t.label),
                    for (final src in cards[i].sources) SourceLink(src),
                  ],
                ],
              ),
            ),
            const SizedBox(height: Space.md),
          ],
        ]),
      ),
    );
  }
}

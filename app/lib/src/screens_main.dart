import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' hide TextDirection;
import '../l10n/gen/app_localizations.dart';
import 'app_state.dart';
import 'design/components.dart';
import 'design/theme.dart';
import 'design/tokens.dart';
import 'questionnaire.dart';
import 'scoring.dart';
import 'storage.dart';
import 'screens_flow.dart';
import 'zones.dart';

/// Navigation with a calm fade-and-rise; instant when reduce motion is on.
Future<T?> go<T>(BuildContext context, Widget page, {bool replace = false}) {
  final reduce = MediaQuery.of(context).disableAnimations;
  final route = reduce
      ? PageRouteBuilder<T>(pageBuilder: (_, _, _) => page, transitionDuration: Duration.zero, reverseTransitionDuration: Duration.zero)
      : PageRouteBuilder<T>(
          pageBuilder: (_, _, _) => page,
          transitionDuration: Motion.normal,
          reverseTransitionDuration: Motion.fast,
          transitionsBuilder: (_, a, _, child) {
            final c = CurvedAnimation(parent: a, curve: Curves.easeOutCubic);
            return FadeTransition(
              opacity: c,
              child: SlideTransition(
                position: Tween(begin: const Offset(0, 0.03), end: Offset.zero).animate(c),
                child: child,
              ),
            );
          },
        );
  return replace ? Navigator.of(context).pushReplacement<T, void>(route) : Navigator.of(context).push<T>(route);
}

/// The brand mark (sprout rising from the infinity loop).
class Logo extends StatelessWidget {
  final double size;
  const Logo({super.key, this.size = 48});
  @override
  Widget build(BuildContext context) => Image.asset('assets/branding/logo_full.png', width: size, height: size, semanticLabel: 'Grow Awareness');
}

/// Date format for the app language (Pashto, Punjabi and Sindhi use Urdu month names).
DateFormat dateFormat(String code) => DateFormat.yMMMd(code == 'pa' || code == 'sd' || code == 'ps' ? 'ur' : code);

// ───────────────────────────────── Splash ─────────────────────────────────

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _shown = false;
  Timer? _t1, _t2;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_t2 != null) return;
    final reduce = MediaQuery.of(context).disableAnimations;
    // The app is already loaded when this shows; this is only a short brand moment.
    _t1 = Timer(const Duration(milliseconds: 30), () => mounted ? setState(() => _shown = true) : null);
    _t2 = Timer(Duration(milliseconds: reduce ? 700 : 1300), _leave);
  }

  void _leave() {
    if (!mounted) return;
    final s = AppScope.of(context);
    final Widget next = !s.hasChosenLanguage
        ? const LanguageScreen(firstRun: true)
        : s.needsOnboarding
        ? const OnboardingScreen()
        : const HomeScreen();
    go(context, next, replace: true);
  }

  @override
  void dispose() {
    _t1?.cancel();
    _t2?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final reduce = MediaQuery.of(context).disableAnimations;
    final on = reduce || _shown;
    final d = reduce ? Duration.zero : const Duration(milliseconds: 700);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: AnimatedOpacity(
            opacity: on ? 1 : 0,
            duration: d,
            curve: Curves.easeOut,
            child: AnimatedScale(
              scale: on ? 1 : 0.96,
              duration: d,
              curve: Curves.easeOutCubic,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Directionality(
                    textDirection: TextDirection.rtl,
                    child: Text(
                      'بِسْمِ اللّٰهِ الرَّحْمٰنِ الرَّحِيْمِ',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontFamily: 'Amiri', fontSize: 30, color: AppColors.deep, height: 1.9),
                    ),
                  ),
                  const SizedBox(height: Space.xxl),
                  Container(
                    width: 164,
                    height: 164,
                    decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(44), boxShadow: Elevations.raised),
                    padding: const EdgeInsets.all(18),
                    child: const Logo(size: 128),
                  ),
                  const SizedBox(height: Space.xl),
                  FadeSlideIn(
                    delay: const Duration(milliseconds: 250),
                    child: Text(l.appName, textAlign: TextAlign.center, style: context.type.hero.copyWith(fontSize: 30)),
                  ),
                  const SizedBox(height: Space.xs),
                  FadeSlideIn(
                    delay: const Duration(milliseconds: 380),
                    child: Text(
                      l.appSubtitle,
                      textAlign: TextAlign.center,
                      style: context.type.body.copyWith(color: AppColors.textMuted),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ──────────────────────────────── Language ────────────────────────────────

List<AppLanguage> get availableLanguages => appLanguages.where((x) => AppLocalizations.supportedLocales.any((loc) => loc.languageCode == x.code)).toList();

/// The list of languages. Choosing one applies it at once, including direction.
class LanguageList extends StatelessWidget {
  final ValueChanged<String>? onChosen;
  const LanguageList({super.key, this.onChosen});
  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    return Column(
      children: [
        for (final lang in availableLanguages) ...[
          _LanguageTile(
            lang: lang,
            selected: s.languageCode == lang.code,
            onTap: () async {
              await s.setLanguage(lang.code);
              onChosen?.call(lang.code);
            },
          ),
          const SizedBox(height: Space.sm),
        ],
      ],
    );
  }
}

class _LanguageTile extends StatelessWidget {
  final AppLanguage lang;
  final bool selected;
  final VoidCallback onTap;
  const _LanguageTile({required this.lang, required this.selected, required this.onTap});
  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.of(context).disableAnimations;
    final showEnglish = lang.englishName != lang.nativeName;
    return Semantics(
      selected: selected,
      button: true,
      inMutuallyExclusiveGroup: true,
      label: showEnglish ? '${lang.nativeName}, ${lang.englishName}' : lang.nativeName,
      excludeSemantics: true,
      child: AnimatedContainer(
        duration: reduce ? Duration.zero : Motion.fast,
        decoration: BoxDecoration(
          color: selected ? AppColors.mintSoft : AppColors.surface,
          borderRadius: BorderRadius.circular(Radii.lg),
          border: Border.all(color: selected ? AppColors.primary : AppColors.border, width: selected ? 1.6 : 1),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(Radii.lg),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Space.lg, vertical: Space.md),
              child: Row(
                children: [
                  Expanded(
                    // Names line up with the interface; each name keeps its own script direction.
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          lang.nativeName,
                          textDirection: lang.rtl ? TextDirection.rtl : TextDirection.ltr,
                          style: TextStyle(
                            fontFamily: lang.font,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.text,
                            height: lang.tallScript ? 1.9 : 1.4,
                          ),
                        ),
                        if (showEnglish)
                          Text(
                            lang.englishName,
                            textDirection: TextDirection.ltr,
                            style: const TextStyle(fontFamily: 'NotoSans', fontSize: 13, color: AppColors.textMuted, height: 1.3),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: Space.md),
                  AnimatedSwitcher(
                    duration: reduce ? Duration.zero : Motion.normal,
                    transitionBuilder: (c, a) => ScaleTransition(
                      scale: CurvedAnimation(parent: a, curve: Curves.easeOutBack),
                      child: c,
                    ),
                    child: Icon(
                      selected ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                      key: ValueKey(selected),
                      color: selected ? AppColors.primary : AppColors.borderStrong,
                      size: 26,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class LanguageScreen extends StatelessWidget {
  final bool firstRun;
  const LanguageScreen({super.key, this.firstRun = false});
  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final t = context.type;
    return Scaffold(
      appBar: firstRun ? null : AppBar(title: Text(l.language)),
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.fromLTRB(Space.page, firstRun ? Space.xl : Space.sm, Space.page, Space.xl),
          children: [
            if (firstRun) ...[const Align(alignment: AlignmentDirectional.centerStart, child: Logo(size: 84)), const SizedBox(height: Space.lg)],
            Semantics(header: true, child: Text(l.chooseLanguage, style: t.title)),
            const SizedBox(height: Space.xs),
            Text(l.languageHint, style: t.body.copyWith(color: AppColors.textMuted)),
            const SizedBox(height: Space.xl),
            const LanguageList(),
          ],
        ),
      ),
      bottomNavigationBar: firstRun
          ? BottomActionBar(
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: () async {
                      await s.setLanguage(s.languageCode);
                      await s.markOnboarding(done: false);
                      if (context.mounted) go(context, const OnboardingScreen(), replace: true);
                    },
                    child: Text(l.continueBtn),
                  ),
                ),
              ],
            )
          : null,
    );
  }
}

/// Opens the language list in a bottom sheet (used from onboarding and home).
Future<void> showLanguageSheet(BuildContext context) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  builder: (c) => DraggableScrollableSheet(
    expand: false,
    initialChildSize: 0.75,
    maxChildSize: 0.92,
    builder: (c, ctl) => ListView(
      controller: ctl,
      padding: const EdgeInsets.fromLTRB(Space.page, 0, Space.page, Space.xl),
      children: [
        Text(AppLocalizations.of(c).chooseLanguage, style: c.type.section),
        const SizedBox(height: Space.lg),
        LanguageList(onChosen: (_) => Navigator.of(c).pop()),
      ],
    ),
  ),
);

/// A compact button that shows the current language and opens the sheet.
class LanguagePill extends StatelessWidget {
  const LanguagePill({super.key});
  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    return TextButton.icon(
      style: TextButton.styleFrom(
        backgroundColor: AppColors.surface,
        side: const BorderSide(color: AppColors.border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.pill)),
        padding: const EdgeInsets.symmetric(horizontal: Space.md),
        minimumSize: const Size(48, 40),
      ),
      onPressed: () => showLanguageSheet(context),
      icon: const Icon(Icons.translate_rounded, size: 18),
      label: Text(
        s.language.nativeName,
        style: TextStyle(fontFamily: s.language.font, fontSize: 14, fontWeight: FontWeight.w700, height: s.language.tallScript ? 1.6 : 1.2),
      ),
    );
  }
}

// ─────────────────────────────── Onboarding ───────────────────────────────

class OnboardingScreen extends StatefulWidget {
  final int initialPage;
  const OnboardingScreen({super.key, this.initialPage = 0});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final _pages = PageController(initialPage: widget.initialPage);
  late int _index = widget.initialPage;

  Future<void> _finish() async {
    final s = AppScope.of(context);
    await s.markOnboarding(done: true);
    if (mounted) go(context, const HomeScreen(), replace: true);
  }

  void _next() {
    if (_index == 2) {
      _finish();
      return;
    }
    final reduce = MediaQuery.of(context).disableAnimations;
    if (reduce) {
      _pages.jumpToPage(_index + 1);
    } else {
      _pages.nextPage(duration: Motion.slow, curve: Curves.easeOutCubic);
    }
  }

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final pages = [
      ('onboard_milestones', l.onbTitle1, l.onbBody1),
      ('onboard_understand', l.onbTitle2, l.onbBody2),
      ('onboard_nextstep', l.onbTitle3, l.onbBody3),
    ];
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.lg, Space.sm, Space.sm, 0),
              child: Row(
                children: [
                  const LanguagePill(),
                  const Spacer(),
                  if (_index < 2) TextButton(onPressed: _finish, child: Text(l.skip)),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pages,
                itemCount: pages.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (context, i) => _OnboardingPage(image: pages[i].$1, title: pages[i].$2, body: pages[i].$3, last: i == pages.length - 1),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.page, Space.sm, Space.page, Space.lg),
              child: Row(
                children: [
                  StepDots(count: pages.length, index: _index),
                  const SizedBox(width: Space.lg),
                  Expanded(
                    child: FilledButton(
                      onPressed: _next,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(child: Text(_index == 2 ? l.getStarted : l.next, textAlign: TextAlign.center)),
                          const SizedBox(width: Space.sm),
                          const Icon(Icons.arrow_forward_rounded, size: 20),
                        ],
                      ),
                    ),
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

class _OnboardingPage extends StatelessWidget {
  final String image, title, body;
  final bool last;
  const _OnboardingPage({required this.image, required this.title, required this.body, required this.last});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = context.type;
    return LayoutBuilder(
      builder: (context, c) {
        final art = (c.maxHeight * (last ? 0.34 : 0.46)).clamp(150.0, 340.0);
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: Space.page),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: Space.md),
              Container(
                height: art,
                width: double.infinity,
                decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(Radii.xl)),
                padding: const EdgeInsets.all(Space.md),
                child: FloatingArt(child: Illustration(image)),
              ),
              const SizedBox(height: Space.xl),
              FadeSlideIn(
                delay: const Duration(milliseconds: 80),
                child: Semantics(header: true, child: Text(title, style: t.hero)),
              ),
              const SizedBox(height: Space.md),
              FadeSlideIn(
                delay: const Duration(milliseconds: 180),
                child: Text(body, style: t.body.copyWith(fontSize: 16.5, color: AppColors.textMuted)),
              ),
              if (last) ...[
                const SizedBox(height: Space.xl),
                InfoBanner(icon: Icons.info_outline_rounded, body: l.onbDisclaimer, tone: BannerTone.warm),
                const SizedBox(height: Space.md),
                const ExpertCredit(),
              ],
              const SizedBox(height: Space.lg),
            ],
          ),
        );
      },
    );
  }
}

/// Tasteful acknowledgement of the supervising expert and institution (names stay in English).
class ExpertCredit extends StatelessWidget {
  final bool compact;
  const ExpertCredit({super.key, this.compact = false});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return SurfaceCard(
      padding: const EdgeInsets.all(Space.md + 2),
      child: Row(
        children: [
          const IconBadge(Icons.verified_outlined, size: 40),
          const SizedBox(width: Space.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.guidedBy, style: context.type.label),
                const Directionality(
                  textDirection: TextDirection.ltr,
                  child: Text(
                    'Dr. Azra · Karachi Medical Complex',
                    style: TextStyle(fontFamily: 'NotoSans', fontSize: 14.5, fontWeight: FontWeight.w700, color: AppColors.text, height: 1.4),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ────────────────────────────── Home (shell) ──────────────────────────────

/// The main shell: Home, History, Learn and Settings behind a bottom navigation bar.
class HomeScreen extends StatefulWidget {
  final int initialTab;
  const HomeScreen({super.key, this.initialTab = 0});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late int _tab = widget.initialTab;

  void _setTab(int i) => setState(() => _tab = i);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return PopScope(
      canPop: _tab == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _setTab(0);
      },
      child: Scaffold(
        body: IndexedStack(
          index: _tab,
          children: [
            _HomeTab(onTab: _setTab, onChanged: () => setState(() {})),
            HistoryScreen(onStart: () => _startScreening(context)),
            const AboutScreen(),
            const SettingsScreen(),
          ],
        ),
        bottomNavigationBar: DecoratedBox(
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: AppColors.border)),
          ),
          child: NavigationBar(
            selectedIndex: _tab,
            onDestinationSelected: _setTab,
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
            destinations: [
              NavigationDestination(icon: const Icon(Icons.home_outlined), selectedIcon: const Icon(Icons.home_rounded), label: l.home),
              NavigationDestination(icon: const Icon(Icons.history_rounded), selectedIcon: const Icon(Icons.history_rounded), label: l.history),
              NavigationDestination(icon: const Icon(Icons.auto_stories_outlined), selectedIcon: const Icon(Icons.auto_stories_rounded), label: l.learn),
              NavigationDestination(icon: const Icon(Icons.tune_rounded), selectedIcon: const Icon(Icons.tune_rounded), label: l.settings),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _startScreening(BuildContext context) async {
    await go(context, const ChildInfoScreen());
    if (mounted) setState(() {});
  }
}

class _HomeTab extends StatelessWidget {
  final ValueChanged<int> onTab;
  final VoidCallback onChanged;
  const _HomeTab({required this.onTab, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final t = context.type;
    final tr = s.tr;
    final drafts = s.repo.drafts();
    final history = s.repo.history();
    Future<void> open(Widget w) async {
      await go(context, w);
      onChanged();
    }

    final steps = [
      (Icons.child_care_rounded, l.step1),
      (Icons.checklist_rounded, l.step2),
      (Icons.insights_rounded, l.step3),
      (Icons.picture_as_pdf_outlined, l.step4),
    ];
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(Space.page, Space.sm, Space.page, Space.xxl),
        children: stagger([
          // Brand row
          Row(
            children: [
              const Logo(size: 48),
              const SizedBox(width: Space.sm),
              Expanded(
                child: Text(
                  l.appName,
                  style: t.cardTitle.copyWith(color: AppColors.deep),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const LanguagePill(),
            ],
          ),
          const SizedBox(height: Space.lg),
          // Hero
          Container(
            decoration: BoxDecoration(color: AppColors.mint, borderRadius: BorderRadius.circular(Radii.xl)),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(Space.lg, Space.lg, Space.lg, 0),
                  child: AspectRatio(
                    aspectRatio: 4 / 2.6,
                    child: FloatingArt(child: Illustration('hero')),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(Space.xl, Space.sm, Space.xl, Space.xl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(header: true, child: Text(l.homeHeadline, style: t.hero)),
                      const SizedBox(height: Space.sm),
                      Text(l.homeSubline, style: t.body.copyWith(fontSize: 16, color: AppColors.text)),
                      const SizedBox(height: Space.lg),
                      Wrap(
                        spacing: Space.sm,
                        runSpacing: Space.sm,
                        children: [
                          Pill(l.ageRangeChip, icon: Icons.cake_outlined),
                          Pill(l.durationChip, icon: Icons.schedule_rounded),
                          Pill(l.privateChip, icon: Icons.lock_outline_rounded),
                        ],
                      ),
                      const SizedBox(height: Space.xl),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () => open(const ChildInfoScreen()),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(child: Text(l.startDevScreening, textAlign: TextAlign.center)),
                              const SizedBox(width: Space.sm),
                              const Icon(Icons.arrow_forward_rounded, size: 20),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Draft in progress
          for (final d in drafts.take(2)) ...[
            const SizedBox(height: Space.md),
            _DraftCard(
              record: d,
              onTap: () => open(QuestionnaireScreen(record: d)),
            ),
          ],
          // Latest result
          if (history.isNotEmpty) ...[
            SectionHeader(l.latestCheck, actionLabel: l.viewAll, onAction: () => onTab(1)),
            RecordTile(
              record: history.first,
              onTap: () => open(ResultScreen(record: history.first)),
            ),
          ],
          // How it works: a compact timeline
          SectionHeader(l.howItWorks),
          SurfaceCard(
            padding: const EdgeInsets.fromLTRB(Space.lg, Space.lg, Space.lg, Space.sm),
            child: Column(
              children: [for (var i = 0; i < steps.length; i++) _TimelineStep(index: i + 1, icon: steps[i].$1, text: steps[i].$2, last: i == steps.length - 1)],
            ),
          ),
          // Learn teaser
          SectionHeader(l.learn),
          SurfaceCard(
            color: AppColors.accentSoft,
            borderColor: const Color(0xFFF2DFC2),
            onTap: () => onTab(2),
            child: Row(
              children: [
                const IconBadge(Icons.auto_stories_rounded, color: AppColors.accentText, background: Color(0xFFF6E3C4), size: 48),
                const SizedBox(width: Space.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.aboutAutism, style: t.cardTitle),
                      const SizedBox(height: Space.xxs),
                      Text(l.learnTeaserBody, style: t.caption.copyWith(color: AppColors.text)),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, color: AppColors.accentText),
              ],
            ),
          ),
          const SizedBox(height: Space.xl),
          InfoBanner(icon: Icons.lock_outline_rounded, title: l.privacyTitle, body: l.privacyBody),
          const SizedBox(height: Space.md),
          const ExpertCredit(),
          const SizedBox(height: Space.md),
          InfoBanner(icon: Icons.info_outline_rounded, title: l.disclaimerTitle, body: tr(s.questionnaire.disclaimer), tone: BannerTone.warm),
        ]),
      ),
    );
  }
}

class _TimelineStep extends StatelessWidget {
  final int index;
  final IconData icon;
  final String text;
  final bool last;
  const _TimelineStep({required this.index, required this.icon, required this.text, required this.last});
  @override
  Widget build(BuildContext context) => IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Column(
          children: [
            Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
              child: Text(
                '$index',
                style: const TextStyle(fontFamily: 'NotoSans', color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15, height: 1),
              ),
            ),
            if (!last)
              Expanded(
                child: Container(
                  width: 2,
                  margin: const EdgeInsets.symmetric(vertical: Space.xs),
                  color: AppColors.mint,
                ),
              ),
          ],
        ),
        const SizedBox(width: Space.md),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(top: 5, bottom: last ? Space.md : Space.lg),
            child: Text(
              text,
              style: context.type.body.copyWith(fontWeight: FontWeight.w600, color: AppColors.text),
            ),
          ),
        ),
        const SizedBox(width: Space.sm),
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Icon(icon, size: 20, color: AppColors.sage),
        ),
      ],
    ),
  );
}

class _DraftCard extends StatelessWidget {
  final ScreeningRecord record;
  final VoidCallback onTap;
  const _DraftCard({required this.record, required this.onTap});
  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final g = s.questionnaire.groupById(record.groupId);
    final total = g?.allQuestions.length ?? 1;
    final answered = g?.allQuestions.where((q) => record.answers[q.key]?.isAnswered == true).length ?? 0;
    final name = record.child.childName.isEmpty ? record.child.parentName : record.child.childName;
    return SurfaceCard(
      onTap: onTap,
      shadow: Elevations.soft,
      borderColor: Colors.transparent,
      child: Row(
        children: [
          const IconBadge(Icons.edit_note_rounded, size: 48),
          const SizedBox(width: Space.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.continueWhereLeft, style: context.type.cardTitle),
                Text(l.draftFor(name), style: context.type.caption),
                const SizedBox(height: Space.sm),
                AnimatedBar(value: answered / total),
                const SizedBox(height: Space.xs),
                Text(l.answeredCount('$answered', '$total'), style: context.type.caption),
              ],
            ),
          ),
          const SizedBox(width: Space.sm),
          const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
        ],
      ),
    );
  }
}

/// One completed screening: zone marker, child, date and score.
class RecordTile extends StatelessWidget {
  final ScreeningRecord record;
  final VoidCallback onTap;
  const RecordTile({super.key, required this.record, required this.onTap});
  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final t = context.type;
    final r = record;
    final zone = r.zone ?? 'Green';
    final zc = zoneColors[zone]!;
    final name = r.child.childName.isEmpty ? l.noName : r.child.childName;
    final sex = sexLabel(l, r.child.sex);
    return SurfaceCard(
      onTap: onTap,
      padding: EdgeInsets.zero,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(width: 6, color: zc),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(Space.lg, Space.md + 2, Space.md, Space.md + 2),
                child: Row(
                  children: [
                    IconBadge(zoneIcons[zone]!, color: zc, background: zc.withValues(alpha: 0.12), size: 44),
                    const SizedBox(width: Space.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(sex == null ? name : '$name · $sex', style: t.cardTitle),
                          Text(s.tr(s.questionnaire.groupById(r.groupId)?.label ?? ''), style: t.caption),
                          const SizedBox(height: Space.xs),
                          Wrap(
                            spacing: Space.sm,
                            runSpacing: Space.xs,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Pill(zoneLabel(l, zone), color: zc, background: zc.withValues(alpha: 0.1)),
                              Text(dateFormat(s.languageCode).format(r.createdAt), style: t.caption),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ───────────────────────────────── Learn ──────────────────────────────────

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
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
                      Expanded(
                        child: Text(tr(cards[i].title), style: t.cardTitle.copyWith(color: AppColors.deep, fontSize: 17.5)),
                      ),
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
          const SizedBox(height: Space.sm),
          Center(
            child: Text(
              'Grow Awareness · ${s.questionnaire.version}',
              style: const TextStyle(fontFamily: 'NotoSans', fontSize: 11.5, color: AppColors.textMuted),
            ),
          ),
          const SizedBox(height: Space.lg),
          const _CreditsFooter(),
        ]),
      ),
    );
  }
}

/// Credits shown at the bottom of Learn. Always this exact English text, left-to-right, in every language.
class _CreditsFooter extends StatelessWidget {
  const _CreditsFooter();
  static const lines = ['Under supervision of Dr. Azra', 'App is Created By: Muhammad Jawad (ECE Specialist/ Educationalist)', '', 'Karachi Medical Complex'];
  @override
  Widget build(BuildContext context) {
    return Directionality(
      key: const Key('credits'),
      textDirection: TextDirection.ltr,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: Space.lg, vertical: Space.lg),
        decoration: BoxDecoration(color: AppColors.mintSoft, borderRadius: BorderRadius.circular(Radii.lg)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Center(child: Logo(size: 60)),
            const SizedBox(height: Space.sm),
            for (final t in lines)
              if (t.isEmpty)
                const SizedBox(height: Space.sm)
              else
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    t,
                    textAlign: TextAlign.center,
                    softWrap: true,
                    style: const TextStyle(fontFamily: 'NotoSans', fontFamilyFallback: [], fontSize: 13, height: 1.5, color: AppColors.text),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────── Settings ────────────────────────────────

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final t = context.type;
    return Scaffold(
      appBar: AppBar(title: Text(l.settings)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(Space.page, Space.xs, Space.page, Space.xxl),
        children: stagger([
          RowGroup(
            children: [
              ListRow(icon: Icons.translate_rounded, title: l.language, subtitle: s.language.nativeName, onTap: () => go(context, const LanguageScreen())),
            ],
          ),
          SectionHeader(l.accessibility),
          SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const IconBadge(Icons.format_size_rounded, size: 40, background: AppColors.mintSoft),
                    const SizedBox(width: Space.md),
                    Expanded(
                      child: Text(l.textSize, style: t.cardTitle.copyWith(fontWeight: FontWeight.w600)),
                    ),
                    Text(
                      '${(s.textScale * 100).round()}%',
                      style: const TextStyle(fontFamily: 'NotoSans', fontWeight: FontWeight.w700, color: AppColors.primary),
                    ),
                  ],
                ),
                Slider(value: s.textScale, min: 0.9, max: 1.5, divisions: 6, label: '${(s.textScale * 100).round()}%', onChanged: (v) => s.textScale = v),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(Space.md),
                  decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(Radii.md)),
                  child: Text(l.textPreview, style: t.body),
                ),
              ],
            ),
          ),
          const SizedBox(height: Space.md),
          RowGroup(
            children: [
              ListRow(
                icon: Icons.motion_photos_off_outlined,
                title: l.reduceMotion,
                subtitle: l.reduceMotionHint,
                trailing: Switch(value: s.reduceMotion, onChanged: (v) => s.reduceMotion = v),
                onTap: () => s.reduceMotion = !s.reduceMotion,
              ),
              ListRow(
                icon: Icons.center_focus_strong_outlined,
                title: l.focusMode,
                subtitle: l.focusModeHint,
                trailing: Switch(value: s.focusMode, onChanged: (v) => s.focusMode = v),
                onTap: () => s.focusMode = !s.focusMode,
              ),
            ],
          ),
          SectionHeader(l.dataSection),
          InfoBanner(icon: Icons.lock_outline_rounded, body: l.privacyBody),
          const SizedBox(height: Space.md),
          RowGroup(
            children: [
              ListRow(
                icon: Icons.delete_outline_rounded,
                title: l.clearData,
                iconColor: AppColors.destructive,
                iconBackground: const Color(0xFFF8E9E7),
                titleColor: AppColors.destructive,
                trailing: const SizedBox.shrink(),
                onTap: () async {
                  final ok = await showDialog<bool>(
                    context: context,
                    builder: (c) => AlertDialog(
                      icon: const Icon(Icons.delete_outline_rounded, color: AppColors.destructive),
                      content: Text(l.clearDataConfirm, textAlign: TextAlign.center),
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
                    await s.repo.clear();
                    s.refresh();
                  }
                },
              ),
            ],
          ),
        ]),
      ),
    );
  }
}

// ─────────────────────────────── Child info ───────────────────────────────

class ChildInfoScreen extends StatefulWidget {
  const ChildInfoScreen({super.key});
  @override
  State<ChildInfoScreen> createState() => _ChildInfoScreenState();
}

class _ChildInfoScreenState extends State<ChildInfoScreen> {
  final _form = GlobalKey<FormState>();
  final _parent = TextEditingController(), _child = TextEditingController();
  String? _sex;
  int? _d, _m, _y;
  String? _groupOverride;

  DateTime? get _dob {
    if (_d == null || _m == null || _y == null) return null;
    final last = DateTime(_y!, _m! + 1, 0).day;
    return DateTime(_y!, _m!, _d! > last ? last : _d!);
  }

  @override
  void dispose() {
    _parent.dispose();
    _child.dispose();
    super.dispose();
  }

  Future<void> _pickGroup(BuildContext context, AgeGroup? current) async {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final v = await showModalBottomSheet<String>(
      context: context,
      builder: (c) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(Space.page, 0, Space.page, Space.lg),
          children: [
            Text(l.changeGroup, style: c.type.section),
            const SizedBox(height: Space.md),
            for (final g in s.questionnaire.groups) ...[
              AnswerTile(label: s.tr(g.label), selected: current?.id == g.id, onTap: () => Navigator.pop(c, g.id)),
              const SizedBox(height: Space.sm),
            ],
          ],
        ),
      ),
    );
    if (v != null) setState(() => _groupOverride = v);
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final t = context.type;
    final tr = s.tr;
    final now = DateTime.now();
    final dob = _dob;
    final months = dob == null ? null : ChildInfo(parentName: '', childName: '', dob: dob).ageMonthsAt(now);
    final auto = months == null ? null : s.questionnaire.groupForAge(months);
    final group = _groupOverride != null ? s.questionnaire.groupById(_groupOverride!) : auto;
    Widget dd(String label, int? v, List<int> items, ValueChanged<int?> on) => Expanded(
      child: DropdownButtonFormField<int>(
        initialValue: v,
        isExpanded: true,
        borderRadius: BorderRadius.circular(Radii.md),
        decoration: InputDecoration(
          labelText: label,
          contentPadding: const EdgeInsets.symmetric(horizontal: Space.md, vertical: Space.lg),
        ),
        items: [
          for (final i in items)
            DropdownMenuItem(
              value: i,
              child: Text('$i', style: const TextStyle(fontFamily: 'NotoSans')),
            ),
        ],
        onChanged: on,
      ),
    );
    Widget label(String text) => Padding(
      padding: const EdgeInsets.only(bottom: Space.sm, top: Space.lg),
      child: Text(text, style: t.label),
    );
    return Scaffold(
      appBar: AppBar(title: Text(l.childInfoTitle)),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(Space.page, Space.xs, Space.page, Space.xl),
          children: stagger([
            Text(l.childInfoIntro, style: t.body.copyWith(color: AppColors.textMuted)),
            const SizedBox(height: Space.lg),
            SurfaceCard(
              padding: const EdgeInsets.fromLTRB(Space.lg, Space.xs, Space.lg, Space.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  label(l.parentName),
                  TextFormField(
                    controller: _parent,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(hintText: l.parentName, prefixIcon: const Icon(Icons.person_outline_rounded)),
                    validator: (v) => (v == null || v.trim().isEmpty) ? l.requiredField : null,
                  ),
                  label(l.childName),
                  TextFormField(
                    controller: _child,
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(hintText: l.childName, prefixIcon: const Icon(Icons.child_care_rounded)),
                  ),
                  label(l.childSex),
                  Row(
                    children: [
                      for (final (v, txt) in [('m', l.boy), ('f', l.girl), ('o', l.sexOther)]) ...[
                        if (v != 'm') const SizedBox(width: Space.sm),
                        Expanded(
                          child: AnswerTile(label: txt, selected: _sex == v, onTap: () => setState(() => _sex = _sex == v ? null : v)),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: Space.md),
            SurfaceCard(
              padding: const EdgeInsets.fromLTRB(Space.lg, Space.xs, Space.lg, Space.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  label(l.dateOfBirth),
                  Row(
                    children: [
                      dd(l.day, _d, List.generate(31, (i) => i + 1), (v) => setState(() => _d = v)),
                      const SizedBox(width: Space.sm),
                      dd(l.month, _m, List.generate(12, (i) => i + 1), (v) => setState(() => _m = v)),
                      const SizedBox(width: Space.sm),
                      dd(l.year, _y, List.generate(16, (i) => now.year - i), (v) => setState(() => _y = v)),
                    ],
                  ),
                  if (months != null) ...[
                    const SizedBox(height: Space.md),
                    Pill(l.ageMonths('$months'), icon: Icons.cake_outlined, background: AppColors.mintSoft),
                  ],
                  if (months != null && auto == null) ...[
                    const SizedBox(height: Space.md),
                    InfoBanner(icon: Icons.info_outline_rounded, title: l.tooYoung, body: tr(s.questionnaire.underTwelveNote), tone: BannerTone.warm),
                  ],
                ],
              ),
            ),
            if (group != null) ...[
              const SizedBox(height: Space.md),
              SurfaceCard(
                color: AppColors.mintSoft,
                borderColor: AppColors.mint,
                child: Row(
                  children: [
                    const IconBadge(Icons.fact_check_outlined, background: AppColors.surface),
                    const SizedBox(width: Space.md),
                    Expanded(child: Text(l.ageGroupSelected(tr(group.label)), style: t.bodyStrong)),
                    IconButton(tooltip: l.changeGroup, icon: const Icon(Icons.tune_rounded), onPressed: () => _pickGroup(context, group)),
                  ],
                ),
              ),
            ],
            const SizedBox(height: Space.lg),
            Row(
              children: [
                const Icon(Icons.lock_outline_rounded, size: 16, color: AppColors.textMuted),
                const SizedBox(width: Space.xs + 2),
                Expanded(child: Text(l.privacyShort, style: t.caption)),
              ],
            ),
          ]),
        ),
      ),
      bottomNavigationBar: BottomActionBar(
        children: [
          Expanded(
            child: FilledButton(
              onPressed: () async {
                if (!_form.currentState!.validate()) return;
                if (dob == null) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.chooseDob)));
                  return;
                }
                if (group == null) return;
                final rec = ScreeningRecord(
                  id: DateTime.now().microsecondsSinceEpoch.toString(),
                  createdAt: DateTime.now(),
                  updatedAt: DateTime.now(),
                  child: ChildInfo(parentName: _parent.text.trim(), childName: _child.text.trim(), sex: _sex, dob: dob),
                  groupId: group.id,
                  answers: <String, Answer>{},
                  language: s.languageCode,
                );
                await s.repo.save(rec);
                if (!context.mounted) return;
                go(context, QuestionnaireScreen(record: rec), replace: true);
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(child: Text(l.next)),
                  const SizedBox(width: Space.sm),
                  const Icon(Icons.arrow_forward_rounded, size: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Re-exported for screens_flow.
typedef Group = AgeGroup;

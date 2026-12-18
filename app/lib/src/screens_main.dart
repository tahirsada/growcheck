import 'dart:async';
import 'package:flutter/material.dart';
import '../l10n/gen/app_localizations.dart';
import 'app_state.dart';
import 'questionnaire.dart';
import 'scoring.dart';
import 'storage.dart';
import 'screens_flow.dart';

const _teal = Color(0xFF2A8C82);
const _deep = Color(0xFF1E4F4A);

/// Navigation that respects the reduce-motion setting.
Future<T?> go<T>(BuildContext context, Widget page, {bool replace = false}) {
  final reduce = MediaQuery.of(context).disableAnimations;
  final route = reduce
      ? PageRouteBuilder<T>(pageBuilder: (_, _, _) => page, transitionDuration: Duration.zero, reverseTransitionDuration: Duration.zero)
      : PageRouteBuilder<T>(
          pageBuilder: (_, _, _) => page,
          transitionDuration: const Duration(milliseconds: 280),
          transitionsBuilder: (_, a, _, child) => FadeTransition(
            opacity: CurvedAnimation(parent: a, curve: Curves.easeOut),
            child: child,
          ),
        );
  return replace ? Navigator.of(context).pushReplacement<T, void>(route) : Navigator.of(context).push<T>(route);
}

class Logo extends StatelessWidget {
  final double size;
  const Logo({super.key, this.size = 48});
  @override
  Widget build(BuildContext context) => Image.asset('assets/branding/logo_full.png', width: size, height: size, semanticLabel: 'Grow Awareness');
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _opacity = 0;
  Timer? _t1, _t2;
  @override
  void initState() {
    super.initState();
    _t1 = Timer(const Duration(milliseconds: 60), () => mounted ? setState(() => _opacity = 1) : null);
    _t2 = Timer(const Duration(milliseconds: 2200), () {
      if (!mounted) return;
      final s = AppScope.of(context);
      go(context, s.hasChosenLanguage ? const HomeScreen() : const LanguageScreen(firstRun: true), replace: true);
    });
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
    return Scaffold(
      backgroundColor: const Color(0xFFF3F8F7),
      body: Center(
        child: AnimatedOpacity(
          opacity: reduce ? 1 : _opacity,
          duration: const Duration(milliseconds: 900),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Directionality(
                textDirection: TextDirection.rtl,
                child: Text(
                  'بِسْمِ اللّٰهِ الرَّحْمٰنِ الرَّحِيْمِ',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontFamily: 'Amiri', fontSize: 34, color: _deep, height: 1.9),
                ),
              ),
              const SizedBox(height: 36),
              const Logo(size: 120),
              const SizedBox(height: 18),
              Text(
                l.appName,
                style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: _deep),
              ),
              const SizedBox(height: 4),
              Text(l.appSubtitle, style: const TextStyle(fontSize: 15, color: Color(0xFF55706C))),
            ],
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
    return Scaffold(
      appBar: AppBar(title: Text(l.language), automaticallyImplyLeading: !firstRun),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Center(child: Logo(size: 72)),
          const SizedBox(height: 12),
          Text(l.chooseLanguage, textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 4),
          Text(l.languageHint, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          for (final lang in appLanguages.where((x) => AppLocalizations.supportedLocales.any((loc) => loc.languageCode == x.code)))
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  minVerticalPadding: 14,
                  title: Text(
                    lang.nativeName,
                    style: TextStyle(fontFamily: lang.font, fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(lang.englishName, style: const TextStyle(fontFamily: 'NotoSans')),
                  trailing: s.languageCode == lang.code && s.hasChosenLanguage ? const Icon(Icons.check_circle, color: _teal) : const Icon(Icons.chevron_right),
                  onTap: () async {
                    await s.setLanguage(lang.code);
                    if (!context.mounted) return;
                    if (firstRun) {
                      go(context, const HomeScreen(), replace: true);
                    } else {
                      Navigator.of(context).pop();
                    }
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    void open(Widget w) {
      Navigator.of(context).pop();
      go(context, w);
    }

    return Drawer(
      child: SafeArea(
        child: ListView(
          children: [
            ListTile(
              leading: const Logo(size: 40),
              title: Text(l.appName, style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text(l.appSubtitle),
            ),
            const Divider(),
            ListTile(leading: const Icon(Icons.play_circle_outline), title: Text(l.startScreening), onTap: () => open(const ChildInfoScreen())),
            ListTile(leading: const Icon(Icons.history), title: Text(l.history), onTap: () => open(const HistoryScreen())),
            ListTile(leading: const Icon(Icons.favorite_border), title: Text(l.aboutAutism), onTap: () => open(const AboutScreen())),
            ListTile(leading: const Icon(Icons.translate), title: Text(l.language), onTap: () => open(const LanguageScreen())),
            ListTile(leading: const Icon(Icons.settings_outlined), title: Text(l.settings), onTap: () => open(const SettingsScreen())),
          ],
        ),
      ),
    );
  }
}

class InfoCardWidget extends StatelessWidget {
  final IconData icon;
  final String title, body;
  final Color? color;
  const InfoCardWidget({super.key, required this.icon, required this.title, required this.body, this.color});
  @override
  Widget build(BuildContext context) => Card(
    color: color,
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: _teal, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(body),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final tr = s.tr;
    final drafts = s.repo.drafts();
    final steps = [(Icons.child_care, l.step1), (Icons.checklist_rtl, l.step2), (Icons.insights, l.step3), (Icons.picture_as_pdf_outlined, l.step4)];
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        titleSpacing: 0,
        toolbarHeight: AppScope.of(context).language.tallScript ? 96 : 64,
        title: Row(
          children: [
            const Logo(size: 36),
            const SizedBox(width: 10),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.appName, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
                  Text(
                    l.appSubtitle,
                    style: const TextStyle(fontSize: 12, color: Color(0xFF55706C)),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(tooltip: l.history, icon: const Icon(Icons.history), onPressed: () => go(context, const HistoryScreen()).then((_) => setState(() {}))),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(colors: [Color(0xFF3E9E93), Color(0xFF6C9CC4)], begin: Alignment.topLeft, end: Alignment.bottomRight),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.heroTitle,
                  style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Text(l.heroBody, style: const TextStyle(color: Colors.white, fontSize: 15)),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    FilledButton.icon(
                      style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: _deep),
                      onPressed: () => go(context, const ChildInfoScreen()).then((_) => setState(() {})),
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: Text(l.startScreening),
                    ),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white70),
                      ),
                      onPressed: () => go(context, const AboutScreen()),
                      child: Text(l.learnMore),
                    ),
                  ],
                ),
              ],
            ),
          ),
          for (final d in drafts.take(2))
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Card(
                child: ListTile(
                  leading: const Icon(Icons.edit_note, color: _teal, size: 32),
                  title: Text(l.continueDraft, style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text(l.draftFor(d.child.childName.isEmpty ? d.child.parentName : d.child.childName)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => go(context, QuestionnaireScreen(record: d)).then((_) => setState(() {})),
                ),
              ),
            ),
          const SizedBox(height: 20),
          Text(l.howItWorks, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          for (var i = 0; i < steps.length; i++)
            Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: const Color(0xFFE3F1EF),
                  child: Icon(steps[i].$1, color: _teal),
                ),
                title: Text('${i + 1}. ${steps[i].$2}'),
              ),
            ),
          const SizedBox(height: 12),
          InfoCardWidget(icon: Icons.lock_outline, title: l.privacyTitle, body: l.privacyBody),
          InfoCardWidget(icon: Icons.info_outline, title: l.disclaimerTitle, body: tr(s.questionnaire.disclaimer), color: const Color(0xFFFFFBF2)),
        ],
      ),
    );
  }
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final tr = s.tr;
    return Scaffold(
      appBar: AppBar(title: Text(l.aboutAutism)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final c in s.questionnaire.about)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr(c.title),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: _deep),
                    ),
                    const SizedBox(height: 6),
                    Text(tr(c.body)),
                    if (c.sources.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(l.sourcesLabel, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                      for (final src in c.sources)
                        Directionality(
                          textDirection: TextDirection.ltr,
                          child: Text(
                            src,
                            style: const TextStyle(fontFamily: 'NotoSans', fontSize: 11, color: Color(0xFF4A6E9B)),
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              'Grow Awareness · ${s.questionnaire.version}',
              style: const TextStyle(fontFamily: 'NotoSans', fontSize: 11, color: Colors.black54),
            ),
          ),
          const SizedBox(height: 20),
          const _CreditsFooter(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

/// Credits shown at the bottom of About. Always this exact English text, left-to-right, in every language.
class _CreditsFooter extends StatelessWidget {
  const _CreditsFooter();
  static const lines = ['Under supervision of Dr. Azra', 'App is Created By: Muhammad Jawad (ECE Specialist/ Educationalist)', '', 'Karachi Medical Complex'];
  @override
  Widget build(BuildContext context) {
    return Directionality(
      key: const Key('credits'),
      textDirection: TextDirection.ltr,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Divider(height: 1, thickness: 1, indent: 32, endIndent: 32, color: Color(0xFFD5E3E0)),
          const SizedBox(height: 14),
          for (final t in lines)
            if (t.isEmpty)
              const SizedBox(height: 14)
            else
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Text(
                  t,
                  textAlign: TextAlign.center,
                  softWrap: true,
                  style: const TextStyle(fontFamily: 'NotoSans', fontFamilyFallback: [], fontSize: 13, height: 1.5, color: Color(0xFF55706C)),
                ),
              ),
        ],
      ),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.settings)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.translate),
              title: Text(l.language),
              subtitle: Text(s.language.nativeName),
              onTap: () => go(context, const LanguageScreen()),
            ),
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.textSize, style: const TextStyle(fontWeight: FontWeight.w600)),
                  Slider(value: s.textScale, min: 0.9, max: 1.5, divisions: 6, label: '${(s.textScale * 100).round()}%', onChanged: (v) => s.textScale = v),
                ],
              ),
            ),
          ),
          Card(
            child: SwitchListTile(title: Text(l.reduceMotion), subtitle: Text(l.reduceMotionHint), value: s.reduceMotion, onChanged: (v) => s.reduceMotion = v),
          ),
          Card(
            child: SwitchListTile(title: Text(l.focusMode), subtitle: Text(l.focusModeHint), value: s.focusMode, onChanged: (v) => s.focusMode = v),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.delete_outline, color: Color(0xFFA6463F)),
              title: Text(l.clearData),
              onTap: () async {
                final ok = await showDialog<bool>(
                  context: context,
                  builder: (c) => AlertDialog(
                    content: Text(l.clearDataConfirm),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l.cancel)),
                      FilledButton(onPressed: () => Navigator.pop(c, true), child: Text(l.delete)),
                    ],
                  ),
                );
                if (ok == true) {
                  await s.repo.clear();
                  s.refresh();
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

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
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = AppLocalizations.of(context);
    final tr = s.tr;
    final now = DateTime.now();
    final dob = _dob;
    final months = dob == null ? null : ChildInfo(parentName: '', childName: '', dob: dob).ageMonthsAt(now);
    final auto = months == null ? null : s.questionnaire.groupForAge(months);
    final group = _groupOverride != null ? s.questionnaire.groupById(_groupOverride!) : auto;
    Widget dd(String label, int? v, List<int> items, ValueChanged<int?> on, [String Function(int)? fmt]) => Expanded(
      child: DropdownButtonFormField<int>(
        initialValue: v,
        isExpanded: true,
        decoration: InputDecoration(labelText: label),
        items: [for (final i in items) DropdownMenuItem(value: i, child: Text(fmt?.call(i) ?? '$i'))],
        onChanged: on,
      ),
    );
    return Scaffold(
      appBar: AppBar(title: Text(l.childInfoTitle)),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _parent,
              decoration: InputDecoration(labelText: l.parentName, prefixIcon: const Icon(Icons.person_outline)),
              validator: (v) => (v == null || v.trim().isEmpty) ? l.requiredField : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _child,
              decoration: InputDecoration(labelText: l.childName, prefixIcon: const Icon(Icons.child_care)),
            ),
            const SizedBox(height: 12),
            Text(l.childSex),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              children: [
                ChoiceChip(label: Text(l.boy), selected: _sex == 'm', onSelected: (v) => setState(() => _sex = v ? 'm' : null)),
                ChoiceChip(label: Text(l.girl), selected: _sex == 'f', onSelected: (v) => setState(() => _sex = v ? 'f' : null)),
                ChoiceChip(label: Text(l.sexOther), selected: _sex == 'o', onSelected: (v) => setState(() => _sex = v ? 'o' : null)),
              ],
            ),
            const SizedBox(height: 16),
            Text(l.dateOfBirth, style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Row(
              children: [
                dd(l.day, _d, List.generate(31, (i) => i + 1), (v) => setState(() => _d = v)),
                const SizedBox(width: 8),
                dd(l.month, _m, List.generate(12, (i) => i + 1), (v) => setState(() => _m = v)),
                const SizedBox(width: 8),
                dd(l.year, _y, List.generate(16, (i) => now.year - i), (v) => setState(() => _y = v)),
              ],
            ),
            const SizedBox(height: 12),
            if (months != null) Text(l.ageMonths('$months')),
            if (months != null && auto == null) InfoCardWidget(icon: Icons.info_outline, title: l.tooYoung, body: tr(s.questionnaire.underTwelveNote)),
            if (group != null) ...[
              const SizedBox(height: 8),
              Card(
                color: const Color(0xFFE9F4F2),
                child: ListTile(
                  leading: const Icon(Icons.fact_check_outlined, color: _teal),
                  title: Text(l.ageGroupSelected(tr(group.label))),
                  trailing: PopupMenuButton<String>(
                    tooltip: l.changeGroup,
                    icon: const Icon(Icons.tune),
                    onSelected: (v) => setState(() => _groupOverride = v),
                    itemBuilder: (_) => [for (final g in s.questionnaire.groups) PopupMenuItem(value: g.id, child: Text(tr(g.label)))],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 20),
            FilledButton.icon(
              icon: const Icon(Icons.arrow_forward),
              label: Text(l.next),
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
            ),
          ],
        ),
      ),
    );
  }
}

// Re-exported for screens_flow.
typedef Group = AgeGroup;

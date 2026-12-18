import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'learning/catalog.dart';
import 'learning/progress.dart';
import 'questionnaire.dart';
import 'scoring.dart';
import 'storage.dart';

class AppLanguage {
  final String code, nativeName, englishName, font;
  final bool rtl;
  const AppLanguage(this.code, this.nativeName, this.englishName, this.font, this.rtl);

  /// Line height (multiple of font size) per script. Nastaliq is very tall: its glyphs reach
  /// about 1.5 em above and 1.1 em below the baseline, so it needs ~2.7 (the bundled font's
  /// metrics are rebalanced to 1.6/1.2 em by tool/subset_fonts.py). Naskh's own metrics are 1.7 em.
  double get lineHeight => switch (font) {
        'NotoNastaliqUrdu' => 2.7,
        'NotoNaskhArabic' => 1.85,
        'NotoSansDevanagari' => 1.6,
        _ => 1.35,
      };
  bool get tallScript => font == 'NotoNastaliqUrdu';
}

/// English and Urdu first, then the other languages.
const appLanguages = <AppLanguage>[
  AppLanguage('en', 'English', 'English', 'NotoSans', false),
  AppLanguage('ur', 'اردو', 'Urdu', 'NotoNastaliqUrdu', true),
  AppLanguage('ar', 'العربية', 'Arabic', 'NotoNaskhArabic', true),
  AppLanguage('hi', 'हिन्दी', 'Hindi', 'NotoSansDevanagari', false),
  AppLanguage('ps', 'پښتو', 'Pashto', 'NotoNaskhArabic', true),
  AppLanguage('pa', 'پنجابی', 'Punjabi (Shahmukhi)', 'NotoNastaliqUrdu', true),
  AppLanguage('sd', 'سنڌي', 'Sindhi', 'NotoNaskhArabic', true),
];

AppLanguage languageFor(String code) => appLanguages.firstWhere((l) => l.code == code, orElse: () => appLanguages.first);

class AppState extends ChangeNotifier {
  final SharedPreferences prefs;
  final Questionnaire questionnaire;
  final HistoryRepository repo;
  final Map<String, ContentTranslator> _tr = {};
  AppState(this.prefs, this.questionnaire) : repo = HistoryRepository(prefs) {
    learning = LearningProgress(prefs, notifyListeners);
  }

  /// Grow Together progress (saved, finished, recently opened), kept on this device.
  late final LearningProgress learning;

  /// The learning catalog, loaded on first use so the screening never waits for it.
  LearningCatalog? catalog;
  Future<LearningCatalog>? _catalogLoad;
  Future<LearningCatalog> loadCatalog() {
    if (catalog != null) return Future.value(catalog);
    return _catalogLoad ??= LearningCatalog.load().then((c) {
      catalog = c;
      return c;
    }).catchError((Object e) {
      _catalogLoad = null; // allow a retry
      throw e;
    });
  }

  /// Language lesson text is shown in ('en' or 'ur').
  String get lessonLanguage => learning.textLanguage(languageCode);

  static Future<AppState> load() async {
    final prefs = await SharedPreferences.getInstance();
    final q = Questionnaire.parse(await rootBundle.loadString('assets/questionnaire/questionnaire.json'));
    final s = AppState(prefs, q);
    await s.loadTranslations(s.languageCode);
    return s;
  }

  String? get _lang => prefs.getString('lang');
  bool get hasChosenLanguage => _lang != null;
  String get languageCode => _lang ?? 'en';
  AppLanguage get language => languageFor(languageCode);
  ContentTranslator get tr => _tr[languageCode] ?? ContentTranslator.identity;
  ScoringEngine get engine => ScoringEngine(questionnaire.rules);

  Future<ContentTranslator> translatorFor(String code) async {
    await loadTranslations(code);
    return _tr[code] ?? ContentTranslator.identity;
  }

  Future<void> loadTranslations(String code) async {
    if (code == 'en' || _tr.containsKey(code)) return;
    try {
      final raw = await rootBundle.loadString('assets/questionnaire/i18n/$code.json');
      _tr[code] = ContentTranslator((jsonDecode(raw) as Map<String, dynamic>).cast<String, String>());
    } catch (_) {
      _tr[code] = ContentTranslator.identity;
    }
  }

  Future<void> setLanguage(String code) async {
    await loadTranslations(code);
    await prefs.setString('lang', code);
    notifyListeners();
  }

  /// Onboarding shows once, for people who start fresh. Choosing a language on first run
  /// stores `false`; finishing or skipping onboarding stores `true`. Older installs have no
  /// key and never see it.
  bool get needsOnboarding => prefs.getBool('onboarded') == false;
  Future<void> markOnboarding({required bool done}) => prefs.setBool('onboarded', done);

  double get textScale => prefs.getDouble('textScale') ?? 1.0;
  set textScale(double v) {
    prefs.setDouble('textScale', v);
    notifyListeners();
  }

  bool get reduceMotion => prefs.getBool('reduceMotion') ?? false;
  set reduceMotion(bool v) {
    prefs.setBool('reduceMotion', v);
    notifyListeners();
  }

  bool get focusMode => prefs.getBool('focusMode') ?? false;
  set focusMode(bool v) {
    prefs.setBool('focusMode', v);
    notifyListeners();
  }

  void refresh() => notifyListeners();
}

class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child}) : super(notifier: state);
  static AppState of(BuildContext context) => context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;
}

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/gen/app_localizations.dart';
import 'src/app_state.dart';
import 'src/screens_main.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final state = await AppState.load();
  runApp(GrowCheckApp(state: state));
}

const kTeal = Color(0xFF2A8C82);
const kSplashBg = Color(0xFFF3F8F7);

/// On wide screens (tablets) the app is shown in a centred column of this width,
/// with slightly larger text, so lines stay short and easy to read.
const kWideBreakpoint = 700.0;
const kMaxContentWidth = 720.0;
const kWideTextBoost = 1.15;
const kWideBackdrop = Color(0xFFE3EEEC);

ThemeData buildTheme(AppLanguage lang) {
  final scheme = ColorScheme.fromSeed(seedColor: kTeal, surface: const Color(0xFFF8FBFB), secondary: const Color(0xFF5B8DB8));
  final base0 = ThemeData(useMaterial3: true, colorScheme: scheme, fontFamily: lang.font, fontFamilyFallback: const ['NotoSans']);
  TextStyle? fix(TextStyle? s) => s?.copyWith(height: lang.lineHeight, leadingDistribution: TextLeadingDistribution.even);
  final tt = base0.textTheme;
  final textTheme = TextTheme(
    displayLarge: fix(tt.displayLarge), displayMedium: fix(tt.displayMedium), displaySmall: fix(tt.displaySmall),
    headlineLarge: fix(tt.headlineLarge), headlineMedium: fix(tt.headlineMedium), headlineSmall: fix(tt.headlineSmall),
    titleLarge: fix(tt.titleLarge), titleMedium: fix(tt.titleMedium), titleSmall: fix(tt.titleSmall),
    bodyLarge: fix(tt.bodyLarge), bodyMedium: fix(tt.bodyMedium), bodySmall: fix(tt.bodySmall),
    labelLarge: fix(tt.labelLarge), labelMedium: fix(tt.labelMedium), labelSmall: fix(tt.labelSmall),
  );
  final base = base0.copyWith(textTheme: textTheme, primaryTextTheme: base0.primaryTextTheme.merge(textTheme));
  return base.copyWith(
    scaffoldBackgroundColor: const Color(0xFFF6FAF9),
    appBarTheme: const AppBarTheme(backgroundColor: Color(0xFFF6FAF9), foregroundColor: Color(0xFF1E4F4A), elevation: 0, centerTitle: false),
    cardTheme: CardThemeData(elevation: 0, color: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: const BorderSide(color: Color(0xFFE1ECEA)))),
    filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(minimumSize: const Size(64, 52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)))),
    outlinedButtonTheme: OutlinedButtonThemeData(style: OutlinedButton.styleFrom(minimumSize: const Size(64, 52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)))),
    inputDecorationTheme: InputDecorationTheme(filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14))),
  );
}

/// Material/Cupertino strings: use the language when Flutter supports it, otherwise Urdu (same script).
class _FallbackMaterial extends LocalizationsDelegate<MaterialLocalizations> {
  const _FallbackMaterial();
  @override
  bool isSupported(Locale locale) => true;
  @override
  Future<MaterialLocalizations> load(Locale locale) => GlobalMaterialLocalizations.delegate
      .load(GlobalMaterialLocalizations.delegate.isSupported(locale) && locale.languageCode != 'pa' ? locale : const Locale('ur'));
  @override
  bool shouldReload(covariant LocalizationsDelegate<MaterialLocalizations> old) => false;
}

class _FallbackCupertino extends LocalizationsDelegate<CupertinoLocalizations> {
  const _FallbackCupertino();
  @override
  bool isSupported(Locale locale) => true;
  @override
  Future<CupertinoLocalizations> load(Locale locale) => GlobalCupertinoLocalizations.delegate
      .load(GlobalCupertinoLocalizations.delegate.isSupported(locale) && locale.languageCode != 'pa' ? locale : const Locale('ur'));
  @override
  bool shouldReload(covariant LocalizationsDelegate<CupertinoLocalizations> old) => false;
}

class _DirWidgets extends DefaultWidgetsLocalizations {
  final TextDirection dir;
  const _DirWidgets(this.dir);
  @override
  TextDirection get textDirection => dir;
}

class _WidgetsDelegate extends LocalizationsDelegate<WidgetsLocalizations> {
  const _WidgetsDelegate();
  @override
  bool isSupported(Locale locale) => true;
  @override
  Future<WidgetsLocalizations> load(Locale locale) =>
      SynchronousFuture(_DirWidgets(languageFor(locale.languageCode).rtl ? TextDirection.rtl : TextDirection.ltr));
  @override
  bool shouldReload(covariant LocalizationsDelegate<WidgetsLocalizations> old) => false;
}

const appLocalizationsDelegates = <LocalizationsDelegate<dynamic>>[
  AppLocalizations.delegate,
  _FallbackMaterial(),
  _FallbackCupertino(),
  _WidgetsDelegate(),
];

class GrowCheckApp extends StatelessWidget {
  final AppState state;
  final Widget? home;
  const GrowCheckApp({super.key, required this.state, this.home});

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: state,
      child: ListenableBuilder(
        listenable: state,
        builder: (context, _) {
          final lang = state.language;
          return MaterialApp(
            title: 'Grow Awareness',
            debugShowCheckedModeBanner: false,
            theme: buildTheme(lang),
            locale: Locale(lang.code),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: appLocalizationsDelegates,
            builder: (context, child) {
              final mq = MediaQuery.of(context);
              final reduce = state.reduceMotion || mq.disableAnimations;
              final wide = mq.size.width >= kWideBreakpoint;
              final width = wide ? kMaxContentWidth : mq.size.width;
              final content = MediaQuery(
                data: mq.copyWith(
                  size: Size(width, mq.size.height),
                  textScaler: TextScaler.linear(state.textScale * (wide ? kWideTextBoost : 1)),
                  disableAnimations: reduce,
                ),
                child: Directionality(textDirection: lang.rtl ? TextDirection.rtl : TextDirection.ltr, child: child!),
              );
              if (!wide) return content;
              return ColoredBox(
                color: kWideBackdrop,
                child: Center(
                  child: DecoratedBox(
                    decoration: const BoxDecoration(boxShadow: [BoxShadow(color: Color(0x1A1E4F4A), blurRadius: 24)]),
                    child: SizedBox(width: width, child: ClipRect(child: content)),
                  ),
                ),
              );
            },
            home: home ?? const SplashScreen(),
          );
        },
      ),
    );
  }
}

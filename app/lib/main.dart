import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/gen/app_localizations.dart';
import 'src/app_state.dart';
import 'src/design/theme.dart';
import 'src/screens_main.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final state = await AppState.load();
  runApp(GrowCheckApp(state: state));
}

/// On wide screens (tablets) the app is shown in a centred column of this width,
/// with slightly larger text, so lines stay short and easy to read.
const kWideBreakpoint = 700.0;
const kMaxContentWidth = 720.0;
const kWideTextBoost = 1.15;
const kWideBackdrop = Color(0xFFE4EEEA);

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
                    decoration: const BoxDecoration(boxShadow: [BoxShadow(color: Color(0x1A174E48), blurRadius: 24)]),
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

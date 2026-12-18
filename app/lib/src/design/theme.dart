import 'package:flutter/material.dart';
import '../app_state.dart';
import 'tokens.dart';

/// Latin display face for hero and screen titles. Other scripts keep their own fonts.
const kDisplayLatin = 'DMSerifDisplay';

/// Named type roles. Read them with `context.type`.
///
/// Each role is built from the language's own font and line height, so Urdu Nastaliq,
/// Naskh and Devanagari are never forced into Latin metrics.
class AppType {
  final TextStyle hero, title, section, cardTitle, question, body, bodyStrong, button, label, caption, disclaimer;
  const AppType._({
    required this.hero,
    required this.title,
    required this.section,
    required this.cardTitle,
    required this.question,
    required this.body,
    required this.bodyStrong,
    required this.button,
    required this.label,
    required this.caption,
    required this.disclaimer,
  });

  factory AppType.of(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return AppType._(
      hero: t.displaySmall!,
      title: t.headlineSmall!,
      section: t.titleLarge!,
      cardTitle: t.titleMedium!,
      question: t.bodyLarge!,
      body: t.bodyMedium!,
      bodyStrong: t.bodyMedium!.copyWith(fontWeight: FontWeight.w700),
      button: t.labelLarge!,
      label: t.labelMedium!,
      caption: t.bodySmall!,
      disclaimer: t.labelSmall!,
    );
  }
}

extension AppTypeX on BuildContext {
  AppType get type => AppType.of(this);
}

ThemeData buildTheme(AppLanguage lang) {
  final latin = lang.font == 'NotoSans';
  final h = lang.lineHeight;
  TextStyle s(double size, FontWeight w, {Color color = AppColors.text, double? height, String? family, double spacing = 0}) => TextStyle(
        fontFamily: family ?? lang.font,
        fontFamilyFallback: const ['NotoSans'],
        fontSize: size,
        fontWeight: w,
        color: color,
        height: height ?? h,
        letterSpacing: spacing,
        leadingDistribution: TextLeadingDistribution.even,
      );
  // Display roles: an editorial serif for Latin; the script's own bold face elsewhere.
  TextStyle display(double latinSize, double size) =>
      latin ? s(latinSize, FontWeight.w400, color: AppColors.deep, height: 1.12, family: kDisplayLatin, spacing: -0.2) : s(size, FontWeight.w700, color: AppColors.deep);

  final textTheme = TextTheme(
    displayLarge: display(40, 32),
    displayMedium: display(36, 29),
    displaySmall: display(33, 26), // hero
    headlineLarge: display(30, 24),
    headlineMedium: display(28, 23),
    headlineSmall: display(26, 21), // screen title
    titleLarge: s(19, FontWeight.w700, color: AppColors.deep), // section
    titleMedium: s(16.5, FontWeight.w700), // card title
    titleSmall: s(15, FontWeight.w700),
    bodyLarge: s(17, FontWeight.w600), // question
    bodyMedium: s(15, FontWeight.w400), // body
    bodySmall: s(13, FontWeight.w400, color: AppColors.textMuted), // caption
    labelLarge: s(16, FontWeight.w700), // button
    labelMedium: s(13, FontWeight.w700, color: AppColors.textMuted), // label
    labelSmall: s(12, FontWeight.w400, color: AppColors.textMuted), // disclaimer
  );

  final scheme = ColorScheme.fromSeed(
    seedColor: AppColors.primary,
    primary: AppColors.primary,
    onPrimary: Colors.white,
    primaryContainer: AppColors.mint,
    onPrimaryContainer: AppColors.deep,
    secondary: AppColors.sage,
    secondaryContainer: AppColors.mint,
    onSecondaryContainer: AppColors.deep,
    tertiary: AppColors.accent,
    surface: AppColors.surface,
    onSurface: AppColors.text,
    onSurfaceVariant: AppColors.textMuted,
    outline: AppColors.borderStrong,
    outlineVariant: AppColors.border,
    error: AppColors.caution,
  );
  final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.md));
  final buttonText = textTheme.labelLarge!;
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    fontFamily: lang.font,
    fontFamilyFallback: const ['NotoSans'],
    textTheme: textTheme,
    primaryTextTheme: textTheme,
    scaffoldBackgroundColor: AppColors.background,
    splashFactory: InkSparkle.splashFactory,
  );
  return base.copyWith(
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.background,
      surfaceTintColor: Colors.transparent,
      foregroundColor: AppColors.deep,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: textTheme.titleLarge,
      toolbarHeight: lang.tallScript ? 72 : 60,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.lg), side: const BorderSide(color: AppColors.border)),
    ),
    dividerTheme: const DividerThemeData(color: AppColors.border, thickness: 1, space: 1),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(64, kTouchTarget),
        padding: const EdgeInsets.symmetric(horizontal: Space.xl, vertical: Space.md),
        shape: shape,
        textStyle: buttonText,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        disabledBackgroundColor: AppColors.border,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(64, kTouchTarget),
        padding: const EdgeInsets.symmetric(horizontal: Space.lg, vertical: Space.md),
        shape: shape,
        textStyle: buttonText,
        foregroundColor: AppColors.primary,
        side: const BorderSide(color: AppColors.borderStrong),
        backgroundColor: AppColors.surface,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(minimumSize: const Size(48, 48), shape: shape, textStyle: buttonText, foregroundColor: AppColors.primary),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: Space.lg, vertical: Space.lg),
      labelStyle: textTheme.bodyMedium!.copyWith(color: AppColors.textMuted),
      floatingLabelStyle: textTheme.bodyMedium!.copyWith(color: AppColors.primary),
      prefixIconColor: AppColors.textMuted,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(Radii.md), borderSide: const BorderSide(color: AppColors.border)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(Radii.md), borderSide: const BorderSide(color: AppColors.border)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(Radii.md), borderSide: const BorderSide(color: AppColors.primary, width: 1.6)),
      errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(Radii.md), borderSide: const BorderSide(color: AppColors.caution)),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.surface,
      selectedColor: AppColors.mint,
      side: const BorderSide(color: AppColors.border),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.pill)),
      labelStyle: textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w600),
      checkmarkColor: AppColors.primary,
      padding: const EdgeInsets.symmetric(horizontal: Space.sm, vertical: Space.xs),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      indicatorColor: AppColors.mint,
      height: lang.tallScript ? 84 : 72,
      elevation: 0,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (st) => textTheme.labelMedium!.copyWith(color: st.contains(WidgetState.selected) ? AppColors.deep : AppColors.textMuted, height: lang.tallScript ? 1.8 : null),
      ),
      iconTheme: WidgetStateProperty.resolveWith((st) => IconThemeData(color: st.contains(WidgetState.selected) ? AppColors.primary : AppColors.textMuted, size: 24)),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((st) => st.contains(WidgetState.selected) ? Colors.white : AppColors.textMuted),
      trackColor: WidgetStateProperty.resolveWith((st) => st.contains(WidgetState.selected) ? AppColors.primary : AppColors.mintSoft),
      trackOutlineColor: WidgetStateProperty.resolveWith((st) => st.contains(WidgetState.selected) ? AppColors.primary : AppColors.borderStrong),
    ),
    sliderTheme: const SliderThemeData(activeTrackColor: AppColors.primary, inactiveTrackColor: AppColors.mint, thumbColor: AppColors.primary, trackHeight: 6),
    progressIndicatorTheme: const ProgressIndicatorThemeData(color: AppColors.primary, linearTrackColor: AppColors.mint),
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.xl)),
      titleTextStyle: textTheme.titleLarge,
      contentTextStyle: textTheme.bodyMedium,
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      showDragHandle: true,
      dragHandleColor: AppColors.borderStrong,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(Radii.xl))),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.deep,
      contentTextStyle: textTheme.bodyMedium!.copyWith(color: Colors.white),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.md)),
    ),
    listTileTheme: ListTileThemeData(iconColor: AppColors.primary, titleTextStyle: textTheme.titleMedium, subtitleTextStyle: textTheme.bodySmall),
    expansionTileTheme: const ExpansionTileThemeData(iconColor: AppColors.primary, collapsedIconColor: AppColors.textMuted, shape: Border(), collapsedShape: Border()),
    popupMenuTheme: PopupMenuThemeData(color: AppColors.surface, surfaceTintColor: Colors.transparent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.md))),
    iconTheme: const IconThemeData(color: AppColors.primary, size: IconSizes.md),
  );
}

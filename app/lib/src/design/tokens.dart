import 'package:flutter/material.dart';

/// Grow Awareness design tokens. Every colour, size and duration used by screens comes from here.
///
/// Brand colours are separate from result-zone colours (see `zones.dart`): zones keep their
/// clinical meaning and are never used for decoration.
abstract final class AppColors {
  static const primary = Color(0xFF176D60);
  static const deep = Color(0xFF174E48);
  static const sage = Color(0xFF82B69A);
  static const mint = Color(0xFFDCEFE8);
  static const mintSoft = Color(0xFFEAF5F0);
  static const background = Color(0xFFF3F8F6);
  static const surface = Color(0xFFFFFFFF);
  static const accent = Color(0xFFE3AD64);
  static const accentSoft = Color(0xFFFBF1E2);
  static const accentText = Color(0xFF8A5A1C);
  static const text = Color(0xFF203E39);
  static const textMuted = Color(0xFF647D76);
  static const border = Color(0xFFDCE8E3);
  static const borderStrong = Color(0xFFB9D2C9);
  static const caution = Color(0xFFB5652A);
  static const destructive = Color(0xFFA6463F);
  static const shadow = Color(0x14174E48);
}

abstract final class Space {
  static const xxs = 2.0;
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const xxl = 32.0;
  static const xxxl = 48.0;

  /// Horizontal page padding.
  static const page = 20.0;
}

abstract final class Radii {
  static const sm = 10.0;
  static const md = 14.0;
  static const lg = 20.0;
  static const xl = 28.0;
  static const pill = 999.0;
}

abstract final class Elevations {
  static const none = <BoxShadow>[];
  static const soft = [BoxShadow(color: AppColors.shadow, blurRadius: 20, offset: Offset(0, 6))];
  static const raised = [BoxShadow(color: Color(0x1F174E48), blurRadius: 28, offset: Offset(0, 10))];
}

abstract final class IconSizes {
  static const sm = 18.0;
  static const md = 22.0;
  static const lg = 28.0;
  static const xl = 40.0;
}

abstract final class Motion {
  static const fast = Duration(milliseconds: 150);
  static const normal = Duration(milliseconds: 260);
  static const slow = Duration(milliseconds: 420);
}

/// Minimum comfortable touch target.
const kTouchTarget = 52.0;

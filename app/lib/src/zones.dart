import 'package:flutter/material.dart';
import '../l10n/gen/app_localizations.dart';

/// Calm, low-saturation zone colours (white text passes contrast on all four).
const zoneColors = <String, Color>{
  'Green': Color(0xFF3F7F5A),
  'Grey': Color(0xFF66717C),
  'Orange': Color(0xFFA9622A),
  'Red': Color(0xFFA6463F),
};

const zoneIcons = <String, IconData>{
  'Green': Icons.check_circle_outline,
  'Grey': Icons.visibility_outlined,
  'Orange': Icons.medical_services_outlined,
  'Red': Icons.local_hospital_outlined,
};

String zoneLabel(AppLocalizations l, String z) => switch (z) {
      'Green' => l.zoneGreen,
      'Grey' => l.zoneGrey,
      'Orange' => l.zoneOrange,
      _ => l.zoneRed,
    };

/// Label for the stored child sex value ('m', 'f', 'o'); null when not given.
String? sexLabel(AppLocalizations l, String? sex) => switch (sex) {
      'm' => l.boy,
      'f' => l.girl,
      'o' => l.sexOther,
      _ => null,
    };

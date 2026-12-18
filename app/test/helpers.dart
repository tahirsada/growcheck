import 'dart:io';
import 'package:flutter/services.dart';

/// Loads the real app fonts (and Material icons) so goldens / PDF rasterisation use real glyphs.
Future<void> loadAppFonts() async {
  const fams = {
    'NotoSans': ['NotoSans-Regular.ttf', 'NotoSans-Bold.ttf'],
    'NotoNastaliqUrdu': ['NotoNastaliqUrdu-Regular.ttf', 'NotoNastaliqUrdu-Bold.ttf'],
    'NotoNaskhArabic': ['NotoNaskhArabic-Regular.ttf', 'NotoNaskhArabic-Bold.ttf'],
    'NotoSansDevanagari': ['NotoSansDevanagari-Regular.ttf', 'NotoSansDevanagari-Bold.ttf'],
    'Amiri': ['Amiri-Regular.ttf'],
    'DMSerifDisplay': ['DMSerifDisplay-Regular.ttf'],
  };
  for (final e in fams.entries) {
    final loader = FontLoader(e.key);
    for (final f in e.value) {
      loader.addFont(Future.value(ByteData.sublistView(File('assets/fonts/$f').readAsBytesSync())));
    }
    await loader.load();
  }
  final flutterRoot = Platform.environment['FLUTTER_ROOT'] ?? '/home/box/sdk/flutter';
  final icons = File('$flutterRoot/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
  if (icons.existsSync()) {
    final l = FontLoader('MaterialIcons')..addFont(Future.value(ByteData.sublistView(icons.readAsBytesSync())));
    await l.load();
  }
}

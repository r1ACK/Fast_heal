import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTheme {
  static ThemeData build(Brightness b) {
    final dark = b == Brightness.dark;
    final bg = dark ? AppColors.darkBg : AppColors.lightBg;
    final fg = dark ? Colors.white : const Color(0xFF111114);

    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.red,
      brightness: b,
    ).copyWith(primary: AppColors.red, surface: bg, onSurface: fg);

    // Anuphan: ฟอนต์ไทยทรงทันสมัย เป็นมิตร อ่านง่ายทั้งไทยและอังกฤษ
    final textTheme = GoogleFonts.anuphanTextTheme(
      ThemeData(brightness: b).textTheme,
    ).apply(bodyColor: fg, displayColor: fg);

    return ThemeData(
      useMaterial3: true,
      brightness: b,
      colorScheme: scheme,
      scaffoldBackgroundColor: bg,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        foregroundColor: fg,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
    );
  }
}

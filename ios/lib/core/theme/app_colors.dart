import 'package:flutter/material.dart';

/// สีหลักของแอป: แดง ขาว ดำ
class AppColors {
  static const red = Color(0xFFD0102B);
  static const redDeep = Color(0xFF9E0A20);

  static const lightBg = Color(0xFFFFFFFF);
  static const lightCard = Color(0xFFF6F6F7);
  static const lightBorder = Color(0xFFE4E4E7);

  static const darkBg = Color(0xFF0B0B0D);
  static const darkCard = Color(0xFF17171A);
  static const darkBorder = Color(0xFF2A2A2F);
}

/// ตัวช่วยดึงสีตามธีมปัจจุบัน เรียกใช้ได้ว่า context.cardColor
extension ThemeColors on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
  Color get cardColor => isDark ? AppColors.darkCard : AppColors.lightCard;
  Color get borderColor => isDark ? AppColors.darkBorder : AppColors.lightBorder;
  Color get mutedText => isDark ? const Color(0xFFA1A1AA) : const Color(0xFF6B6B73);
}

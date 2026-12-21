import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/home/home_screen.dart';

class FastHealApp extends StatelessWidget {
  const FastHealApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fast Heal',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.build(Brightness.light),
      darkTheme: AppTheme.build(Brightness.dark),
      // ไม่มีปุ่มสลับธีมแล้ว แอปจะตามโหมดของมือถือ (สว่าง/มืด) อัตโนมัติ
      themeMode: ThemeMode.system,
      home: const HomeScreen(),
    );
  }
}

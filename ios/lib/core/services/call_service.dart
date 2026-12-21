import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class CallService {
  static const emergencyNumber = '1669';

  /// เปิดหน้าโทรพร้อมเบอร์ (ผู้ใช้กดโทรเอง เพื่อความปลอดภัย)
  static Future<void> call(BuildContext context, [String number = emergencyNumber]) async {
    final uri = Uri(scheme: 'tel', path: number);
    var ok = false;
    try {
      ok = await launchUrl(uri);
    } catch (_) {}
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('เปิดหน้าโทรไม่ได้ กรุณากดโทร $number ด้วยตัวเอง')),
      );
    }
  }
}

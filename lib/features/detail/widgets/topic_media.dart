import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// แสดงรูปของอาการ รองรับ 2 แบบ
///  - path ในแอป เช่น  assets/images/burn.png
///  - ลิงก์เว็บ เช่น   https://xxxx.supabase.co/storage/v1/object/public/...
/// ถ้าไม่มีรูปหรือโหลดไม่สำเร็จ จะแสดงกล่องว่างแทน แอปไม่พัง
class TopicMedia extends StatelessWidget {
  const TopicMedia({super.key, required this.media});
  final String? media;

  @override
  Widget build(BuildContext context) {
    final m = media;
    if (m == null || m.isEmpty) return _placeholder(context);

    final Widget image = m.startsWith('http')
        ? Image.network(
            m,
            fit: BoxFit.cover,
            width: double.infinity,
            loadingBuilder: (_, child, progress) =>
                progress == null ? child : _placeholder(context, loading: true),
            errorBuilder: (_, __, ___) => _placeholder(context),
          )
        : Image.asset(
            m,
            fit: BoxFit.cover,
            width: double.infinity,
            errorBuilder: (_, __, ___) => _placeholder(context),
          );

    return ClipRRect(borderRadius: BorderRadius.circular(20), child: image);
  }

  Widget _placeholder(BuildContext context, {bool loading = false}) {
    return Container(
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.borderColor),
      ),
      child: Center(
        child: loading
            ? const CircularProgressIndicator(color: AppColors.red)
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.image_outlined, size: 40, color: context.mutedText),
                  const SizedBox(height: 6),
                  Text('ยังไม่มีรูปประกอบ',
                      style: TextStyle(fontSize: 13, color: context.mutedText)),
                ],
              ),
      ),
    );
  }
}

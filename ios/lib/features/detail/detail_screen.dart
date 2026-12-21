import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/sos_pill_button.dart';
import '../../data/models/first_aid_topic.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.topic});
  final FirstAidTopic topic;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(topic.title, style: const TextStyle(fontSize: 18))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
        children: [
          // พื้นที่รูป/อนิเมชันการบาดเจ็บ (placeholder)
          // ภายหลังแทนด้วย Image.asset(topic.media) หรือ Lottie.asset(...)
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Container(
              decoration: BoxDecoration(
                color: context.cardColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: context.borderColor),
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.play_circle_outline, size: 40, color: context.mutedText),
                    const SizedBox(height: 6),
                    Text('พื้นที่สำหรับรูปหรืออนิเมชัน',
                        style: TextStyle(fontSize: 13, color: context.mutedText)),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(topic.summary, style: const TextStyle(fontSize: 16, height: 1.5)),

          if (topic.warnings.isNotEmpty) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.red.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.red.withValues(alpha: 0.5)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('ห้ามทำ / ระวัง',
                      style: TextStyle(
                          color: AppColors.red, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  for (final w in topic.warnings)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(w, style: const TextStyle(height: 1.45)),
                    ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 24),
          const Text('ขั้นตอนการปฐมพยาบาล',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),

          for (var i = 0; i < topic.steps.length; i++)
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: context.cardColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: context.borderColor),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                        color: AppColors.red, shape: BoxShape.circle),
                    child: Text('${i + 1}',
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w700)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(topic.steps[i],
                        style: const TextStyle(fontSize: 16, height: 1.5)),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 8),
          Text(
            'เนื้อหานี้ไม่สามารถใช้แทนการรักษาพยาบาลได้ หากอาการรุนแรงโทร 1669',
            style: TextStyle(fontSize: 12, color: context.mutedText),
          ),
        ],
      ),
      // ปุ่มโทร 1669 ลอยล่างทุกหน้าอาการ
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: const SosPillButton(),
        ),
      ),
    );
  }
}

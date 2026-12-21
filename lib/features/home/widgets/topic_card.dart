import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/models/first_aid_topic.dart';

class TopicCard extends StatelessWidget {
  const TopicCard({super.key, required this.topic, required this.onTap});
  final FirstAidTopic topic;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isEmergency = topic.urgency == 'emergency';
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: context.cardColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: context.borderColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ช่องไอคอน/รูป: ตอนนี้เป็น placeholder ไว้ใส่รูปจริงทีหลัง
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: context.isDark ? const Color(0xFF2B2B30) : Colors.black,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.medical_services_outlined,
                  color: Colors.white, size: 22),
            ),
            const Spacer(),
            Text(topic.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
            const SizedBox(height: 4),
            Text(
              topic.urgencyLabel,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isEmergency ? AppColors.red : context.mutedText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

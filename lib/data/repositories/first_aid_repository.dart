import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/config/supabase_config.dart';
import '../models/first_aid_topic.dart';

/// ชั้นดึงข้อมูลเพียงจุดเดียวของแอป
/// 1) ลองดึงจาก Supabase ก่อน (รอไม่เกิน 6 วินาที)
/// 2) ถ้าไม่มีเน็ต หรือยังไม่ได้ตั้งค่า ใช้ข้อมูลสำรองในเครื่อง
/// แอปฉุกเฉินต้องเปิดได้เสมอ แม้ไม่มีสัญญาณ
class FirstAidRepository {
  Future<List<FirstAidTopic>> loadTopics() async {
    if (SupabaseConfig.isConfigured) {
      try {
        final rows = await Supabase.instance.client
            .from('first_aid_topics')
            .select()
            .eq('is_published', true)
            .order('sort_order')
            .timeout(const Duration(seconds: 6));
        final list = rows.map(FirstAidTopic.fromJson).toList();
        if (list.isNotEmpty) return list;
      } catch (e) {
        debugPrint('Supabase error, ใช้ข้อมูลในเครื่องแทน: $e');
      }
    }
    return _loadLocal();
  }

  Future<List<FirstAidTopic>> _loadLocal() async {
    final raw = await rootBundle.loadString('assets/data/first_aid.json');
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => FirstAidTopic.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}

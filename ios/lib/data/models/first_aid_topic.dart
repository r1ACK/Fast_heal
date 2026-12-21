/// ข้อมูล 1 อาการ/การบาดเจ็บ ตรงกับ 1 object ใน first_aid.json
class FirstAidTopic {
  final String id;
  final String title;
  final String category;
  final String urgency; // emergency | urgent | normal
  final List<String> keywords;
  final String summary;
  final List<String> steps;
  final List<String> warnings;
  final String? media; // path รูปหรือ Lottie ไว้ใช้ภายหลัง

  const FirstAidTopic({
    required this.id,
    required this.title,
    required this.category,
    required this.urgency,
    required this.keywords,
    required this.summary,
    required this.steps,
    required this.warnings,
    this.media,
  });

  factory FirstAidTopic.fromJson(Map<String, dynamic> j) => FirstAidTopic(
        id: j['id'] as String,
        title: j['title'] as String,
        category: j['category'] as String,
        urgency: j['urgency'] as String,
        keywords: List<String>.from(j['keywords'] ?? const []),
        summary: j['summary'] as String? ?? '',
        steps: List<String>.from(j['steps'] ?? const []),
        warnings: List<String>.from(j['warnings'] ?? const []),
        media: (j['media_url'] ?? j['media']) as String?,
      );

  String get urgencyLabel => switch (urgency) {
        'emergency' => 'ฉุกเฉิน',
        'urgent' => 'ด่วน',
        _ => 'ดูแลเบื้องต้น',
      };

  /// ใช้ค้นหา: ตรงกับชื่อ หมวด หรือคีย์เวิร์ดใดก็ได้
  bool matches(String q) {
    final s = q.trim().toLowerCase();
    if (s.isEmpty) return true;
    return title.toLowerCase().contains(s) ||
        category.toLowerCase().contains(s) ||
        keywords.any((k) => k.toLowerCase().contains(s));
  }
}

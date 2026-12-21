/// ใส่ค่าจาก Supabase: Project Settings > API
/// anon key เป็นกุญแจสาธารณะ ใส่ในแอปได้ เพราะเราเปิด RLS ให้อ่านอย่างเดียว
/// ห้ามใส่ service_role key ในแอปเด็ดขาด
class SupabaseConfig {
  static const url = 'YOUR_SUPABASE_URL';
  static const anonKey = 'YOUR_SUPABASE_ANON_KEY';

  /// ถ้ายังไม่ได้ใส่ค่า แอปจะใช้ข้อมูลในเครื่อง (assets/data/first_aid.json) แทน
  static bool get isConfigured =>
      !url.startsWith('YOUR_') && !anonKey.startsWith('YOUR_');
}

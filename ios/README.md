# Fast Heal

1. flutter create fast_heal --org com.example
2. คัดลอก lib, assets, pubspec.yaml ทับของเดิม (ลบ lib/core/theme/theme_provider.dart และ lib/features/home/widgets/sos_button.dart ถ้ายังเหลือ)
3. AndroidManifest.xml: เพิ่ม INTERNET permission, queries DIAL, android:label="Fast Heal"
4. Supabase: รัน supabase/schema.sql ใน SQL Editor แล้วใส่ URL กับ anon key ใน lib/core/config/supabase_config.dart
5. flutter pub get
6. flutter run -d edge

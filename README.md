# Fast Heal
1. flutter create fast_heal --org com.example
2. คัดลอก lib, assets, supabase, pubspec.yaml ทับของเดิม
3. AndroidManifest.xml: INTERNET, queries DIAL, android:label="Fast Heal"
4. Supabase: รัน supabase/schema.sql แล้วใส่ URL กับ anon key ใน lib/core/config/supabase_config.dart
5. ใส่รูปใน assets/images ชื่อ unconscious.png burn.png snakebite.png fracture.png
6. flutter pub get && flutter run -d edge

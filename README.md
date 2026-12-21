# Fast Heal (โครงโปรเจกต์ 20%)

1. flutter create fast_heal --org com.example
2. (ไฟล์ android/app/src/main/AndroidManifest.xml: เปลี่ยน android:label เป็น "Fast Heal")
2. คัดลอกโฟลเดอร์ lib, assets และไฟล์ pubspec.yaml ทับของเดิม
3. เพิ่มใน android/app/src/main/AndroidManifest.xml ก่อนปิด </manifest>:

   <queries>
     <intent>
       <action android:name="android.intent.action.DIAL"/>
       <data android:scheme="tel"/>
     </intent>
   </queries>

   และเพิ่มบรรทัดนี้เหนือ <application ...>:
   <uses-permission android:name="android.permission.INTERNET"/>

4. flutter pub get
5. flutter run

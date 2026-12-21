-- Fast Heal: ตารางข้อมูลปฐมพยาบาล (4 อาการ)
-- วิธีใช้: Supabase Dashboard > SQL Editor > New query > วางทั้งไฟล์ > Run
-- รันซ้ำได้ ไม่เกิดข้อมูลซ้ำ

create table if not exists public.first_aid_topics (
  id            text primary key,
  title         text not null,
  category      text not null,
  urgency       text not null check (urgency in ('emergency', 'urgent', 'normal')),
  keywords      text[] not null default '{}',
  summary       text not null default '',
  steps         text[] not null default '{}',
  warnings      text[] not null default '{}',
  media_url     text,
  sort_order    int not null default 0,
  is_published  boolean not null default true,
  created_at    timestamptz not null default now(),
  updated_at    timestamptz not null default now()
);

alter table public.first_aid_topics enable row level security;

drop policy if exists "public read published" on public.first_aid_topics;
create policy "public read published"
  on public.first_aid_topics
  for select
  to anon, authenticated
  using (is_published = true);

-- ลบอาการเก่าที่ไม่ใช้แล้ว (cpr, choking, bleeding, nosebleed)
delete from public.first_aid_topics where id not in ('unconscious', 'burn', 'snakebite', 'fracture');

insert into public.first_aid_topics
  (id, title, category, urgency, keywords, summary, steps, warnings, media_url, sort_order)
values
  ('unconscious', 'หมดสติ', 'หัวใจและการหายใจ', 'emergency', array['หมดสติ', 'สลบ', 'เป็นลม', 'ไม่ตอบสนอง', 'cpr', 'ปั๊มหัวใจ', 'หัวใจหยุด', 'ไม่หายใจ']::text[], 'ถ้าตบไหล่เรียกแล้วไม่ตอบสนอง ให้โทร 1669 ทันที แล้วดูการหายใจ ถ้าไม่หายใจปกติให้เริ่ม CPR', array['ตรวจว่าที่เกิดเหตุปลอดภัย ตบไหล่แรงๆ แล้วเรียกเสียงดัง ถ้าไม่ตอบสนองให้โทร 1669 ทันที เปิดสปีกเกอร์ไว้ให้เจ้าหน้าที่แนะนำ', 'ให้คนอื่นไปหาเครื่อง AED ถ้ามี', 'แหงนหน้าและเชยคางเบาๆ ดูว่าหน้าอกขยับไหม ใช้เวลาไม่เกิน 10 วินาที', 'ถ้าไม่หายใจ หรือหายใจเฮือกผิดปกติ ให้เริ่ม CPR วางส้นมือกลางหน้าอก กดลึกประมาณ 5-6 เซนติเมตร จังหวะ 100-120 ครั้งต่อนาที ปล่อยให้อกคืนตัวทุกครั้ง', 'ถ้าเคยอบรม ให้เป่าปาก 2 ครั้งต่อกด 30 ครั้ง ถ้าไม่เคยอบรมให้กดอย่างเดียวต่อเนื่อง จนทีมกู้ชีพมาถึงหรือเริ่มหายใจเอง', 'ถ้าหายใจปกติ ให้จัดท่านอนตะแคงกึ่งคว่ำ คอยดูการหายใจตลอด และรอทีมกู้ชีพ']::text[], array['ห้ามหยุดกดเพื่อคลำชีพจรนานเกินไป', 'ห้ามให้น้ำหรืออาหารคนที่ไม่รู้สึกตัว', 'ห้ามขยับตัวคนที่สงสัยว่าคอหรือหลังบาดเจ็บ ยกเว้นต้องทำ CPR']::text[], 'assets/images/unconscious.png', 1),
  ('burn', 'แผลไฟไหม้', 'ความร้อนและสารเคมี', 'urgent', array['ไฟไหม้', 'น้ำร้อนลวก', 'ลวก', 'burn', 'แผลพุพอง', 'ตุ่มน้ำ']::text[], 'ทำให้แผลเย็นลงเร็วที่สุดเพื่อลดความเจ็บปวดและความเสียหายของผิว', array['ถอดเครื่องประดับหรือเสื้อผ้าที่ไม่ติดแผลออกก่อนที่จะบวม', 'ราดน้ำสะอาดอุณหภูมิห้องไหลผ่านแผลอย่างน้อย 20 นาที', 'ปิดแผลหลวมๆ ด้วยผ้าสะอาดหรือผ้าปิดแผลชนิดไม่ติดแผล', 'ถ้าแผลกว้าง ลึก อยู่ที่หน้า มือ ข้อต่อ หรือผู้บาดเจ็บเป็นเด็ก ให้ไปโรงพยาบาลหรือโทร 1669']::text[], array['ห้ามใช้น้ำแข็ง ยาสีฟัน หรือเนยทาแผล', 'ห้ามเจาะตุ่มน้ำ', 'ห้ามลอกผ้าที่ติดแผลออกเอง']::text[], 'assets/images/burn.png', 2),
  ('snakebite', 'งูกัด', 'สัตว์กัดต่อย', 'emergency', array['งู', 'งูกัด', 'งูพิษ', 'งูเห่า', 'งูจงอาง', 'งูเขียว', 'แมวเซา', 'snake']::text[], 'ไม่ต้องรู้ชนิดงู ให้รีบไปโรงพยาบาลที่มีเซรุ่มแก้พิษงูโดยเร็วที่สุด และขยับตัวให้น้อยที่สุด', array['ถอยห่างจากงูให้ไกล ไม่พยายามจับหรือตีงู ถ้าปลอดภัยให้ถ่ายรูปงูไว้', 'โทร 1669 หรือรีบไปโรงพยาบาลทันที จดเวลาที่ถูกกัดไว้', 'ให้ผู้ถูกกัดนั่งหรือนอนนิ่งๆ ไม่เดินหรือวิ่ง และพยายามให้ใจเย็น', 'ถอดแหวน นาฬิกา และเครื่องประดับบริเวณที่ถูกกัดออกก่อนที่จะบวม', 'ล้างแผลเบาๆ ด้วยน้ำสะอาดและสบู่ แล้วปิดด้วยผ้าสะอาด', 'ดามแขนหรือขาที่ถูกกัดให้อยู่นิ่งเหมือนกระดูกหัก และวางให้อยู่ระดับหัวใจ']::text[], array['ห้ามกรีดแผลหรือใช้ปากดูดพิษ', 'ห้ามใช้เชือกหรือสายรัดแน่นเหนือแผล', 'ห้ามประคบน้ำแข็ง หรือพอกยาสมุนไพร', 'ห้ามนำงูที่กัดมาโรงพยาบาล ถ่ายรูปพอ']::text[], 'assets/images/snakebite.png', 3),
  ('fracture', 'กระดูกหัก', 'บาดแผลและกระดูก', 'urgent', array['กระดูกหัก', 'หัก', 'ข้อเคล็ด', 'ข้อหลุด', 'fracture', 'ดามกระดูก']::text[], 'ทำให้ส่วนที่บาดเจ็บอยู่นิ่งที่สุด แล้วรีบไปโรงพยาบาล', array['ให้ผู้บาดเจ็บอยู่นิ่ง ห้ามขยับส่วนที่เจ็บ', 'ถ้ามีเลือดออก ให้กดห้ามเลือดรอบแผล อย่ากดทับตรงปลายกระดูก', 'ใช้ไม้ หนังสือ หรือของแข็งดามให้เลยข้อต่อบนและล่างของจุดที่หัก แล้วพันให้พอดี', 'ประคบเย็นโดยห่อผ้า เพื่อลดบวม', 'โทร 1669 ถ้าสงสัยกระดูกคอหรือหลังหัก หรือกระดูกโผล่ทะลุผิวหนัง']::text[], array['ห้ามดัดให้กระดูกเข้าที่', 'ห้ามขยับตัวผู้ที่สงสัยว่าคอหรือหลังหัก', 'ห้ามนวดหรือประคบร้อนบริเวณที่หัก']::text[], 'assets/images/fracture.png', 4)
on conflict (id) do update set
  title = excluded.title,
  category = excluded.category,
  urgency = excluded.urgency,
  keywords = excluded.keywords,
  summary = excluded.summary,
  steps = excluded.steps,
  warnings = excluded.warnings,
  media_url = excluded.media_url,
  sort_order = excluded.sort_order,
  updated_at = now();

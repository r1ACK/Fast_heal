import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/models/first_aid_topic.dart';
import '../../data/repositories/first_aid_repository.dart';
import '../detail/detail_screen.dart';
import '../../core/widgets/sos_button.dart';
import 'widgets/topic_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _all = 'ทั้งหมด';
  late final Future<List<FirstAidTopic>> _future;
  String _query = '';
  String _category = _all;

  @override
  void initState() {
    super.initState();
    _future = FirstAidRepository().loadTopics();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FutureBuilder<List<FirstAidTopic>>(
          future: _future,
          builder: (context, snap) {
            if (snap.hasError) {
              return const Center(child: Text('โหลดข้อมูลไม่สำเร็จ'));
            }
            if (!snap.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final topics = snap.data!;
            final categories = [_all, ...{for (final t in topics) t.category}];
            final shown = topics
                .where((t) => _category == _all || t.category == _category)
                .where((t) => t.matches(_query))
                .toList();

            return CustomScrollView(
              slivers: [
                // แถบบน: ชื่อแอป
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                    child: Row(
                      children: const [
                        Text('FAST ',
                            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                        Text('HEAL',
                            style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: AppColors.red)),
                      ],
                    ),
                  ),
                ),


                // ช่องค้นหา
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                    child: TextField(
                      onChanged: (v) => setState(() => _query = v),
                      decoration: InputDecoration(
                        hintText: 'ค้นหาอาการหรืออุบัติเหตุ',
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: context.cardColor,
                        contentPadding: const EdgeInsets.symmetric(vertical: 14),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: context.borderColor),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: context.borderColor),
                        ),
                      ),
                    ),
                  ),
                ),

                // วงกลม 1669
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.only(top: 32),
                    child: Column(
                      children: [
                        Text('เกิดอะไรขึ้น?',
                            style: TextStyle(
                                fontSize: 24, fontWeight: FontWeight.w700)),
                        SizedBox(height: 18),
                        SosButton(),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 16, bottom: 28),
                    child: Center(
                      child: Text('แตะเพื่อโทรเรียกรถพยาบาล ฟรี 24 ชั่วโมง',
                          style: TextStyle(fontSize: 13, color: context.mutedText)),
                    ),
                  ),
                ),

                // หัวข้อ + ตัวกรองหมวด
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(children: [
                      Container(width: 4, height: 22, color: AppColors.red),
                      const SizedBox(width: 10),
                      const Text('การบาดเจ็บที่พบบ่อย',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                    ]),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 56,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      itemCount: categories.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (_, i) {
                        final c = categories[i];
                        final selected = c == _category;
                        return ChoiceChip(
                          label: Text(c),
                          selected: selected,
                          onSelected: (_) => setState(() => _category = c),
                          showCheckmark: false,
                          selectedColor: AppColors.red,
                          labelStyle: TextStyle(
                            color: selected ? Colors.white : null,
                            fontWeight: FontWeight.w600,
                          ),
                          shape: StadiumBorder(side: BorderSide(color: context.borderColor)),
                        );
                      },
                    ),
                  ),
                ),

                // รายการอาการ
                if (shown.isEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(40),
                      child: Center(
                        child: Text('ไม่พบอาการที่ค้นหา ลองใช้คำอื่น',
                            style: TextStyle(color: context.mutedText)),
                      ),
                    ),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
                    sliver: SliverGrid.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 1.15,
                      ),
                      itemCount: shown.length,
                      itemBuilder: (_, i) => TopicCard(
                        topic: shown[i],
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => DetailScreen(topic: shown[i])),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

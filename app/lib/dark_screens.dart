import 'package:flutter/material.dart';
import 'main.dart';
import 'room_screen.dart';

/// Dark premium screens matching the approved references:
/// 04 home, 03 rooms discovery, 01 profile. Data is placeholder until
/// Supabase wiring; layout, colors and components follow the reference.
const _gold = Color(0xFFF2C572);
const _lavender = Color(0xFFD9CCFF);
const _neon = Color(0xFF9B5CFF);

class TopBar extends StatelessWidget {
  const TopBar({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Stack(
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_none, color: Colors.white),
            ),
            Positioned(
              top: 4,
              right: 4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text('12',
                    style: TextStyle(fontSize: 10, color: Colors.white)),
              ),
            ),
          ],
        ),
        Expanded(
          child: Container(
            height: 46,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: const Color(0x33FFFFFF),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: _neon.withValues(alpha: 0.6)),
            ),
            child: const Row(
              children: [
                Icon(Icons.search, color: _lavender),
                SizedBox(width: 8),
                Text('ابحث عن روم أو معرف...',
                    style: TextStyle(color: _lavender)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        const Column(
          children: [
            Icon(Icons.headphones, color: _neon, size: 30),
            Text('غمزه',
                style: TextStyle(
                    fontWeight: FontWeight.w900,
                    color: _lavender,
                    fontSize: 15)),
          ],
        ),
      ],
    );
  }
}

class GoldButton extends StatelessWidget {
  const GoldButton({super.key, required this.label, this.onPressed});
  final String label;
  final VoidCallback? onPressed;
  @override
  Widget build(BuildContext context) => DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFFFE3A3), Color(0xFFF2C572), Color(0xFFD99A2B)],
          ),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: _gold.withValues(alpha: 0.45),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: FilledButton(
          onPressed: onPressed ?? () {},
          style: FilledButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            foregroundColor: const Color(0xFF3A2400),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28)),
            textStyle:
                const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
          ),
          child: Text(label),
        ),
      );
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, this.icon});
  final String title;
  final IconData? icon;
  @override
  Widget build(BuildContext context) => Row(
        children: [
          if (icon != null) ...[
            Icon(icon, color: _gold),
            const SizedBox(width: 8),
          ],
          Text(title,
              style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.w900)),
          const Spacer(),
          const Text('عرض الكل',
              style: TextStyle(color: _lavender, fontWeight: FontWeight.w700)),
          const Icon(Icons.chevron_left, color: _lavender),
        ],
      );
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const TopBar(),
        const SizedBox(height: 18),
        GlassCard(
          child: Row(
            children: [
              const Stack(
                children: [
                  CircleAvatar(
                    radius: 34,
                    backgroundColor: _neon,
                    child: Icon(Icons.person, size: 38, color: Colors.white),
                  ),
                  Positioned(
                    top: -2,
                    right: -2,
                    child: Icon(Icons.emoji_events, color: _gold, size: 24),
                  ),
                ],
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Text('Hatem1995',
                          style: TextStyle(
                              fontSize: 19, fontWeight: FontWeight.w900)),
                      SizedBox(width: 6),
                      Icon(Icons.verified, color: _neon, size: 20),
                    ]),
                    Text('ID: 1024587',
                        style: TextStyle(color: _lavender)),
                    SizedBox(height: 4),
                    Text('متابِع 12.5K   ·   مستوى 8.7K',
                        style: TextStyle(color: _lavender)),
                  ],
                ),
              ),
              const Chip(
                label: Text('VIP',
                    style: TextStyle(
                        color: Color(0xFF3A2400),
                        fontWeight: FontWeight.w900)),
                backgroundColor: _gold,
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        GlassCard(
          child: Row(
            children: [
              const Icon(Icons.emoji_events, size: 74, color: _gold),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('أهلاً بك في غمزه',
                        style: TextStyle(
                            fontSize: 24, fontWeight: FontWeight.w900)),
                    const Text('عالم من المتعة والتواصل',
                        style: TextStyle(color: _lavender, fontSize: 16)),
                    const SizedBox(height: 10),
                    GoldButton(label: 'اكتشف الآن', onPressed: () {}),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (final item in [
              (Icons.headphones, 'الرومات'),
              (Icons.card_giftcard, 'الهدايا'),
              (Icons.sports_esports, 'الألعاب'),
              (Icons.storefront, 'المتجر'),
              (Icons.emoji_events, 'المناسبات'),
            ])
              Column(
                children: [
                  GlassCard(
                    padding: const EdgeInsets.all(14),
                    child: Icon(item.$1, color: _lavender, size: 28),
                  ),
                  const SizedBox(height: 6),
                  Text(item.$2,
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                ],
              ),
          ],
        ),
        const SizedBox(height: 24),
        const SectionHeader(title: 'الرومات الشهيرة', icon: Icons.local_fire_department),
        const SizedBox(height: 12),
        SizedBox(
          height: 196,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              for (final room in [
                ('العراق أولاً', '3.7K'),
                ('مملكة غمزه', '5.1K'),
                ('كربلاء تجمعنا', '2.8K'),
              ])
                Container(
                  width: 158,
                  margin: const EdgeInsetsDirectional.only(end: 12),
                  child: GlassCard(
                    child: Column(
                      children: [
                        const CircleAvatar(
                          radius: 40,
                          backgroundColor: Color(0xFF2A1454),
                          child: Icon(Icons.emoji_events,
                              color: _gold, size: 40),
                        ),
                        const SizedBox(height: 8),
                        Text(room.$1,
                            style:
                                const TextStyle(fontWeight: FontWeight.w900)),
                        Text(room.$2,
                            style: const TextStyle(color: _lavender)),
                        const SizedBox(height: 8),
                        GoldButton(label: 'انضم الآن', onPressed: () {}),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const SectionHeader(title: 'منشورات المجتمع', icon: Icons.image),
        const SizedBox(height: 12),
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  CircleAvatar(
                    backgroundColor: _neon,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Text('نور الهدى',
                            style: TextStyle(fontWeight: FontWeight.w900)),
                        SizedBox(width: 4),
                        Icon(Icons.verified, color: _neon, size: 17),
                      ]),
                      Text('منذ 15 دقيقة',
                          style: TextStyle(color: _lavender, fontSize: 12)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                height: 170,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4A148C), Color(0xFF9B5CFF), _gold],
                  ),
                ),
                alignment: Alignment.center,
                child: const Icon(Icons.image, size: 56, color: Colors.white),
              ),
              const SizedBox(height: 10),
              const Text('مساء الخير يا أصدقاء غمزه',
                  style: TextStyle(fontSize: 16)),
              const SizedBox(height: 8),
              const Row(
                children: [
                  Icon(Icons.favorite, color: Colors.pinkAccent, size: 20),
                  SizedBox(width: 4),
                  Text('1.2K'),
                  SizedBox(width: 18),
                  Icon(Icons.chat_bubble_outline, size: 20),
                  SizedBox(width: 4),
                  Text('245'),
                  SizedBox(width: 18),
                  Icon(Icons.share_outlined, size: 20),
                  SizedBox(width: 4),
                  Text('89'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class RoomsScreen extends StatelessWidget {
  const RoomsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final rooms = [
      ('أغاني وطرب', 'طرب بلا حدود', '28.7K'),
      ('جلسات العائلة', 'أحلى جلسات مع العائلة', '12.5K'),
      ('شباب وبنات', 'صداقة ومرح', '18.9K'),
      ('العراق أولاً', 'كلنا عراق', '20.3K'),
      ('الرياضة العالمية', 'كرة القدم تجمعنا', '16.7K'),
      ('ألعاب وتحديات', 'اللعب أحلى معاكم', '14.2K'),
    ];
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const TopBar(),
        const SizedBox(height: 18),
        GlassCard(
          child: Row(
            children: [
              const Icon(Icons.mic, size: 70, color: _gold),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('مرحباً بكم في غمزه',
                        style: TextStyle(
                            fontSize: 23, fontWeight: FontWeight.w900)),
                    const Text('أكبر مجتمع صوتي في عالمنا العربي',
                        style: TextStyle(color: _lavender)),
                    const SizedBox(height: 10),
                    GoldButton(label: 'انضم الآن', onPressed: () {}),
                  ],
                ),
              ),
              const Icon(Icons.emoji_events, size: 54, color: _gold),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              for (final c in ['المزيد', 'مصر', 'السعودية', 'العراق', 'الكل'])
                Container(
                  margin: const EdgeInsetsDirectional.only(end: 10),
                  child: ChoiceChip(
                    label: Text(c),
                    selected: c == 'الكل',
                    selectedColor: _neon,
                    onSelected: (_) {},
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.92,
          ),
          itemCount: rooms.length,
          itemBuilder: (context, i) {
            final room = rooms[i];
            return GlassCard(
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 38,
                    backgroundColor: Color(0xFF2A1454),
                    child: Icon(Icons.headphones, color: _lavender, size: 38),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: Text(room.$1,
                            overflow: TextOverflow.ellipsis,
                            style:
                                const TextStyle(fontWeight: FontWeight.w900)),
                      ),
                      const SizedBox(width: 4),
                      const Icon(Icons.verified, color: _neon, size: 16),
                    ],
                  ),
                  Text(room.$2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: _lavender, fontSize: 13)),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(room.$3,
                          style: const TextStyle(color: _lavender)),
                      FilledButton(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (_) => const VoiceRoomScreen()),
                        ),
                        style: FilledButton.styleFrom(
                            backgroundColor: _neon,
                            padding:
                                const EdgeInsets.symmetric(horizontal: 14)),
                        child: const Text('متابعة'),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 22),
        const SectionHeader(title: 'أحدث الرومات', icon: Icons.local_fire_department),
        const SizedBox(height: 12),
        SizedBox(
          height: 150,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              for (final r in [
                ('برج بغداد', '2.9K'),
                ('همسات الليل', '5.7K'),
                ('مملكة الأصدقاء', '4.1K'),
                ('طبيعتنا أجمل', '3.2K'),
              ])
                Container(
                  width: 138,
                  margin: const EdgeInsetsDirectional.only(end: 12),
                  child: GlassCard(
                    child: Column(
                      children: [
                        const Chip(
                          label: Text('مباشر',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800)),
                          backgroundColor: _neon,
                          visualDensity: VisualDensity.compact,
                        ),
                        const SizedBox(height: 8),
                        const Icon(Icons.image, size: 40, color: _lavender),
                        const SizedBox(height: 6),
                        Text(r.$1,
                            overflow: TextOverflow.ellipsis,
                            style:
                                const TextStyle(fontWeight: FontWeight.w800)),
                        Text(r.$2, style: const TextStyle(color: _lavender)),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const TopBar(),
        const SizedBox(height: 20),
        Row(
          children: [
            const Stack(
              alignment: Alignment.topCenter,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 22),
                  child: CircleAvatar(
                    radius: 56,
                    backgroundColor: _neon,
                    child: Icon(Icons.person, size: 62, color: Colors.white),
                  ),
                ),
                Icon(Icons.emoji_events, color: _gold, size: 40),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(children: [
                    Text('حاتم العراق',
                        style: TextStyle(
                            fontSize: 25, fontWeight: FontWeight.w900)),
                    SizedBox(width: 6),
                    Icon(Icons.verified, color: _neon),
                  ]),
                  const Text('ID: 123456  🇮🇶',
                      style: TextStyle(color: _lavender, fontSize: 16)),
                  const Text('معاً نصل إلى القمة',
                      style: TextStyle(color: _lavender)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Chip(
                        avatar: Icon(Icons.star, size: 18),
                        label: Text('Lv.78'),
                        backgroundColor: Color(0xFF2A1454),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: LinearProgressIndicator(
                          value: 0.78,
                          minHeight: 10,
                          borderRadius: BorderRadius.circular(8),
                          backgroundColor: const Color(0xFF2A1454),
                          color: _neon,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text('78%'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Align(
          alignment: AlignmentDirectional.centerStart,
          child: Chip(
            avatar: Icon(Icons.emoji_events, color: Color(0xFF3A2400)),
            label: Text('VIP2',
                style: TextStyle(
                    color: Color(0xFF3A2400), fontWeight: FontWeight.w900)),
            backgroundColor: _gold,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            for (final s in [
              ('الهدايا المستلمة', '120.6K', Icons.card_giftcard),
              ('المتابِعون', '32.7K', Icons.people),
              ('المتابَعون', '48.5K', Icons.person_add),
            ])
              Expanded(
                child: Container(
                  margin: const EdgeInsetsDirectional.only(end: 8),
                  child: GlassCard(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Column(
                      children: [
                        Icon(s.$3, color: _lavender),
                        Text(s.$2,
                            style: const TextStyle(
                                fontSize: 19, fontWeight: FontWeight.w900)),
                        Text(s.$1,
                            style: const TextStyle(
                                color: _lavender, fontSize: 13)),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.settings),
                label: const Text('الإعدادات'),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF2A1454),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28)),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: GoldButton(label: 'تعديل الملف الشخصي', onPressed: () {}),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            for (final t in ['المنشورات', 'الهدايا', 'الإنجازات', 'حولي'])
              Expanded(
                child: Container(
                  margin: const EdgeInsetsDirectional.only(end: 8),
                  child: ChoiceChip(
                    label: Text(t),
                    selected: t == 'المنشورات',
                    selectedColor: _neon,
                    onSelected: (_) {},
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
          ),
          itemCount: 6,
          itemBuilder: (context, i) => Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF2A1454),
                  _neon.withValues(alpha: 0.75),
                ],
              ),
              border: Border.all(color: _neon.withValues(alpha: 0.5)),
            ),
            child: const Stack(
              children: [
                Center(child: Icon(Icons.image, color: Colors.white, size: 40)),
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: Row(children: [
                    Icon(Icons.favorite, color: Colors.pinkAccent, size: 16),
                    SizedBox(width: 3),
                    Text('8.7K', style: TextStyle(fontSize: 12)),
                  ]),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        GlassCard(
          child: Row(
            children: [
              const Icon(Icons.emoji_events, size: 64, color: _gold),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('كن VIP واستمتع بمزايا حصرية',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 8),
                    GoldButton(label: 'ترقية الآن', onPressed: () {}),
                  ],
                ),
              ),
              const Icon(Icons.diamond, color: _lavender, size: 40),
            ],
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'dark_screens.dart';
import 'main.dart';

/// Home screen rebuilt against approved reference 04-home.png:
/// same composition, proportions and element order, using real visual
/// assets extracted for this screen (logo, avatar, crown banner,
/// room covers, post image) inside a fully interactive layout.
/// The reference screenshot itself is NOT used as a background.
const _gold = Color(0xFFF2C572);
const _lavender = Color(0xFFD9CCFF);
const _neon = Color(0xFF9B5CFF);

class ReferenceHomeScreen extends StatelessWidget {
  const ReferenceHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 16),
      children: [
        _topBar(),
        const SizedBox(height: 10),
        _accountRow(),
        const SizedBox(height: 14),
        _banner(),
        const SizedBox(height: 8),
        _dots(),
        const SizedBox(height: 12),
        _quickAccess(),
        const SizedBox(height: 20),
        const SectionHeader(
            title: 'الرومات الشهيرة', icon: Icons.local_fire_department),
        const SizedBox(height: 10),
        _popularRooms(),
        const SizedBox(height: 20),
        const SectionHeader(title: 'منشورات المجتمع', icon: Icons.image),
        const SizedBox(height: 10),
        _communityPost(),
      ],
    );
  }

  Widget _topBar() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Image.asset('assets/logo_g.png',
                width: 72, height: 52, fit: BoxFit.contain),
            const Text('غمزه',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, height: 1.1)),
            const Text('G H A M Z A',
                style: TextStyle(fontSize: 9, letterSpacing: 2, color: _lavender)),
          ],
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 14),
            child: Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFF3A1B78),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: _neon.withValues(alpha: 0.7)),
                boxShadow: [
                  BoxShadow(
                      color: _neon.withValues(alpha: 0.35), blurRadius: 14),
                ],
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, color: Colors.white),
                  SizedBox(width: 8),
                  Text('ابحث عن روم أو معرف...',
                      style: TextStyle(color: _lavender, fontSize: 15)),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Stack(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF3A1B78),
                  border: Border.all(color: _neon.withValues(alpha: 0.7)),
                ),
                child: const Icon(Icons.notifications_none,
                    color: Colors.white),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  width: 20,
                  height: 20,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                      color: Colors.redAccent, shape: BoxShape.circle),
                  child: const Text('3',
                      style: TextStyle(fontSize: 11, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _accountRow() {
    return Row(
      textDirection: TextDirection.ltr,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(44),
          child: Image.asset('assets/avatar.png',
              width: 76, height: 88, fit: BoxFit.cover),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Text('Hatem1995',
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                SizedBox(width: 6),
                Icon(Icons.verified, color: _neon, size: 20),
              ]),
              Text('ID: 1024587', style: TextStyle(color: _lavender)),
              SizedBox(height: 6),
              Row(children: [
                Icon(Icons.people, color: _lavender, size: 18),
                SizedBox(width: 4),
                Text('12.5K متابِع'),
                SizedBox(width: 16),
                Icon(Icons.star, color: _lavender, size: 18),
                SizedBox(width: 4),
                Text('8.7K مستوى'),
              ]),
            ],
          ),
        ),
        FilledButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.person, size: 18),
          label: const Text('ملفي الشخصي', style: TextStyle(fontSize: 12)),
          style: FilledButton.styleFrom(
            backgroundColor: _neon,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(26)),
          ),
        ),
      ],
    );
  }

  Widget _banner() {
    // Fully programmatic banner: gradient + glow container, crown asset
    // only, real editable texts and a real button.
    return Container(
      height: 140,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF4A148C), Color(0xFF2A0A5E), Color(0xFF1A0640)],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _neon.withValues(alpha: 0.8)),
        boxShadow: [
          BoxShadow(color: _neon.withValues(alpha: 0.45), blurRadius: 20),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: 6,
            top: 8,
            bottom: 8,
            child: Image.asset('assets/banner_crown_only.png',
                width: 168, fit: BoxFit.contain),
          ),
          const Positioned(
            right: 178,
            top: 18,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('أهلاً بك في غمزه',
                    style:
                        TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
                SizedBox(height: 4),
                Text('عالم من المتعة والتواصل',
                    style: TextStyle(color: _lavender, fontSize: 15)),
              ],
            ),
          ),
          Positioned(
            left: 16,
            bottom: 16,
            child: GoldButton(label: 'اكتشف الآن', onPressed: () {}),
          ),
        ],
      ),
    );
  }

  Widget _dots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < 5; i++)
          Container(
            width: i == 2 ? 22 : 8,
            height: 8,
            margin: const EdgeInsets.symmetric(horizontal: 3),
            decoration: BoxDecoration(
              color: i == 2 ? _neon : _lavender.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(6),
            ),
          ),
      ],
    );
  }

  Widget _quickAccess() {
    final items = <(IconData, String)>[
      (Icons.headphones, 'الرومات'),
      (Icons.card_giftcard, 'الهدايا'),
      (Icons.sports_esports, 'الألعاب'),
      (Icons.storefront, 'المتجر'),
      (Icons.emoji_events, 'المناسبات'),
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final item in items)
          Column(
            children: [
              GlassCard(
                padding: const EdgeInsets.all(16),
                child: Icon(item.$1, color: _lavender, size: 32),
              ),
              const SizedBox(height: 6),
              Text(item.$2,
                  style: const TextStyle(fontWeight: FontWeight.w800)),
            ],
          ),
      ],
    );
  }

  Widget _popularRooms() {
    final rooms = <(String, String, String)>[
      ('assets/room_iraq.png', 'العراق أولاً', '3.7K'),
      ('assets/room_kingdom.png', 'مملكة غمزه', '5.1K'),
      ('assets/room_karbala.png', 'كربلاء تجمعنا', '2.8K'),
    ];
    return Row(
      children: [
        for (final room in rooms)
          Expanded(
            child: Container(
              margin: const EdgeInsetsDirectional.only(end: 10),
              child: GlassCard(
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        ClipOval(
                          child: Image.asset(room.$1,
                              width: 92, height: 92, fit: BoxFit.cover),
                        ),
                        Positioned(
                          top: 0,
                          left: 0,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 7, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFF2A1454),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(mainAxisSize: MainAxisSize.min, children: [
                              const Icon(Icons.person,
                                  size: 13, color: Colors.white),
                              const SizedBox(width: 3),
                              Text(room.$3,
                                  style: const TextStyle(fontSize: 12)),
                            ]),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(room.$2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w900)),
                    const SizedBox(height: 8),
                    FilledButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.headphones, size: 17),
                      label: const Text('انضم الآن'),
                      style: FilledButton.styleFrom(
                        backgroundColor: _neon,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _communityPost() {
    return GlassCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(24)),
                child: Image.asset('assets/post_sunset_clean.png',
                    height: 170, width: double.infinity, fit: BoxFit.cover),
              ),
              const Positioned(
                top: 12,
                right: 14,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(mainAxisSize: MainAxisSize.min, children: [
                      Text('نور الهدى',
                          style: TextStyle(
                              fontWeight: FontWeight.w900, fontSize: 17)),
                      SizedBox(width: 5),
                      Icon(Icons.verified, color: _neon, size: 18),
                    ]),
                    Text('منذ 15 دقيقة',
                        style: TextStyle(color: _lavender, fontSize: 12)),
                    SizedBox(height: 10),
                    Text('مساء الخير يا أصدقاء غمزه',
                        style: TextStyle(fontSize: 16)),
                  ],
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Icon(Icons.favorite, color: Colors.pinkAccent),
                SizedBox(width: 5),
                Text('1.2K'),
                SizedBox(width: 20),
                Icon(Icons.chat_bubble_outline),
                SizedBox(width: 5),
                Text('245'),
                SizedBox(width: 20),
                Icon(Icons.share_outlined),
                SizedBox(width: 5),
                Text('89'),
                Spacer(),
                Icon(Icons.thumb_up, color: _lavender),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

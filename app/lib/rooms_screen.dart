import 'package:flutter/material.dart';
import 'dark_screens.dart';
import 'main.dart';
import 'room_screen.dart';

/// Rooms discovery rebuilt programmatically against reference 03-rooms.png.
/// Every text, number, button, chip and card is a real widget; images are
/// separate assets only (banner mic/crown, room covers, latest covers).
const _lavender = Color(0xFFD9CCFF);
const _neon = Color(0xFF9B5CFF);

class ReferenceRoomsScreen extends StatefulWidget {
  const ReferenceRoomsScreen({super.key});
  @override
  State<ReferenceRoomsScreen> createState() => _ReferenceRoomsScreenState();
}

class _ReferenceRoomsScreenState extends State<ReferenceRoomsScreen> {
  String _country = 'الكل';
  final Set<String> _following = {};

  static const _rooms = <(String, String, String, String)>[
    ('assets/cover_music.png', 'أغاني و طرب', 'طرب بلا حدود', '28.7K'),
    ('assets/cover_family.png', 'جلسات العائلة', 'احلى جلسات مع العائلة', '12.5K'),
    ('assets/cover_youth.png', 'شباب وبنات', 'صداقة ومرح', '18.9K'),
    ('assets/cover_iraq2.png', 'العراق أولاً', 'كلنا عراق', '20.3K'),
    ('assets/cover_sport.png', 'الرياضة العالمية', 'كرة القدم تجمعنا', '16.7K'),
    ('assets/cover_games.png', 'ألعاب و تحديات', 'اللعب أحلى معاكم', '14.2K'),
  ];

  static const _latest = <(String, String, String)>[
    ('assets/latest_baghdad.png', 'برج بغداد', '2.9K'),
    ('assets/latest_hearts.png', 'همسات الليل', '5.7K'),
    ('assets/latest_crown.png', 'مملكة الأصدقاء', '4.1K'),
    ('assets/latest_nature.png', 'طبيعتنا أجمل', '3.2K'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 16),
      children: [
        const TopBar(),
        const SizedBox(height: 12),
        _banner(),
        const SizedBox(height: 14),
        _countryChips(),
        const SizedBox(height: 14),
        for (var i = 0; i < _rooms.length; i += 2) ...[
          Row(
            children: [
              Expanded(child: _roomCard(_rooms[i])),
              const SizedBox(width: 12),
              Expanded(child: _roomCard(_rooms[i + 1])),
            ],
          ),
          const SizedBox(height: 12),
        ],
        const SizedBox(height: 6),
        const SectionHeader(
            title: 'أحدث الرومات', icon: Icons.local_fire_department),
        const SizedBox(height: 10),
        _latestRow(),
      ],
    );
  }

  Widget _banner() {
    return Container(
      height: 138,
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
            right: 10,
            top: 6,
            bottom: 6,
            child: Image.asset('assets/banner_mic.png',
                width: 92, fit: BoxFit.contain),
          ),
          Positioned(
            left: 10,
            top: 14,
            child: Image.asset('assets/banner_crown_gold.png',
                width: 96, fit: BoxFit.contain),
          ),
          Positioned.fill(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.favorite, color: Colors.pinkAccent, size: 22),
                    SizedBox(width: 6),
                    Text('مرحباً بكم في غمزه',
                        style: TextStyle(
                            fontSize: 24, fontWeight: FontWeight.w900)),
                  ],
                ),
                const SizedBox(height: 4),
                const Text('أكبر مجتمع صوتي في عالمنا العربي',
                    style: TextStyle(color: _lavender, fontSize: 15)),
                const SizedBox(height: 10),
                GoldButton(label: 'انضم الآن', onPressed: () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _countryChips() {
    final countries = <(String, String)>[
      ('الكل', '🌐'),
      ('العراق', '🇮🇶'),
      ('السعودية', '🇸🇦'),
      ('مصر', '🇪🇬'),
      ('المزيد', '⌄'),
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final c in countries)
          ChoiceChip(
            label: Text('${c.$2} ${c.$1}'),
            selected: _country == c.$1,
            onSelected: (_) => setState(() => _country = c.$1),
            selectedColor: _neon,
            backgroundColor: const Color(0xFF2A1454),
            labelStyle: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.w800),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
                side: BorderSide(color: _neon.withValues(alpha: 0.7))),
            showCheckmark: false,
          ),
      ],
    );
  }

  Widget _roomCard((String, String, String, String) room) {
    final following = _following.contains(room.$2);
    return GlassCard(
      padding: const EdgeInsets.all(12),
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const VoiceRoomScreen()),
        ),
        child: Row(
          children: [
            Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: _neon, width: 2),
                    boxShadow: [
                      BoxShadow(
                          color: _neon.withValues(alpha: 0.7), blurRadius: 14),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.asset(room.$1,
                        width: 78, height: 78, fit: BoxFit.cover),
                  ),
                ),
                const Positioned(
                  bottom: 0,
                  left: 0,
                  child: CircleAvatar(
                    radius: 13,
                    backgroundColor: _neon,
                    child: Icon(Icons.graphic_eq, size: 15, color: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    const Icon(Icons.verified, color: _neon, size: 17),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(room.$2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontWeight: FontWeight.w900, fontSize: 16)),
                    ),
                  ]),
                  Text(room.$3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: _lavender, fontSize: 13)),
                  const SizedBox(height: 8),
                  Row(children: [
                    OutlinedButton(
                      onPressed: () => setState(() {
                        following
                            ? _following.remove(room.$2)
                            : _following.add(room.$2);
                      }),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: _neon),
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(22)),
                      ),
                      child: Text(following ? 'تتابع' : 'متابعة'),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.people, size: 16, color: _lavender),
                    const SizedBox(width: 3),
                    Text(room.$4,
                        style: const TextStyle(fontWeight: FontWeight.w800)),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _latestRow() {
    return Row(
      children: [
        for (final item in _latest)
          Expanded(
            child: Container(
              margin: const EdgeInsetsDirectional.only(end: 8),
              child: GlassCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(24)),
                          child: Image.asset(item.$1,
                              height: 86,
                              width: double.infinity,
                              fit: BoxFit.cover),
                        ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 9, vertical: 3),
                            decoration: BoxDecoration(
                              color: _neon,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Text('مباشر',
                                style: TextStyle(
                                    fontSize: 12, fontWeight: FontWeight.w800)),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        children: [
                          Text(item.$2,
                              overflow: TextOverflow.ellipsis,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w900)),
                          const SizedBox(height: 3),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.remove_red_eye,
                                  size: 15, color: _lavender),
                              const SizedBox(width: 4),
                              Text(item.$3),
                            ],
                          ),
                        ],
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
}

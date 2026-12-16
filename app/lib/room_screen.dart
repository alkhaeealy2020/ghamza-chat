import 'package:flutter/material.dart';
import 'main.dart';

/// Voice room screen matching approved reference 02-voice-room.
/// Rules honored here:
/// - Exactly 30 mic seats, 6 columns x 5 rows, circular glass seats,
///   glowing frame for the current speaker.
/// - Room cover/name/ID/followers/follow button in the header; room name
///   and cover are independent of the owner's profile name/photo.
/// - Glass chat bubbles with gift messages; message input stays visible.
/// - Bottom toolbar icons only (games, gifts, mic, image, messages),
///   no text labels under the icons.
/// - Room messages are temporary: they live only in this screen's state
///   and are cleared when leaving and re-entering the room.
/// - One room per account; an agency converts this same room, never a
///   second one (enforced in the database schema).
const _gold = Color(0xFFF2C572);
const _lavender = Color(0xFFD9CCFF);
const _neon = Color(0xFF9B5CFF);

class _RoomMessage {
  const _RoomMessage(this.sender, this.body, this.time, {this.isGift = false});
  final String sender;
  final String body;
  final String time;
  final bool isGift;
}

class VoiceRoomScreen extends StatefulWidget {
  const VoiceRoomScreen({super.key});
  @override
  State<VoiceRoomScreen> createState() => _VoiceRoomScreenState();
}

class _VoiceRoomScreenState extends State<VoiceRoomScreen> {
  bool _following = false;
  bool _micOn = true;
  final _controller = TextEditingController();

  // Temporary room chat: recreated empty on every entry to the room.
  final List<_RoomMessage> _messages = [
    const _RoomMessage('أحمد العراقي', 'ما شاء الله على الجو الجميل', '9:42 م'),
    const _RoomMessage('سارة', 'أهلاً وسهلاً بالجميع', '9:43 م'),
    const _RoomMessage('محمد', 'منورين جميعاً', '9:44 م'),
    const _RoomMessage('كرار', 'أرسل هدية وردة بنفسجية', '9:44 م',
        isGift: true),
  ];

  static const _seatNames = [
    'أحمد', 'نور', 'حاتم', 'محمد', 'سارة', 'علي',
    'يوسف', 'ليلى', 'عمار', 'ريم', 'كرار', 'دينا',
    'رغد', 'أمير', 'زهراء', 'حسن', 'علياء', 'ميار',
    'هبة', 'سيف', 'دانيال', 'عمر', 'نرجس', 'خالد',
    'نورهان', 'علي', 'سندس', 'عباس', 'غيث', 'باسم',
  ];
  static const _activeSeat = 2; // حاتم, current speaker in the reference

  @override
  void dispose() {
    _controller.dispose();
    _messages.clear(); // temporary chat is wiped on leaving the room
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(_RoomMessage('أنت', text, 'الآن'));
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF2A1454), Color(0xFF160A2E), Color(0xFF0D0619)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _header(context),
              _seats(),
              Expanded(child: _chat()),
              _inputBar(),
              _toolbar(),
              _balanceBar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GlassCard(
            padding: const EdgeInsets.all(10),
            child: const Icon(Icons.emoji_events, color: _gold, size: 44),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.emoji_events, color: _gold, size: 20),
                    SizedBox(width: 4),
                    Text('مملكة غمزه',
                        style: TextStyle(
                            fontSize: 21, fontWeight: FontWeight.w900)),
                    SizedBox(width: 6),
                    Icon(Icons.verified, color: _neon, size: 20),
                  ],
                ),
                const SizedBox(height: 2),
                const Text('ID: 123456   ·   2.8K متابع',
                    style: TextStyle(color: _lavender)),
                const SizedBox(height: 8),
                FilledButton.icon(
                  onPressed: () =>
                      setState(() => _following = !_following),
                  icon: Icon(
                      _following ? Icons.check : Icons.person_add, size: 18),
                  label: Text(_following ? 'تتابع' : 'متابعة'),
                  style: FilledButton.styleFrom(
                    backgroundColor:
                        _following ? const Color(0xFF2A1454) : _neon,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24)),
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.castle, color: _lavender, size: 40),
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(Icons.close, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _seats() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 6,
          mainAxisSpacing: 10,
          crossAxisSpacing: 8,
          childAspectRatio: 0.78,
        ),
        itemCount: 30,
        itemBuilder: (context, i) {
          final active = i == _activeSeat;
          return Column(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: active
                      ? _neon.withValues(alpha: 0.55)
                      : Colors.white.withValues(alpha: 0.08),
                  border: Border.all(
                    color: active ? _gold : _neon.withValues(alpha: 0.65),
                    width: active ? 2.6 : 1.3,
                  ),
                  boxShadow: active
                      ? [
                          BoxShadow(
                            color: _neon.withValues(alpha: 0.85),
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ]
                      : null,
                ),
                child: Icon(
                  active ? Icons.person : Icons.mic_off,
                  color: active
                      ? Colors.white
                      : _lavender.withValues(alpha: 0.75),
                  size: 24,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                _seatNames[i],
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  color: active ? _gold : _lavender,
                  fontWeight: active ? FontWeight.w900 : FontWeight.w600,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _chat() {
    return Container(
      margin: const EdgeInsets.fromLTRB(14, 8, 14, 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _neon.withValues(alpha: 0.45)),
      ),
      child: ListView.builder(
        reverse: true,
        itemCount: _messages.length,
        itemBuilder: (context, index) {
          final m = _messages[_messages.length - 1 - index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 17,
                  backgroundColor:
                      m.isGift ? _gold : const Color(0xFF2A1454),
                  child: Icon(
                    m.isGift ? Icons.card_giftcard : Icons.person,
                    size: 18,
                    color: m.isGift ? const Color(0xFF3A2400) : Colors.white,
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 9),
                    decoration: BoxDecoration(
                      color: m.isGift
                          ? _gold.withValues(alpha: 0.18)
                          : Colors.white.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: (m.isGift ? _gold : _neon)
                            .withValues(alpha: 0.5),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(m.sender,
                            style: TextStyle(
                                fontWeight: FontWeight.w900,
                                color: m.isGift ? _gold : _lavender,
                                fontSize: 13)),
                        Text(m.body,
                            style: const TextStyle(fontSize: 15)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(m.time,
                    style:
                        const TextStyle(color: _lavender, fontSize: 11)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _inputBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 2, 14, 6),
      child: Row(
        children: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.emoji_emotions_outlined,
                color: _lavender),
          ),
          Expanded(
            child: TextField(
              controller: _controller,
              onSubmitted: (_) => _send(),
              decoration: InputDecoration(
                hintText: 'اكتب رسالة...',
                hintStyle: const TextStyle(color: _lavender),
                filled: true,
                fillColor: Colors.white.withValues(alpha: 0.08),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(28),
                  borderSide:
                      BorderSide(color: _neon.withValues(alpha: 0.6)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(28),
                  borderSide:
                      BorderSide(color: _neon.withValues(alpha: 0.6)),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            decoration: const BoxDecoration(
                color: _neon, shape: BoxShape.circle),
            child: IconButton(
              onPressed: _send,
              icon: const Icon(Icons.send, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  // Icons only, no text labels under the toolbar icons.
  Widget _toolbar() {
    final icons = <(IconData, VoidCallback)>[
      (Icons.sports_esports, () {}),
      (Icons.card_giftcard, () {}),
      (_micOn ? Icons.mic : Icons.mic_off,
          () => setState(() => _micOn = !_micOn)),
      (Icons.image, () {}),
      (Icons.chat_bubble, () {}),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
      child: GlassCard(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            for (final item in icons)
              IconButton(
                onPressed: item.$2,
                icon: Icon(item.$1, color: Colors.white, size: 27),
              ),
          ],
        ),
      ),
    );
  }

  Widget _balanceBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 6, 14, 12),
      child: GlassCard(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Row(
          children: [
            const Icon(Icons.monetization_on, color: _gold, size: 26),
            const SizedBox(width: 6),
            const Text('52.5K',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.add_circle, color: _neon),
              visualDensity: VisualDensity.compact,
            ),
            const Spacer(),
            for (final icon in [
              Icons.local_florist,
              Icons.emoji_events,
              Icons.favorite,
              Icons.auto_awesome,
              Icons.card_giftcard,
            ])
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 7),
                child: Icon(icon, color: _lavender, size: 27),
              ),
            const Icon(Icons.chevron_left, color: _lavender),
          ],
        ),
      ),
    );
  }
}

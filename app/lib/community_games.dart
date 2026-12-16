import 'package:flutter/material.dart';
import 'dark_screens.dart';
import 'main.dart';

/// Community and Games screens in the approved purple glass identity.
/// Structured demo data only — no Supabase wiring in this phase.
const _gold = Color(0xFFF2C572);
const _lavender = Color(0xFFD9CCFF);
const _neon = Color(0xFF9B5CFF);

// ---------------------------------------------------------------- Community
class _Post {
  _Post({
    required this.author,
    required this.country,
    required this.flag,
    required this.time,
    required this.caption,
    required this.likes,
    required this.comments,
    required this.shares,
    required this.following,
    required this.gradient,
  });
  final String author;
  final String country;
  final String flag;
  final String time;
  final String caption;
  int likes;
  final List<String> comments;
  int shares;
  final bool following;
  final List<Color> gradient;
  bool liked = false;
}

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});
  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  bool _loading = true;
  bool _followingOnly = true;
  final List<_Post> _posts = [
    _Post(
      author: 'نور الهدى',
      country: 'العراق',
      flag: '🇮🇶',
      time: 'منذ 15 دقيقة',
      caption: 'مساء الخير يا أصدقاء غمزه',
      likes: 1200,
      comments: ['مساء النور', 'منورة غمزه'],
      shares: 89,
      following: true,
      gradient: const [Color(0xFF4A148C), Color(0xFF9B5CFF), _gold],
    ),
    _Post(
      author: 'حاتم العراق',
      country: 'العراق',
      flag: '🇮🇶',
      time: 'منذ ساعة',
      caption: 'ليلة جديدة في مملكة غمزه',
      likes: 8700,
      comments: ['أحلى مملكة'],
      shares: 240,
      following: true,
      gradient: const [Color(0xFF160A2E), Color(0xFF7B2FF7)],
    ),
    _Post(
      author: 'سارة',
      country: 'السعودية',
      flag: '🇸🇦',
      time: 'منذ ساعتين',
      caption: 'وردة بنفسجية لأهل غمزه',
      likes: 9800,
      comments: [],
      shares: 130,
      following: false,
      gradient: const [Color(0xFF7B2FF7), Color(0xFFB388FF)],
    ),
  ];

  @override
  void initState() {
    super.initState();
    // Simulated loading state until real data arrives in the Supabase phase.
    Future.delayed(const Duration(milliseconds: 900), () {
      if (mounted) setState(() => _loading = false);
    });
  }

  List<_Post> get _visible =>
      _followingOnly ? _posts.where((p) => p.following).toList() : _posts;

  void _openComments(_Post post) {
    final controller = TextEditingController();
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF1E0F3D),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('التعليقات',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
              const SizedBox(height: 12),
              if (post.comments.isEmpty)
                const Text('لا توجد تعليقات بعد، كن أول من يعلّق',
                    style: TextStyle(color: _lavender))
              else
                for (final c in post.comments)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(children: [
                      const CircleAvatar(
                        radius: 15,
                        backgroundColor: _neon,
                        child: Icon(Icons.person, size: 17, color: Colors.white),
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: Text(c)),
                    ]),
                  ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      decoration: InputDecoration(
                        hintText: 'اكتب تعليقاً...',
                        hintStyle: const TextStyle(color: _lavender),
                        filled: true,
                        fillColor: Colors.white.withValues(alpha: 0.08),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(26),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    decoration: const BoxDecoration(
                        color: _neon, shape: BoxShape.circle),
                    child: IconButton(
                      onPressed: () {
                        final text = controller.text.trim();
                        if (text.isEmpty) return;
                        setState(() => post.comments.add(text));
                        setSheetState(() => controller.clear());
                      },
                      icon: const Icon(Icons.send, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(18, 14, 18, 8),
          child: TopBar(),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
          child: Row(
            children: [
              Expanded(
                child: ChoiceChip(
                  label: const Text('من أتابعهم'),
                  selected: _followingOnly,
                  selectedColor: _neon,
                  onSelected: (_) => setState(() => _followingOnly = true),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ChoiceChip(
                  label: const Text('الكل'),
                  selected: !_followingOnly,
                  selectedColor: _neon,
                  onSelected: (_) => setState(() => _followingOnly = false),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: _loading
              ? const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(color: _neon),
                      SizedBox(height: 14),
                      Text('جارٍ تحميل المنشورات...',
                          style: TextStyle(color: _lavender)),
                    ],
                  ),
                )
              : _visible.isEmpty
                  ? const Center(
                      child: GlassCard(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.image_outlined,
                                size: 54, color: _lavender),
                            SizedBox(height: 12),
                            Text('لا توجد منشورات بعد',
                                style: TextStyle(
                                    fontSize: 19,
                                    fontWeight: FontWeight.w900)),
                            SizedBox(height: 6),
                            Text('تابع أصدقاء جدداً لتظهر منشوراتهم هنا',
                                style: TextStyle(color: _lavender)),
                          ],
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(18),
                      itemCount: _visible.length,
                      itemBuilder: (context, i) => _postCard(_visible[i]),
                    ),
        ),
      ],
    );
  }

  Widget _postCard(_Post post) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: GlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 24,
                  backgroundColor: _neon,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Text(post.author,
                            style:
                                const TextStyle(fontWeight: FontWeight.w900)),
                        const SizedBox(width: 5),
                        const Icon(Icons.verified, color: _neon, size: 16),
                      ]),
                      Text('${post.flag} ${post.country} · ${post.time}',
                          style: const TextStyle(
                              color: _lavender, fontSize: 12)),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.more_horiz, color: _lavender),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Image-only posts by design; there is no video surface here.
            Container(
              height: 220,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(colors: post.gradient),
              ),
              alignment: Alignment.center,
              child: const Icon(Icons.image, size: 64, color: Colors.white),
            ),
            const SizedBox(height: 12),
            Text(post.caption, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 10),
            Row(
              children: [
                IconButton(
                  onPressed: () => setState(() {
                    post.liked = !post.liked;
                    post.likes += post.liked ? 1 : -1;
                  }),
                  icon: Icon(
                    post.liked ? Icons.favorite : Icons.favorite_border,
                    color: post.liked ? Colors.pinkAccent : Colors.white,
                  ),
                ),
                Text('${post.likes}'),
                const SizedBox(width: 14),
                IconButton(
                  onPressed: () => _openComments(post),
                  icon: const Icon(Icons.chat_bubble_outline),
                ),
                Text('${post.comments.length}'),
                const SizedBox(width: 14),
                IconButton(
                  onPressed: () {
                    setState(() => post.shares++);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('تمت مشاركة المنشور')),
                    );
                  },
                  icon: const Icon(Icons.share_outlined),
                ),
                Text('${post.shares}'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// -------------------------------------------------------------------- Games
class _Game {
  const _Game({
    required this.name,
    required this.description,
    required this.icon,
    required this.players,
    required this.prize,
    required this.available,
  });
  final String name;
  final String description;
  final IconData icon;
  final String players;
  final String prize;
  final bool available;
}

const _games = [
  _Game(
    name: 'تحدي الحظ',
    description: 'لعبة غرف تنافسية، توقّع واربح العملات مع أصدقائك في الغرفة.',
    icon: Icons.casino,
    players: '12.4K لاعب',
    prize: 'حتى 50,000 عملة',
    available: true,
  ),
  _Game(
    name: 'سباق النجوم',
    description: 'سباق متعدد اللاعبين بتصنيفات أسبوعية ومكافآت للفائزين.',
    icon: Icons.rocket_launch,
    players: '8.1K لاعب',
    prize: 'حتى 30,000 عملة',
    available: true,
  ),
  _Game(
    name: 'ملك الغرفة',
    description: 'مسابقة داخل الغرفة الصوتية لأعلى مرسل هدايا في الجلسة.',
    icon: Icons.emoji_events,
    players: '5.7K لاعب',
    prize: 'تاج ذهبي + عملات',
    available: true,
  ),
  _Game(
    name: 'بطولة غمزه الكبرى',
    description: 'بطولة موسمية قادمة بين الوكالات بجوائز كبرى.',
    icon: Icons.workspace_premium,
    players: 'قريباً',
    prize: 'جوائز موسمية',
    available: false,
  ),
  _Game(
    name: 'كنز الصحراء',
    description: 'مغامرة جماعية قادمة لاكتشاف الكنوز مع فريقك.',
    icon: Icons.explore,
    players: 'قريباً',
    prize: 'ألماس وعملات',
    available: false,
  ),
];

class GamesScreen extends StatelessWidget {
  const GamesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final available = _games.where((g) => g.available).toList();
    final upcoming = _games.where((g) => !g.available).toList();
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const TopBar(),
        const SizedBox(height: 18),
        GlassCard(
          child: Row(
            children: [
              const Icon(Icons.emoji_events, color: _gold, size: 44),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('آخر الفائزين',
                        style: TextStyle(
                            fontWeight: FontWeight.w900, fontSize: 17)),
                    Text('كرار فاز في تحدي الحظ بمبلغ 25,000 عملة',
                        style: TextStyle(color: _lavender)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const SectionHeader(title: 'الألعاب المتاحة', icon: Icons.sports_esports),
        const SizedBox(height: 12),
        for (final game in available) _gameCard(context, game),
        const SizedBox(height: 18),
        const SectionHeader(title: 'ألعاب قادمة', icon: Icons.schedule),
        const SizedBox(height: 12),
        for (final game in upcoming) _gameCard(context, game),
      ],
    );
  }

  Widget _gameCard(BuildContext context, _Game game) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        child: Row(
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [Color(0xFF4A148C), _neon],
                ),
              ),
              child: Icon(game.icon, size: 38, color: Colors.white),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(game.name,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w900)),
                  Text(game.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: _lavender)),
                  const SizedBox(height: 4),
                  Text('${game.players} · ${game.prize}',
                      style: const TextStyle(color: _gold, fontSize: 13)),
                ],
              ),
            ),
            const SizedBox(width: 10),
            game.available
                ? GoldButton(
                    label: 'العب',
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (_) => GameDetailScreen(game: game)),
                    ),
                  )
                : const Chip(
                    label: Text('قريباً'),
                    backgroundColor: Color(0xFF2A1454),
                  ),
          ],
        ),
      ),
    );
  }
}

class GameDetailScreen extends StatelessWidget {
  const GameDetailScreen({super.key, required this.game});
  final _Game game;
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
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  Text(game.name,
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.w900)),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                height: 230,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4A148C), _neon, _gold],
                  ),
                ),
                child: Icon(game.icon, size: 110, color: Colors.white),
              ),
              const SizedBox(height: 20),
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(game.description,
                        style: const TextStyle(fontSize: 17)),
                    const SizedBox(height: 14),
                    Row(children: [
                      const Icon(Icons.people, color: _lavender),
                      const SizedBox(width: 8),
                      Text(game.players),
                      const SizedBox(width: 22),
                      const Icon(Icons.emoji_events, color: _gold),
                      const SizedBox(width: 8),
                      Text(game.prize),
                    ]),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const SectionHeader(title: 'أفضل اللاعبين', icon: Icons.leaderboard),
              const SizedBox(height: 12),
              for (final entry in [
                ('كرار', '98,400'),
                ('سارة', '87,250'),
                ('حاتم العراق', '76,900'),
              ])
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: GlassCard(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: _neon,
                          child: Icon(Icons.person, color: Colors.white),
                        ),
                        const SizedBox(width: 12),
                        Text(entry.$1,
                            style:
                                const TextStyle(fontWeight: FontWeight.w800)),
                        const Spacer(),
                        Text(entry.$2,
                            style: const TextStyle(color: _gold)),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              SizedBox(
                height: 60,
                child: FilledButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content:
                              Text('دخول اللعبة الفعلي يبدأ مع ربط الخلفية')),
                    );
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: _neon,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                    textStyle: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w900),
                  ),
                  child: const Text('دخول اللعبة'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

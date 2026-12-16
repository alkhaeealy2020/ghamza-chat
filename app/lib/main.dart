import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'auth_screens.dart';

/// GHAMZA CHAT | غمزه شات
/// Phase 1 foundation: premium purple identity, Arabic RTL first,
/// five main sections. Backend wiring (Supabase + LiveKit) lands in
/// the following phases — see docs/ROADMAP.md.
void main() => runApp(const GhamzaApp());

abstract final class GhamzaColors {
  static const deepPurple = Color(0xFF160A2E);
  static const violet = Color(0xFF2A1454);
  static const neonPurple = Color(0xFF9B5CFF);
  static const brightPurple = Color(0xFFB388FF);
  static const lavender = Color(0xFFD9CCFF);
  static const gold = Color(0xFFF2C572);
  static const glass = Color(0x1FFFFFFF);
}

class GhamzaApp extends StatelessWidget {
  const GhamzaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData.dark(useMaterial3: true);
    return MaterialApp(
      title: 'غمزه شات',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: base.copyWith(
        scaffoldBackgroundColor: GhamzaColors.deepPurple,
        colorScheme: base.colorScheme.copyWith(
          primary: GhamzaColors.neonPurple,
          secondary: GhamzaColors.gold,
          surface: GhamzaColors.violet,
        ),
        textTheme: GoogleFonts.ibmPlexSansArabicTextTheme(base.textTheme)
            .apply(bodyColor: Colors.white, displayColor: Colors.white),
      ),
      home: const WelcomeScreen(),
    );
  }
}

class GhamzaShell extends StatefulWidget {
  const GhamzaShell({super.key});
  @override
  State<GhamzaShell> createState() => _GhamzaShellState();
}

class _GhamzaShellState extends State<GhamzaShell> {
  int _index = 0;
  static const _pages = [
    HomePage(),
    PlaceholderPage(title: 'الألعاب', icon: Icons.sports_esports),
    VoiceRoomPage(),
    PlaceholderPage(title: 'المجتمع', icon: Icons.people_alt),
    PlaceholderPage(title: 'الملف الشخصي', icon: Icons.person),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _GradientBackground(child: _pages[_index]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        backgroundColor: GhamzaColors.violet,
        indicatorColor: GhamzaColors.neonPurple.withValues(alpha: 0.35),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'الرئيسية'),
          NavigationDestination(
              icon: Icon(Icons.sports_esports), label: 'الألعاب'),
          NavigationDestination(icon: Icon(Icons.mic), label: 'الغرف'),
          NavigationDestination(
              icon: Icon(Icons.people_alt), label: 'المجتمع'),
          NavigationDestination(icon: Icon(Icons.person), label: 'حسابي'),
        ],
      ),
    );
  }
}

class _GradientBackground extends StatelessWidget {
  const _GradientBackground({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              GhamzaColors.violet,
              GhamzaColors.deepPurple,
              Color(0xFF0D0619),
            ],
          ),
        ),
        child: SafeArea(child: child),
      );
}

class GlassCard extends StatelessWidget {
  const GlassCard({super.key, required this.child, this.padding});
  final Widget child;
  final EdgeInsetsGeometry? padding;
  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: Container(
            padding: padding ?? const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: GhamzaColors.glass,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                  color: GhamzaColors.brightPurple.withValues(alpha: 0.45)),
              boxShadow: [
                BoxShadow(
                  color: GhamzaColors.neonPurple.withValues(alpha: 0.25),
                  blurRadius: 24,
                ),
              ],
            ),
            child: child,
          ),
        ),
      );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          children: [
            Text('غمزه شات',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: GhamzaColors.lavender,
                    )),
            const Spacer(),
            IconButton(
                onPressed: () {},
                icon: const Icon(Icons.search, color: Colors.white)),
            IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_none,
                    color: Colors.white)),
          ],
        ),
        const SizedBox(height: 16),
        const GlassCard(
          child: Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: GhamzaColors.neonPurple,
                child: Icon(Icons.person, color: Colors.white, size: 32),
              ),
              SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('أهلاً بك في غمزه',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  Text('المستوى 1 · VIP',
                      style: TextStyle(color: GhamzaColors.gold)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text('غرف صوتية شائعة',
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        for (var i = 1; i <= 3; i++) ...[
          GlassCard(
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 26,
                  backgroundColor: GhamzaColors.violet,
                  child: Icon(Icons.mic, color: GhamzaColors.brightPurple),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('غرفة السهرة $i',
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w700)),
                      const Text('العراق · 128 عضواً',
                          style: TextStyle(color: GhamzaColors.lavender)),
                    ],
                  ),
                ),
                FilledButton(
                  onPressed: () {},
                  style: FilledButton.styleFrom(
                      backgroundColor: GhamzaColors.neonPurple),
                  child: const Text('انضمام'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

/// Voice room preview: exactly 30 mic seats, 6 columns x 5 rows.
class VoiceRoomPage extends StatelessWidget {
  const VoiceRoomPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Text('غرفتي الصوتية',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: GhamzaColors.lavender)),
              const Spacer(),
              const Icon(Icons.settings, color: Colors.white),
            ],
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 6,
              mainAxisSpacing: 14,
              crossAxisSpacing: 10,
            ),
            itemCount: 30,
            itemBuilder: (context, i) => Column(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: GhamzaColors.glass,
                    border: Border.all(
                      color: i == 0
                          ? GhamzaColors.gold
                          : GhamzaColors.brightPurple.withValues(alpha: 0.5),
                      width: i == 0 ? 2.5 : 1.2,
                    ),
                    boxShadow: i == 0
                        ? [
                            BoxShadow(
                              color: GhamzaColors.neonPurple
                                  .withValues(alpha: 0.6),
                              blurRadius: 16,
                            )
                          ]
                        : null,
                  ),
                  child: Icon(
                    i == 0 ? Icons.mic : Icons.mic_off,
                    color: i == 0
                        ? Colors.white
                        : GhamzaColors.lavender.withValues(alpha: 0.6),
                    size: 22,
                  ),
                ),
                const SizedBox(height: 4),
                Text(i == 0 ? 'المالك' : '${i + 1}',
                    style: const TextStyle(
                        fontSize: 11, color: GhamzaColors.lavender)),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: GlassCard(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                for (final icon in [
                  Icons.sports_esports,
                  Icons.card_giftcard,
                  Icons.mic,
                  Icons.image,
                  Icons.chat_bubble,
                ])
                  IconButton(
                    onPressed: () {},
                    icon: Icon(icon, color: Colors.white),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class PlaceholderPage extends StatelessWidget {
  const PlaceholderPage({super.key, required this.title, required this.icon});
  final String title;
  final IconData icon;
  @override
  Widget build(BuildContext context) => Center(
        child: GlassCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 56, color: GhamzaColors.brightPurple),
              const SizedBox(height: 12),
              Text(title,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              const Text('قيد البناء ضمن خارطة الطريق',
                  style: TextStyle(color: GhamzaColors.lavender)),
            ],
          ),
        ),
      );
}

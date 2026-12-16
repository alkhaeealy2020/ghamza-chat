import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ghamza_chat/main.dart';

void main() {
  testWidgets('rooms reference screenshot', (tester) async {
    final regular = File('test/fonts/NotoSansArabic-Regular.ttf').readAsBytesSync();
    final bold = File('test/fonts/NotoSansArabic-Bold.ttf').readAsBytesSync();
    final loader2 = FontLoader('NotoSansArabic')
      ..addFont(Future.value(ByteData.view(regular.buffer)))
      ..addFont(Future.value(ByteData.view(bold.buffer)));
    await loader2.load();
    for (final entry in {
      'MaterialIcons': 'test/fonts/MaterialIcons-Regular.otf',
      'DejaVuSans': 'test/fonts/DejaVuSans.ttf',
    }.entries) {
      final bytes = File(entry.value).readAsBytesSync();
      final l = FontLoader(entry.key)
        ..addFont(Future.value(ByteData.view(bytes.buffer)));
      await l.load();
    }
    tester.view.physicalSize = const Size(543, 965);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'NotoSansArabic',
        fontFamilyFallback: const ['DejaVuSans'],
        brightness: Brightness.dark,
        scaffoldBackgroundColor: GhamzaColors.deepPurple,
        colorScheme: const ColorScheme.dark(
          primary: GhamzaColors.neonPurple,
          surface: GhamzaColors.violet,
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            textStyle: const TextStyle(fontFamily: 'NotoSansArabic', fontWeight: FontWeight.w800),
          ),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white, fontFamily: 'NotoSansArabic'),
          bodyLarge: TextStyle(color: Colors.white, fontFamily: 'NotoSansArabic'),
        ),
      ),
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child!,
      ),
      home: const GhamzaShell(),
    ));
    await tester.runAsync(() async {
      final context = tester.element(find.byType(GhamzaShell));
      for (final asset in [
        'assets/avatar.png',
        'assets/banner_crown_gold.png',
        'assets/banner_crown_only.png',
        'assets/banner_mic.png',
        'assets/cover_family.png',
        'assets/cover_games.png',
        'assets/cover_iraq2.png',
        'assets/cover_music.png',
        'assets/cover_sport.png',
        'assets/cover_youth.png',
        'assets/latest_baghdad.png',
        'assets/latest_crown.png',
        'assets/latest_hearts.png',
        'assets/latest_nature.png',
        'assets/logo_g.png',
        'assets/post_sunset_clean.png',
        'assets/room_iraq.png',
        'assets/room_karbala.png',
        'assets/room_kingdom.png',
      ]) {
        await precacheImage(AssetImage(asset), context);
      }
    });
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.byIcon(Icons.mic).last);
    await tester.pump(const Duration(milliseconds: 500));
    await expectLater(
      find.byType(GhamzaShell),
      matchesGoldenFile('goldens/rooms.png'),
    );
  });
}

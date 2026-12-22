import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ghamza_chat/rebuild/login_screen.dart';

void main() {
  testWidgets('rebuild login validates and sends phone', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    String? sent;
    await tester.pumpWidget(
        MaterialApp(home: RebuildLoginScreen(onSendCode: (v) => sent = v)));
    expect(find.text('غمزة شات'), findsOneWidget);
    await tester.tap(find.byKey(const Key('login-send-code')));
    await tester.pump();
    expect(find.text('أدخل رقم هاتف صحيح'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('login-phone')), '7701234567');
    await tester.tap(find.byKey(const Key('login-send-code')));
    await tester.pump();
    expect(sent, '+9647701234567');
  });
}

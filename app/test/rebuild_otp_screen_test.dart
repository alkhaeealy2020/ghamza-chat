import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ghamza_chat/rebuild/otp_screen.dart';

void main() {
  testWidgets('rebuild otp validates and verifies code', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    String? verified;
    await tester.pumpWidget(MaterialApp(
        home: RebuildOtpScreen(
            phone: '+9647701234567', onVerify: (v) => verified = v)));
    expect(find.text('رمز التحقق'), findsOneWidget);
    await tester.tap(find.byKey(const Key('otp-verify')));
    await tester.pump();
    expect(find.textContaining('6 أرقام'), findsWidgets);
    for (var i = 0; i < 6; i++) {
      await tester.enterText(find.byKey(Key('otp-$i')), '${i + 1}');
    }
    await tester.tap(find.byKey(const Key('otp-verify')));
    await tester.pump();
    expect(verified, '123456');
  });
}

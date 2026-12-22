import 'package:flutter/material.dart';

class RebuildLoginScreen extends StatefulWidget {
  const RebuildLoginScreen({super.key, this.onSendCode, this.onGuest});
  final ValueChanged<String>? onSendCode;
  final VoidCallback? onGuest;
  @override
  State<RebuildLoginScreen> createState() => _RebuildLoginScreenState();
}

class _RebuildLoginScreenState extends State<RebuildLoginScreen> {
  final _phone = TextEditingController();
  String? _error;
  @override
  void dispose() {
    _phone.dispose();
    super.dispose();
  }

  void _submit() {
    final value = _phone.text.trim();
    if (value.length < 10) {
      setState(() => _error = 'أدخل رقم هاتف صحيح');
      return;
    }
    setState(() => _error = null);
    widget.onSendCode?.call('+964$value');
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xff12051f),
        body: Container(
          decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [
            Color(0xff2a0a4a),
            Color(0xff12051f),
            Color(0xff1b0733)
          ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
          child: SafeArea(
              child: ListView(padding: const EdgeInsets.all(24), children: [
            const SizedBox(height: 24),
            Center(
                child: Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: const Color(0xffa855f7), width: 2),
                        boxShadow: const [
                          BoxShadow(color: Color(0x88a855f7), blurRadius: 36)
                        ]),
                    child: ClipOval(
                        child: Image.asset('assets/new_logo_eye_clean.png',
                            fit: BoxFit.cover)))),
            const SizedBox(height: 20),
            const Text('غمزة شات',
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 42,
                    fontWeight: FontWeight.bold)),
            const Text('GHAMZA CHAT',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xfffbbf24), letterSpacing: 4)),
            const SizedBox(height: 10),
            const Text('صوتك يبدأ الحكاية',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 18)),
            const SizedBox(height: 32),
            Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                    color: const Color(0xcc24103d),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: const Color(0xffa855f7))),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text('رقم الهاتف',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      TextField(
                          key: const Key('login-phone'),
                          controller: _phone,
                          keyboardType: TextInputType.phone,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                              hintText: 'أدخل رقم الهاتف',
                              hintStyle: const TextStyle(color: Colors.white54),
                              prefixText: '+964 ',
                              prefixStyle: const TextStyle(color: Colors.white),
                              filled: true,
                              fillColor: const Color(0xff1b0733),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(18)))),
                      if (_error != null)
                        Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(_error!,
                                style:
                                    const TextStyle(color: Colors.redAccent))),
                      const SizedBox(height: 10),
                      const Text('سنرسل رمز تحقق إلى رقمك لتأكيد الدخول',
                          style: TextStyle(color: Colors.white60)),
                      const SizedBox(height: 18),
                      FilledButton(
                          key: const Key('login-send-code'),
                          onPressed: _submit,
                          style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xffd97706),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20))),
                          child: const Text('إرسال رمز التحقق',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold))),
                      TextButton(
                          onPressed: widget.onGuest,
                          child: const Text('المتابعة كضيف',
                              style: TextStyle(color: Color(0xffc084fc)))),
                    ])),
            const SizedBox(height: 24),
            const Text('أو المتابعة عبر',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white60)),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(
                  child: OutlinedButton(
                      onPressed: () {}, child: const Text('Google'))),
              const SizedBox(width: 12),
              Expanded(
                  child: OutlinedButton(
                      onPressed: () {}, child: const Text('Apple')))
            ]),
            const SizedBox(height: 20),
            const Text(
                'بالضغط على إرسال رمز التحقق، أنت توافق على شروط الاستخدام وسياسة الخصوصية',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white54)),
          ])),
        ),
      ),
    );
  }
}

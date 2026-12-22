import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RebuildOtpScreen extends StatefulWidget {
  const RebuildOtpScreen(
      {super.key,
      required this.phone,
      this.onVerify,
      this.onResend,
      this.onChangePhone});
  final String phone;
  final ValueChanged<String>? onVerify;
  final VoidCallback? onResend;
  final VoidCallback? onChangePhone;
  @override
  State<RebuildOtpScreen> createState() => _RebuildOtpScreenState();
}

class _RebuildOtpScreenState extends State<RebuildOtpScreen> {
  final _controllers = List.generate(6, (_) => TextEditingController());
  final _focus = List.generate(6, (_) => FocusNode());
  int _seconds = 45;
  Timer? _timer;
  String? _error;
  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _seconds = 45;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      if (_seconds == 0) {
        t.cancel();
        return;
      }
      setState(() => _seconds--);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in _controllers) c.dispose();
    for (final f in _focus) f.dispose();
    super.dispose();
  }

  String get _code => _controllers.map((c) => c.text).join();
  void _verify() {
    if (_code.length != 6) {
      setState(() => _error = 'أدخل رمز التحقق المكوّن من 6 أرقام');
      return;
    }
    setState(() => _error = null);
    widget.onVerify?.call(_code);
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
              Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                      onPressed: () => Navigator.maybePop(context),
                      icon: const Icon(Icons.arrow_forward,
                          color: Colors.white))),
              Center(
                  child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: const Color(0xffa855f7), width: 2),
                          boxShadow: const [
                            BoxShadow(color: Color(0x88a855f7), blurRadius: 32)
                          ]),
                      child: const Icon(Icons.mic,
                          size: 56, color: Color(0xfffbbf24)))),
              const SizedBox(height: 16),
              const Text('غمزة شات',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold)),
              const Text('GHAMZA CHAT',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xfffbbf24), letterSpacing: 4)),
              const SizedBox(height: 24),
              const Text('رمز التحقق',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold)),
              Text('أدخل الرمز المرسل إلى ${widget.phone}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 24),
              Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                      color: const Color(0xcc24103d),
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: const Color(0xffa855f7))),
                  child: Column(children: [
                    const Text('رمز الأمان مكوّن من 6 أرقام',
                        style: TextStyle(color: Colors.white70)),
                    const SizedBox(height: 16),
                    Directionality(
                        textDirection: TextDirection.ltr,
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              for (var i = 0; i < 6; i++)
                                SizedBox(
                                    width: 44,
                                    child: TextField(
                                        key: Key('otp-$i'),
                                        controller: _controllers[i],
                                        focusNode: _focus[i],
                                        textAlign: TextAlign.center,
                                        keyboardType: TextInputType.number,
                                        maxLength: 1,
                                        inputFormatters: [
                                          FilteringTextInputFormatter.digitsOnly
                                        ],
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 22,
                                            fontWeight: FontWeight.bold),
                                        decoration: InputDecoration(
                                            counterText: '',
                                            filled: true,
                                            fillColor: const Color(0xff1b0733),
                                            border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(14)),
                                            focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                borderSide: const BorderSide(
                                                    color: Color(0xfffbbf24),
                                                    width: 2))),
                                        onChanged: (v) {
                                          if (v.isNotEmpty && i < 5)
                                            _focus[i + 1].requestFocus();
                                          if (v.isEmpty && i > 0)
                                            _focus[i - 1].requestFocus();
                                        })),
                            ])),
                    if (_error != null)
                      Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Text(_error!,
                              style: const TextStyle(color: Colors.redAccent))),
                    const SizedBox(height: 16),
                    TextButton(
                        onPressed: _seconds == 0
                            ? () {
                                widget.onResend?.call();
                                _startTimer();
                              }
                            : null,
                        child: Text(_seconds == 0
                            ? 'إعادة إرسال الرمز'
                            : 'إعادة الإرسال خلال 00:${_seconds.toString().padLeft(2, '0')}')),
                  ])),
              const SizedBox(height: 24),
              FilledButton(
                  key: const Key('otp-verify'),
                  onPressed: _verify,
                  style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xffd97706),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20))),
                  child: const Text('تأكيد الدخول',
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold))),
              TextButton(
                  onPressed: widget.onChangePhone,
                  child: const Text('تغيير رقم الهاتف')),
              const Text('لحماية حسابك، لا تشارك هذا الرمز مع أي شخص',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white54)),
            ])),
          ),
        ));
  }
}

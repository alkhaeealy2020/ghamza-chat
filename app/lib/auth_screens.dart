import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'main.dart';

/// Authentication screens matching the approved light-purple references:
/// 07 welcome/login, 06 OTP verification, 05 create account.
/// Backend wiring (Supabase phone OTP + social login) lands in Phase 2.
const _ink = Color(0xFF2A1454);
const _violet = Color(0xFF7B2FF7);
const _lavenderBorder = Color(0xFFD9CCFF);

class _AuthScaffold extends StatelessWidget {
  const _AuthScaffold({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE9E2FF), Colors.white, Color(0xFFF1EBFF)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
            child: child,
          ),
        ),
      ),
    );
  }
}

class GhamzaLogo extends StatelessWidget {
  const GhamzaLogo({super.key, this.size = 92});
  final double size;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: size,
              height: size,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xFF9B5CFF), Color(0xFF4A148C)],
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                'G',
                style: GoogleFonts.spaceGrotesk(
                  fontSize: size * 0.58,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ),
            Positioned(
              top: 2,
              right: 2,
              child: Icon(Icons.star,
                  size: size * 0.24, color: const Color(0xFFF2C572)),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text('غمزه',
            style: TextStyle(
                fontSize: 44, fontWeight: FontWeight.w900, color: _ink)),
        Text(
          'G H A M Z A',
          style: GoogleFonts.spaceGrotesk(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            letterSpacing: 4,
            color: _ink,
          ),
        ),
      ],
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({required this.label, required this.onPressed});
  final String label;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) => SizedBox(
        width: double.infinity,
        height: 60,
        child: FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: _violet,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(32)),
            textStyle:
                const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          child: Text(label),
        ),
      );
}

class _SecondaryButton extends StatelessWidget {
  const _SecondaryButton({required this.label, required this.onPressed});
  final String label;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) => SizedBox(
        width: double.infinity,
        height: 60,
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: _violet,
            side: const BorderSide(color: _violet, width: 1.6),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(32)),
            textStyle:
                const TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
          ),
          child: Text(label),
        ),
      );
}

InputDecoration _field(String hint, IconData icon) => InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: _violet),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(32),
        borderSide: const BorderSide(color: _lavenderBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(32),
        borderSide: const BorderSide(color: _lavenderBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(32),
        borderSide: const BorderSide(color: _violet, width: 1.8),
      ),
    );

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return _AuthScaffold(
      child: Column(
        children: [
          const GhamzaLogo(),
          const SizedBox(height: 28),
          const Text('مرحباً بك في غمزه',
              style: TextStyle(
                  fontSize: 32, fontWeight: FontWeight.w900, color: _ink)),
          const SizedBox(height: 8),
          const Text('عالمك الرقمي بين يديك ..',
              style: TextStyle(fontSize: 18, color: Color(0xFF6B5B95))),
          const SizedBox(height: 32),
          TextField(
            keyboardType: TextInputType.phone,
            textDirection: TextDirection.ltr,
            decoration: _field('أدخل رقم هاتفك', Icons.phone).copyWith(
              prefixText: '🇮🇶 +964  ',
              prefixStyle: const TextStyle(
                  fontSize: 17, fontWeight: FontWeight.w700, color: _ink),
            ),
          ),
          const SizedBox(height: 18),
          _PrimaryButton(
            label: 'متابعة',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const OtpScreen()),
            ),
          ),
          const SizedBox(height: 22),
          const Row(children: [
            Expanded(child: Divider(color: _lavenderBorder)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 14),
              child: Text('أو', style: TextStyle(color: Color(0xFF6B5B95))),
            ),
            Expanded(child: Divider(color: _lavenderBorder)),
          ]),
          const SizedBox(height: 22),
          _SecondaryButton(
            label: 'إنشاء حساب جديد',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const SignUpScreen()),
            ),
          ),
          const SizedBox(height: 30),
          const Icon(Icons.shield_outlined, color: _violet),
          const SizedBox(height: 8),
          const Text('باستخدامك للتطبيق، فإنك توافق على',
              style: TextStyle(color: Color(0xFF6B5B95))),
          const Text('شروط الاستخدام  |  سياسة الخصوصية',
              style: TextStyle(
                  color: _violet, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return _AuthScaffold(
      child: Column(
        children: [
          const GhamzaLogo(size: 72),
          const SizedBox(height: 20),
          const Icon(Icons.lock, size: 64, color: _violet),
          const SizedBox(height: 14),
          const Text('تحقق من رقم هاتفك',
              style: TextStyle(
                  fontSize: 30, fontWeight: FontWeight.w900, color: _ink)),
          const SizedBox(height: 8),
          const Text('أدخل رمز التحقق المرسل إلى رقمك',
              style: TextStyle(fontSize: 17, color: Color(0xFF6B5B95))),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFEDE6FF),
              borderRadius: BorderRadius.circular(28),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.edit, color: _violet),
                Text('+964 770 123 4567',
                    textDirection: TextDirection.ltr,
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: _ink)),
                Icon(Icons.phone, color: _violet),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (var i = 0; i < 6; i++)
                  SizedBox(
                    width: 48,
                    child: TextField(
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      maxLength: 1,
                      decoration: _field('', Icons.circle).copyWith(
                        counterText: '',
                        prefixIcon: null,
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFEDE6FF),
              borderRadius: BorderRadius.circular(28),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.refresh, color: _violet),
                SizedBox(width: 8),
                Text('إعادة إرسال الرمز',
                    style: TextStyle(
                        fontWeight: FontWeight.w700, color: _ink)),
                SizedBox(width: 16),
                Icon(Icons.timer_outlined, color: _violet),
                SizedBox(width: 6),
                Text('00:59',
                    style: TextStyle(
                        fontWeight: FontWeight.w800, color: _ink)),
              ],
            ),
          ),
          const SizedBox(height: 22),
          _PrimaryButton(
            label: 'تأكيد ومتابعة',
            onPressed: () => Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const GhamzaShell()),
            ),
          ),
          const SizedBox(height: 20),
          _SecondaryButton(
            label: 'تغيير رقم الهاتف',
            onPressed: () => Navigator.of(context).pop(),
          ),
          const SizedBox(height: 24),
          const Text('بأمان .. تكمل رحلتك مع غمزه',
              style: TextStyle(color: Color(0xFF6B5B95))),
        ],
      ),
    );
  }
}

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool _male = true;
  @override
  Widget build(BuildContext context) {
    return _AuthScaffold(
      child: Column(
        children: [
          const GhamzaLogo(size: 72),
          const SizedBox(height: 18),
          const Text('إنشاء حساب جديد',
              style: TextStyle(
                  fontSize: 30, fontWeight: FontWeight.w900, color: _ink)),
          const SizedBox(height: 6),
          const Text('انضم إلى عالم غمزه الآن',
              style: TextStyle(fontSize: 17, color: Color(0xFF6B5B95))),
          const SizedBox(height: 24),
          Stack(
            children: [
              const CircleAvatar(
                radius: 58,
                backgroundColor: Color(0xFFE4D9FF),
                child: Icon(Icons.person, size: 64, color: _violet),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                      color: _violet, shape: BoxShape.circle),
                  child: const Icon(Icons.camera_alt,
                      color: Colors.white, size: 20),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text('اختيار صورة شخصية',
              style: TextStyle(fontWeight: FontWeight.w700, color: _ink)),
          const SizedBox(height: 22),
          TextField(decoration: _field('اسم المستخدم', Icons.person)),
          const SizedBox(height: 14),
          TextField(
            decoration:
                _field('تاريخ الميلاد   مثال: 01/01/1995', Icons.calendar_month),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _GenderChip(
                  label: 'ذكر',
                  icon: Icons.male,
                  selected: _male,
                  onTap: () => setState(() => _male = true),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _GenderChip(
                  label: 'أنثى',
                  icon: Icons.female,
                  selected: !_male,
                  onTap: () => setState(() => _male = false),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          TextField(
              decoration: _field('نبذة تعريفية (اختيارية)', Icons.edit)),
          const SizedBox(height: 22),
          _PrimaryButton(
            label: 'إنشاء الحساب',
            onPressed: () => Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const GhamzaShell()),
            ),
          ),
          const SizedBox(height: 18),
          _SecondaryButton(
            label: 'العودة لتسجيل الدخول',
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}

class _GenderChip extends StatelessWidget {
  const _GenderChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => SizedBox(
        height: 56,
        child: FilledButton.icon(
          onPressed: onTap,
          icon: Icon(icon),
          label: Text(label,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          style: FilledButton.styleFrom(
            backgroundColor:
                selected ? _violet : const Color(0xFFEDE6FF),
            foregroundColor: selected ? Colors.white : _ink,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28)),
          ),
        ),
      );
}

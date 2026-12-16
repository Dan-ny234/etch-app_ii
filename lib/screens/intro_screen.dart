import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/brand.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key, required this.onContinue});
  final VoidCallback onContinue;
  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..forward();
    _fade = CurvedAnimation(parent: _c, curve: Curves.easeOut);
    _slide = Tween(begin: const Offset(0, 0.08), end: Offset.zero).animate(CurvedAnimation(parent: _c, curve: Curves.easeOutCubic));
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: EtchGradients.blueBrand),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
            child: FadeTransition(
              opacity: _fade,
              child: SlideTransition(
                position: _slide,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 24),
                    Row(children: const [
                      EtchLogoMark(size: 46, light: true),
                      SizedBox(width: 12),
                      EtchWordmark(light: true, size: 34),
                    ]),
                    const Spacer(),
                    const Text(
                      'Learn together.\nChat personally.',
                      style: TextStyle(color: Colors.white, fontSize: 42, fontWeight: FontWeight.w900, height: 1.08, letterSpacing: -1),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'Etch is a personal tutorials chat space where students and tutors connect, learn, and grow — one message at a time.',
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.82), fontSize: 16, height: 1.7),
                    ),
                    const SizedBox(height: 28),
                    Wrap(spacing: 10, runSpacing: 10, children: const [
                      _FeaturePill(icon: Icons.chat_bubble_outline_rounded, label: 'Personal chats'),
                      _FeaturePill(icon: Icons.school_outlined, label: 'Student & tutor'),
                      _FeaturePill(icon: Icons.lock_outline_rounded, label: 'Private & safe'),
                    ]),
                    const Spacer(),
                    PrimaryBtn(label: 'Get started', onPressed: widget.onContinue, invert: true),
                    const SizedBox(height: 14),
                    Center(
                      child: Text(
                        'Built for focused learning conversations',
                        style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 13, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FeaturePill extends StatelessWidget {
  const _FeaturePill({required this.icon, required this.label});
  final IconData icon;
  final String label;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(999), border: Border.all(color: Colors.white24)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: Colors.white, size: 16),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
      ]),
    );
  }
}

import 'package:flutter/material.dart';
import '../../app_state.dart';
import '../../models.dart';
import '../../theme.dart';
import '../../widgets/brand.dart';
import '../home_shell.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.state});
  final AppState state;
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final password = TextEditingController();
  bool obscure = true;
  bool loading = false;
  String? error;

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    setState(() {
      loading = true;
      error = null;
    });
    final res = await widget.state.login(email: email.text, password: password.text);
    if (!mounted) return;
    setState(() => loading = false);
    if (res.ok) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => HomeShell(state: widget.state)),
        (r) => false,
      );
    } else {
      setState(() => error = res.message ?? 'Enter a valid email and password.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Row(
          children: [
            // LEFT / MOBILE: sign-in form
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 28),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              onPressed: () => Navigator.pop(context),
                              icon: const Icon(Icons.arrow_back_rounded, color: EtchColors.ink),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                            ),
                            const Spacer(),
                            const EtchLogo(height: 40, variant: EtchLogoVariant.blue),
                          ],
                        ),
                        const SizedBox(height: 44),
                        const Text(
                          'Sign in to Etch',
                          style: TextStyle(
                            color: EtchColors.ink,
                            fontSize: 34,
                            fontWeight: FontWeight.w900,
                            height: 1.1,
                            letterSpacing: -0.7,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Welcome back. Continue your personal tutorials, chats and lessons.',
                          style: TextStyle(color: EtchColors.muted, fontSize: 15, height: 1.6),
                        ),
                        const SizedBox(height: 28),

                        const Text(
                          'I am signing in as',
                          style: TextStyle(color: EtchColors.ink, fontSize: 13, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(child: _roleChip('Student', UserRole.student)),
                            const SizedBox(width: 10),
                            Expanded(child: _roleChip('Tutor', UserRole.tutor)),
                          ],
                        ),
                        const SizedBox(height: 22),

                        _fieldLabel('Email address'),
                        const SizedBox(height: 8),
                        TextField(
                          controller: email,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            hintText: 'you@example.com',
                            prefixIcon: Icon(Icons.mail_outline_rounded),
                          ),
                        ),
                        const SizedBox(height: 16),

                        _fieldLabel('Password'),
                        const SizedBox(height: 8),
                        TextField(
                          controller: password,
                          obscureText: obscure,
                          onSubmitted: (_) => _login(),
                          decoration: InputDecoration(
                            hintText: 'Enter your password',
                            prefixIcon: const Icon(Icons.lock_outline_rounded),
                            suffixIcon: IconButton(
                              onPressed: () => setState(() => obscure = !obscure),
                              icon: Icon(obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Password reset will be connected to email later.')),
                            ),
                            child: const Text(
                              'Forgot password?',
                              style: TextStyle(color: EtchColors.blueDeep, fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                        if (error != null) ...[
                          const SizedBox(height: 4),
                          Text(error!, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w600)),
                        ],
                        const SizedBox(height: 10),

                        SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: FilledButton(
                            onPressed: loading ? null : _login,
                            style: FilledButton.styleFrom(
                              backgroundColor: EtchColors.blue,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                              textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                            ),
                            child: loading
                                ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                                : const Text('Sign in'),
                          ),
                        ),
                        const SizedBox(height: 18),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Don't have an account?", style: TextStyle(color: EtchColors.muted, fontSize: 14)),
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Create one', style: TextStyle(color: EtchColors.blue, fontWeight: FontWeight.w800, fontSize: 14)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Text(
                          widget.state.firebaseReady
                              ? 'Firebase is connected. Sign in with your Etch account.'
                              : 'Demo mode: authentication is local for now. Configure Firebase to enable real accounts.',
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: EtchColors.muted, fontSize: 12, height: 1.5),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // RIGHT / DESKTOP ONLY: branded visual side
            if (wide)
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.46,
                child: _BrandSide(state: widget.state),
              ),
          ],
        ),
      ),
    );
  }

  Widget _fieldLabel(String text) => Text(
        text,
        style: const TextStyle(color: EtchColors.ink, fontSize: 13, fontWeight: FontWeight.w700),
      );

  Widget _roleChip(String label, UserRole role) {
    final active = widget.state.pendingRole == role;
    return GestureDetector(
      onTap: () => setState(() => widget.state.pendingRole = role),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: active ? EtchColors.blue : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: active ? EtchColors.blue : EtchColors.line),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: active ? Colors.white : EtchColors.ink,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}

class _BrandSide extends StatelessWidget {
  const _BrandSide({required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: EtchGradients.sunset),
      child: Stack(
        children: [
          const Positioned(top: -60, right: -40, child: _Glow(size: 240, color: Color(0x33FFFFFF))),
          const Positioned(bottom: -80, left: -40, child: _Glow(size: 260, color: Color(0x22FFFFFF))),
          Padding(
            padding: const EdgeInsets.fromLTRB(36, 34, 36, 34),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const EtchLogo(height: 48, variant: EtchLogoVariant.white),
                const Spacer(),
                const Text(
                  'Learn better,\none chat at a time.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 38,
                    fontWeight: FontWeight.w900,
                    height: 1.12,
                    letterSpacing: -0.8,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Personal tutorials with replayable lessons, quizzes, notes and a tutor who gets you.',
                  style: TextStyle(color: Colors.white, fontSize: 15, height: 1.7),
                ),
                const SizedBox(height: 28),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                  ),
                  child: Column(
                    children: [
                      _PreviewBubble(text: 'Can you explain quadratic graphs?', mine: true),
                      const SizedBox(height: 10),
                      _PreviewBubble(text: 'Sure — I\'ll break it down step by step.', mine: false),
                      const SizedBox(height: 10),
                      _PreviewBubble(text: 'Got it, thanks!', mine: true),
                    ],
                  ),
                ),
                const Spacer(),
                const Text(
                  'etch0903@gmail.com',
                  style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PreviewBubble extends StatelessWidget {
  const _PreviewBubble({required this.text, required this.mine});
  final String text;
  final bool mine;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 300),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: mine ? Colors.white : Colors.white.withValues(alpha: 0.18),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(mine ? 16 : 4),
            bottomRight: Radius.circular(mine ? 4 : 16),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: mine ? EtchColors.blueDeep : Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _Glow extends StatelessWidget {
  const _Glow({required this.size, required this.color});
  final double size;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(width: size, height: size, decoration: BoxDecoration(shape: BoxShape.circle, color: color));
  }
}

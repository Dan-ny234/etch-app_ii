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
  void dispose() { email.dispose(); password.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SunsetBackground(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 16, 0),
              child: Row(children: [
                IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back_rounded, color: Colors.white)),
                const SizedBox(width: 4),
                const Text('Log in', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18)),
              ]),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.only(top: 10),
                decoration: const BoxDecoration(color: EtchColors.bg, borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
                  children: [
                    const Text('Welcome back', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: EtchColors.ink)),
                    const SizedBox(height: 8),
                    const Text('Log in to continue your personal tutorials and chats.', style: TextStyle(color: EtchColors.muted, height: 1.6)),
                    const SizedBox(height: 24),
                    const Text('I am logging in as', style: TextStyle(fontWeight: FontWeight.w700, color: EtchColors.ink, fontSize: 13)),
                    const SizedBox(height: 10),
                    Row(children: [
                      Expanded(child: _roleChip('Student', UserRole.student)),
                      const SizedBox(width: 10),
                      Expanded(child: _roleChip('Tutor', UserRole.tutor)),
                    ]),
                    const SizedBox(height: 18),
                    const Text('Email address', style: TextStyle(fontWeight: FontWeight.w700, color: EtchColors.ink, fontSize: 13)),
                    const SizedBox(height: 8),
                    TextField(controller: email, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(hintText: 'you@example.com', prefixIcon: Icon(Icons.mail_outline_rounded))),
                    const SizedBox(height: 14),
                    const Text('Password', style: TextStyle(fontWeight: FontWeight.w700, color: EtchColors.ink, fontSize: 13)),
                    const SizedBox(height: 8),
                    TextField(
                      controller: password,
                      obscureText: obscure,
                      decoration: InputDecoration(
                        hintText: 'Enter your password',
                        prefixIcon: const Icon(Icons.lock_outline_rounded),
                        suffixIcon: IconButton(onPressed: () => setState(() => obscure = !obscure), icon: Icon(obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined)),
                      ),
                    ),
                    if (error != null) ...[const SizedBox(height: 10), Text(error!, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w600))],
                    const SizedBox(height: 10),
                    Align(alignment: Alignment.centerRight, child: TextButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Password reset will be connected to email later.'))), child: const Text('Forgot password?', style: TextStyle(color: EtchColors.blueDeep, fontWeight: FontWeight.w700)))),
                    const SizedBox(height: 8),
                    PrimaryBtn(
                      label: 'Log in',
                      loading: loading,
                      onPressed: () async {
                        setState(() { loading = true; error = null; });
                        final res = await widget.state.login(email: email.text, password: password.text);
                        if (!context.mounted) return;
                        setState(() => loading = false);
                        if (res.ok) {
                          Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (_) => HomeShell(state: widget.state)), (r) => false);
                        } else {
                          setState(() => error = res.message ?? 'Enter your email and password to continue.');
                        }
                      },
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: EtchColors.line)),
                      child: Text(widget.state.firebaseReady ? 'Firebase is connected. Log in with your account.' : 'Demo mode: authentication is local for now. Configure Firebase to enable real accounts.', style: const TextStyle(color: EtchColors.muted, height: 1.5, fontSize: 13)),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _roleChip(String label, UserRole role) {
    final active = widget.state.pendingRole == role;
    return GestureDetector(
      onTap: () => setState(() => widget.state.pendingRole = role),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(color: active ? EtchColors.blue : Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: active ? EtchColors.blue : EtchColors.line)),
        alignment: Alignment.center,
        child: Text(label, style: TextStyle(color: active ? Colors.white : EtchColors.ink, fontWeight: FontWeight.w800)),
      ),
    );
  }
}

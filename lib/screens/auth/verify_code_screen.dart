import 'package:flutter/material.dart';
import '../../app_state.dart';
import '../../theme.dart';
import '../../widgets/brand.dart';
import '../home_shell.dart';

class VerifyCodeScreen extends StatefulWidget {
  const VerifyCodeScreen({super.key, required this.state});
  final AppState state;
  @override
  State<VerifyCodeScreen> createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  final _controllers = List.generate(6, (_) => TextEditingController());
  final _nodes = List.generate(6, (_) => FocusNode());
  String? error;
  bool loading = false;

  @override
  void dispose() {
    for (final c in _controllers) { c.dispose(); }
    for (final n in _nodes) { n.dispose(); }
    super.dispose();
  }

  String get code => _controllers.map((c) => c.text).join();

  @override
  Widget build(BuildContext context) {
    final email = widget.state.pendingCodeEmail ?? 'your email';
    final demoCode = widget.state.pendingCode ?? '';
    return Scaffold(
      body: SunsetBackground(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 16, 0),
              child: Row(children: [
                IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back_rounded, color: Colors.white)),
                const SizedBox(width: 4),
                const Text('Verify your email', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18)),
              ]),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.only(top: 10),
                decoration: const BoxDecoration(color: EtchColors.bg, borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
                  children: [
                    const Text('Enter verification code', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: EtchColors.ink)),
                    const SizedBox(height: 10),
                    Text('We sent a 6-digit code to $email. Enter it below to finish creating your account.', style: const TextStyle(color: EtchColors.muted, height: 1.6)),
                    const SizedBox(height: 28),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(6, (i) {
                        return SizedBox(
                          width: 46,
                          child: TextField(
                            controller: _controllers[i],
                            focusNode: _nodes[i],
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            maxLength: 1,
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                            decoration: InputDecoration(counterText: '', contentPadding: const EdgeInsets.symmetric(vertical: 14), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                            onChanged: (v) {
                              if (v.isNotEmpty && i < 5) _nodes[i + 1].requestFocus();
                              if (v.isEmpty && i > 0) _nodes[i - 1].requestFocus();
                              setState(() => error = null);
                            },
                          ),
                        );
                      }),
                    ),
                    if (error != null) ...[
                      const SizedBox(height: 12),
                      Text(error!, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w600)),
                    ],
                    const SizedBox(height: 24),
                    PrimaryBtn(
                      label: 'Verify & continue',
                      loading: loading,
                      onPressed: () async {
                        if (code.length != 6) { setState(() => error = 'Enter the 6-digit code.'); return; }
                        setState(() { loading = true; error = null; });
                        final res = await widget.state.verifyCode(code);
                        if (!context.mounted) return;
                        setState(() => loading = false);
                        if (res.ok) {
                          Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (_) => HomeShell(state: widget.state)), (r) => false);
                        } else {
                          setState(() => error = res.message ?? 'That code is incorrect. Please try again.');
                        }
                      },
                    ),
                    const SizedBox(height: 14),
                    TextButton(
                      onPressed: () async {
                        final res = await widget.state.resendCode();
                        if (!context.mounted) return;
                        final msg = res.message ?? (res.code != null ? 'A new code was sent to $email (demo code: ${res.code}).' : 'A new code was sent to $email.');
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
                        setState(() {});
                      },
                      child: const Text('Resend code', style: TextStyle(color: EtchColors.blueDeep, fontWeight: FontWeight.w700)),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: EtchColors.bubbleOwn, borderRadius: BorderRadius.circular(16)),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        const Icon(Icons.info_outline_rounded, color: EtchColors.blueDeep, size: 20),
                        const SizedBox(width: 10),
                        Expanded(child: Text(demoCode.isNotEmpty ? 'Demo mode: email sending is not connected yet. Use this code to continue: $demoCode' : 'If Firebase email delivery is not configured, connect a Cloud Function / email provider to send codes.', style: const TextStyle(color: EtchColors.blueDeep, height: 1.5, fontSize: 13, fontWeight: FontWeight.w600))),
                      ]),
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
}

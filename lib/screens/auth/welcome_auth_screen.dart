import 'package:flutter/material.dart';
import '../../widgets/brand.dart';
import '../../app_state.dart';
import 'role_select_screen.dart';
import 'login_screen.dart';

class WelcomeAuthScreen extends StatelessWidget {
  const WelcomeAuthScreen({super.key, required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SunsetBackground(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Row(children: const [
                EtchLogoMark(size: 44, light: true),
                SizedBox(width: 12),
                EtchWordmark(light: true),
              ]),
              const Spacer(),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Welcome to Etch',
                      style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w900, height: 1.1, letterSpacing: -0.8),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'A chat-first space for personal tutorials. Students learn with guidance. Tutors teach with impact.',
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.86), fontSize: 16, height: 1.7),
                    ),
                    const SizedBox(height: 26),
                    PrimaryBtn(
                      label: 'Create an account',
                      invert: true,
                      onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => RoleSelectScreen(state: state))),
                    ),
                    const SizedBox(height: 12),
                    SecondaryBtn(
                      label: 'Log in',
                      light: true,
                      onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => LoginScreen(state: state))),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Center(
                child: Text(
                  'By continuing, you agree to Etch\'s Terms & Privacy Policy.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.72), fontSize: 12, height: 1.5),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

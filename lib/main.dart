import 'package:flutter/material.dart';
import 'theme.dart';
import 'app_state.dart';
import 'screens/intro_screen.dart';
import 'screens/auth/welcome_auth_screen.dart';
import 'screens/home_shell.dart';
import 'package:firebase_core/firebase_core.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Firebase is used when configured (flutterfire). If not configured, app runs in demo mode.
  try {
    await Firebase.initializeApp();
  } catch (_) {
    // no-op: demo mode
  }
  runApp(const EtchApp());
}

class EtchApp extends StatefulWidget {
  const EtchApp({super.key});
  @override
  State<EtchApp> createState() => _EtchAppState();
}

class _EtchAppState extends State<EtchApp> {
  final AppState state = AppState();
  bool showIntro = true;

  @override
  void dispose() {
    state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        return MaterialApp(
          title: 'Etch',
          debugShowCheckedModeBanner: false,
          theme: EtchTheme.light,
          home: _buildHome(),
        );
      },
    );
  }

  Widget _buildHome() {
    if (showIntro) {
      return IntroScreen(onContinue: () => setState(() => showIntro = false));
    }
    if (state.currentUser == null) {
      return WelcomeAuthScreen(state: state);
    }
    return HomeShell(state: state);
  }
}

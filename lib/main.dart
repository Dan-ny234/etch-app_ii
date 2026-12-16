import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/app_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const EtchApp());
}

class EtchApp extends StatelessWidget {
  const EtchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Etch',
      debugShowCheckedModeBanner: false,
      theme: EtchTheme.light,
      home: const AppShell(),
    );
  }
}

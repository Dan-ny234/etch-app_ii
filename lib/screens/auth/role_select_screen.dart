import 'package:flutter/material.dart';
import '../../theme.dart';
import '../../widgets/brand.dart';
import '../../app_state.dart';
import '../../models.dart';
import 'signup_screen.dart';

class RoleSelectScreen extends StatelessWidget {
  const RoleSelectScreen({super.key, required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SunsetBackground(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back_rounded, color: Colors.white)),
              const SizedBox(height: 10),
              const Text('How will you use Etch?', style: TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w900, height: 1.1)),
              const SizedBox(height: 10),
              Text('Choose your role so we can set up the right experience for you.', style: TextStyle(color: Colors.white.withValues(alpha: 0.84), fontSize: 16, height: 1.6)),
              const SizedBox(height: 28),
              _RoleCard(
                icon: Icons.school_rounded,
                title: "I'm a student",
                subtitle: 'Find tutors, join personal tutorials, and learn through chat.',
                onTap: () {
                  state.pendingRole = UserRole.student;
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => SignupScreen(state: state, role: UserRole.student)));
                },
              ),
              const SizedBox(height: 16),
              _RoleCard(
                icon: Icons.person_rounded,
                title: "I'm a tutor",
                subtitle: 'Share your knowledge, teach students, and manage your tutorials.',
                onTap: () {
                  state.pendingRole = UserRole.tutor;
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => SignupScreen(state: state, role: UserRole.tutor)));
                },
              ),
              const Spacer(),
              Center(child: Text('You can always update details later in your profile.', style: TextStyle(color: Colors.white.withValues(alpha: 0.72), fontSize: 12))),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({required this.icon, required this.title, required this.subtitle, required this.onTap});
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 24, offset: const Offset(0, 10))],
        ),
        child: Row(
          children: [
            Container(width: 56, height: 56, decoration: BoxDecoration(color: EtchColors.bubbleOwn, borderRadius: BorderRadius.circular(16)), child: Icon(icon, color: EtchColors.blueDeep, size: 30)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: EtchColors.ink)),
                const SizedBox(height: 6),
                Text(subtitle, style: const TextStyle(color: EtchColors.muted, height: 1.5)),
              ]),
            ),
            const Icon(Icons.arrow_forward_rounded, color: EtchColors.muted),
          ],
        ),
      ),
    );
  }
}

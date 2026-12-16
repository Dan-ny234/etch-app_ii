import 'package:flutter/material.dart';
import '../app_state.dart';
import '../theme.dart';
import '../widgets/brand.dart';
import 'chats_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.state});
  final AppState state;
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      ChatsScreen(state: widget.state),
      const _PlaceholderScreen(title: 'Updates', subtitle: 'Class updates, announcements, and shared resources will appear here.', icon: Icons.campaign_outlined),
      const _PlaceholderScreen(title: 'Calls', subtitle: 'Voice notes, calls, and live class sessions will appear here.', icon: Icons.call_outlined),
      _ProfileScreen(state: widget.state),
    ];
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        backgroundColor: Colors.white,
        indicatorColor: EtchColors.bubbleOwn,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline_rounded), selectedIcon: Icon(Icons.chat_bubble_rounded), label: 'Chats'),
          NavigationDestination(icon: Icon(Icons.campaign_outlined), selectedIcon: Icon(Icons.campaign_rounded), label: 'Updates'),
          NavigationDestination(icon: Icon(Icons.call_outlined), selectedIcon: Icon(Icons.call_rounded), label: 'Calls'),
          NavigationDestination(icon: Icon(Icons.person_outline_rounded), selectedIcon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
      ),
    );
  }
}

class _PlaceholderScreen extends StatelessWidget {
  const _PlaceholderScreen({required this.title, required this.subtitle, required this.icon});
  final String title;
  final String subtitle;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800))),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(width: 84, height: 84, decoration: BoxDecoration(color: EtchColors.bubbleOwn, borderRadius: BorderRadius.circular(24)), child: Icon(icon, size: 40, color: EtchColors.blueDeep)),
            const SizedBox(height: 18),
            Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: EtchColors.ink)),
            const SizedBox(height: 10),
            Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(color: EtchColors.muted, height: 1.6)),
          ]),
        ),
      ),
    );
  }
}

class _ProfileScreen extends StatelessWidget {
  const _ProfileScreen({required this.state});
  final AppState state;
  @override
  Widget build(BuildContext context) {
    final user = state.currentUser!;
    return Scaffold(
      appBar: AppBar(title: const Text('Profile', style: TextStyle(fontWeight: FontWeight.w800))),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(gradient: EtchGradients.sunsetSoft, borderRadius: BorderRadius.circular(24)),
            child: Row(children: [
              CircleAvatar(radius: 34, backgroundColor: Colors.white, child: Text(user.initials, style: const TextStyle(color: EtchColors.blueDeep, fontWeight: FontWeight.w900, fontSize: 22))),
              const SizedBox(width: 16),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(user.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: EtchColors.ink)),
                const SizedBox(height: 4),
                Text('${user.roleLabel}${user.email.isNotEmpty ? ' · ${user.email}' : ''}', style: const TextStyle(color: Color(0xFF3D4654))),
              ])),
            ]),
          ),
          const SizedBox(height: 20),
          _tile(Icons.badge_outlined, 'Role', user.roleLabel),
          _tile(Icons.phone_outlined, 'Phone', user.phone.isEmpty ? 'Not set' : user.phone),
          _tile(Icons.mail_outline_rounded, 'Email', user.email),
          if (user.school != null && user.school!.isNotEmpty) _tile(Icons.account_balance_outlined, 'School', user.school!),
          if (user.level != null && user.level!.isNotEmpty) _tile(Icons.stairs_outlined, 'Level', user.level!),
          if (user.interests.isNotEmpty) _tile(Icons.interests_outlined, 'Interests', user.interests.join(', ')),
          if (user.subjects.isNotEmpty) _tile(Icons.menu_book_outlined, 'Subjects', user.subjects.join(', ')),
          if (user.qualification != null && user.qualification!.isNotEmpty) _tile(Icons.workspace_premium_outlined, 'Qualification', user.qualification!),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () {
              state.logout();
            },
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Log out'),
            style: OutlinedButton.styleFrom(foregroundColor: Colors.red.shade700, side: BorderSide(color: Colors.red.shade200), padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
          ),
          const SizedBox(height: 20),
          const Text('Logo slot', style: TextStyle(fontWeight: FontWeight.w800, color: EtchColors.ink)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: EtchColors.line)),
            child: const Row(children: [
              EtchLogoMark(size: 40),
              SizedBox(width: 12),
              Expanded(child: Text('Placeholder logo is in use. Upload your logo file and I\'ll wire it into the app (splash, auth, and app icon).', style: TextStyle(color: EtchColors.muted, height: 1.5))),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _tile(IconData icon, String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: EtchColors.line)),
      child: Row(children: [
        Icon(icon, color: EtchColors.blueDeep),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: const TextStyle(fontSize: 12, color: EtchColors.muted, fontWeight: FontWeight.w600)),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(color: EtchColors.ink, fontWeight: FontWeight.w600)),
        ])),
      ]),
    );
  }
}

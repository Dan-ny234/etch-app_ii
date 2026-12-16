import 'package:flutter/material.dart';
import '../theme.dart';
import '../state.dart';
import '../widgets/common.dart';
import 'home_screen.dart';
import 'explore_screen.dart';
import 'saved_screen.dart';
import 'profile_screen.dart';
import '../models/models.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final state = AppState();
  int index = 0;

  @override
  void dispose() {
    state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(state: state, onExplore: () => setState(() => index = 1)),
      ExploreScreen(state: state),
      SavedScreen(state: state),
      ProfileScreen(state: state),
    ];
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                _TopBar(
                  current: index,
                  onNav: (i) => setState(() => index = i),
                  role: state.role,
                  onRoleChanged: state.setRole,
                ),
                Expanded(
                  child: IndexedStack(index: index, children: pages),
                ),
              ],
            ),
          ),
          bottomNavigationBar: MediaQuery.sizeOf(context).width < 900
              ? NavigationBar(
                  selectedIndex: index,
                  onDestinationSelected: (i) => setState(() => index = i),
                  backgroundColor: Colors.white,
                  indicatorColor: EtchColors.tealSoft,
                  destinations: const [
                    NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'Home'),
                    NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore_rounded), label: 'Explore'),
                    NavigationDestination(icon: Icon(Icons.bookmark_border_rounded), selectedIcon: Icon(Icons.bookmark_rounded), label: 'Saved'),
                    NavigationDestination(icon: Icon(Icons.person_outline_rounded), selectedIcon: Icon(Icons.person_rounded), label: 'Profile'),
                  ],
                )
              : null,
        );
      },
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.current, required this.onNav, required this.role, required this.onRoleChanged});
  final int current;
  final ValueChanged<int> onNav;
  final UserRole role;
  final ValueChanged<UserRole> onRoleChanged;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: wide ? 40 : 20, vertical: 14),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: EtchColors.line)),
      ),
      child: Row(
        children: [
          const EtchLogo(),
          if (wide) ...[
            const SizedBox(width: 36),
            _NavItem(label: 'Home', active: current == 0, onTap: () => onNav(0)),
            _NavItem(label: 'Explore', active: current == 1, onTap: () => onNav(1)),
            _NavItem(label: 'Saved', active: current == 2, onTap: () => onNav(2)),
            _NavItem(label: 'Profile', active: current == 3, onTap: () => onNav(3)),
          ],
          const Spacer(),
          if (wide) ...[
            _RoleSwitch(role: role, onChanged: onRoleChanged),
            const SizedBox(width: 14),
            PrimaryButton(
              label: role == UserRole.student ? 'Find a tutor' : 'Create tutorial',
              onPressed: () => onNav(role == UserRole.student ? 1 : 3),
              icon: role == UserRole.student ? Icons.arrow_forward_rounded : Icons.add_rounded,
            ),
          ] else ...[
            _RoleSwitch(role: role, onChanged: onRoleChanged, compact: true),
          ],
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.label, required this.active, required this.onTap});
  final String label;
  final bool active;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          foregroundColor: active ? EtchColors.ink : EtchColors.muted,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        ),
        child: Text(label, style: TextStyle(fontWeight: active ? FontWeight.w800 : FontWeight.w600)),
      ),
    );
  }
}

class _RoleSwitch extends StatelessWidget {
  const _RoleSwitch({required this.role, required this.onChanged, this.compact = false});
  final UserRole role;
  final ValueChanged<UserRole> onChanged;
  final bool compact;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: EtchColors.bg, borderRadius: BorderRadius.circular(12), border: Border.all(color: EtchColors.line)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _chip('Student', role == UserRole.student, () => onChanged(UserRole.student)),
          _chip('Tutor', role == UserRole.tutor, () => onChanged(UserRole.tutor)),
        ],
      ),
    );
  }

  Widget _chip(String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(horizontal: compact ? 10 : 14, vertical: 9),
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
          boxShadow: active ? [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8, offset: const Offset(0, 2))] : null,
        ),
        child: Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: active ? EtchColors.ink : EtchColors.muted)),
      ),
    );
  }
}

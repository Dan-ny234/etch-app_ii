import 'package:flutter/material.dart';
import '../theme.dart';
import '../state.dart';
import '../models/models.dart';
import '../data/sample_data.dart';
import '../widgets/common.dart';
import 'tutorial_detail_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 980;
    final isStudent = state.role == UserRole.student;
    return ListView(
      padding: EdgeInsets.fromLTRB(wide ? 56 : 24, 28, wide ? 56 : 24, 40),
      children: [
        Row(
          children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(isStudent ? 'Your profile' : 'Tutor dashboard', style: Theme.of(context).textTheme.displayMedium),
                const SizedBox(height: 8),
                Text(isStudent ? 'Manage your learning journey and bookings.' : 'Manage your tutorials and connect with students.', style: Theme.of(context).textTheme.bodyLarge),
              ]),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: EtchColors.line)),
          child: Wrap(
            spacing: 20,
            runSpacing: 16,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Avatar(name: isStudent ? 'Alex Student' : 'Amara Nwosu', size: 72),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(isStudent ? 'Alex Student' : 'Amara Nwosu', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: EtchColors.ink)),
                const SizedBox(height: 4),
                Text(isStudent ? 'Curious learner · Joined 2026' : 'Product designer & UI mentor · Lagos', style: const TextStyle(color: EtchColors.muted)),
                const SizedBox(height: 10),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  Pill(label: isStudent ? 'Student account' : 'Tutor account'),
                  if (!isStudent) const Pill(label: 'Verified tutor', icon: Icons.verified_rounded),
                ]),
              ]),
              const SizedBox(width: 12),
              GhostButton(label: 'Edit profile', onPressed: () => _snack(context, 'Profile editing is a demo action in this prototype.'), icon: Icons.edit_outlined),
            ],
          ),
        ),
        const SizedBox(height: 24),
        if (isStudent) _studentView(context) else _tutorView(context),
      ],
    );
  }

  Widget _studentView(BuildContext context) {
    final enrolled = state.enrolled.map((id) => state.tutorialById(id)).toList();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _metrics([
        ('Enrolled', '${state.enrolled.length}'),
        ('Saved', '${state.saved.length}'),
        ('Sessions', '${state.bookings.length}'),
        ('Hours learned', '6'),
      ]),
      const SizedBox(height: 28),
      _sectionTitle('Upcoming sessions'),
      const SizedBox(height: 12),
      if (state.bookings.isEmpty)
        _empty('No sessions booked yet', 'Book a session from any tutorial to see it here.')
      else
        ...state.bookings.map((b) => Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: EtchColors.line)),
          child: Row(children: [
            Container(width: 44, height: 44, decoration: BoxDecoration(color: EtchColors.tealSoft, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.calendar_month_outlined, color: EtchColors.tealDeep)),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(b.tutorialTitle, style: const TextStyle(fontWeight: FontWeight.w800, color: EtchColors.ink)),
              const SizedBox(height: 4),
              Text('${b.tutorName} · ${b.dateLabel}', style: const TextStyle(color: EtchColors.muted, fontSize: 13)),
            ])),
            Pill(label: b.status),
          ]),
        )),
      const SizedBox(height: 20),
      _sectionTitle('Continue learning'),
      const SizedBox(height: 12),
      if (enrolled.isEmpty)
        _empty('No enrolled tutorials', 'Explore tutorials and enroll to start learning.')
      else
        ...enrolled.map((t) => _tutorialRow(context, t)),
    ]);
  }

  Widget _tutorView(BuildContext context) {
    final mine = SampleData.tutorials.where((t) => t.tutorId == 't1').toList();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _metrics(const [
        ('Students', '1,280'),
        ('Tutorials', '12'),
        ('Rating', '4.9'),
        ('Earnings', '\$2,450'),
      ]),
      const SizedBox(height: 28),
      Row(children: [
        Expanded(child: _sectionTitle('Your tutorials')),
        PrimaryButton(label: 'New tutorial', icon: Icons.add_rounded, onPressed: () => _showCreate(context)),
      ]),
      const SizedBox(height: 12),
      ...mine.map((t) => _tutorialRow(context, t, showStudents: true)),
      const SizedBox(height: 20),
      _sectionTitle('Student messages'),
      const SizedBox(height: 12),
      _empty('Inbox is clear', 'When students message you, conversations will appear here.'),
    ]);
  }

  Widget _metrics(List<(String, String)> items) {
    return LayoutBuilder(builder: (context, c) {
      final cross = c.maxWidth >= 800 ? 4 : 2;
      return GridView.count(
        crossAxisCount: cross,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        childAspectRatio: 1.8,
        children: items.map((m) => Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: EtchColors.line)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(m.$2, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: EtchColors.ink)),
            const SizedBox(height: 4),
            Text(m.$1, style: const TextStyle(color: EtchColors.muted, fontWeight: FontWeight.w500)),
          ]),
        )).toList(),
      );
    });
  }

  Widget _sectionTitle(String title) => Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: EtchColors.ink));

  Widget _empty(String title, String body) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: EtchColors.line)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w800, color: EtchColors.ink)),
        const SizedBox(height: 6),
        Text(body, style: const TextStyle(color: EtchColors.muted)),
      ]),
    );
  }

  Widget _tutorialRow(BuildContext context, Tutorial t, {bool showStudents = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => TutorialDetailScreen(state: state, tutorialId: t.id))),
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: EtchColors.line)),
          child: Row(children: [
            SizedBox(width: 110, child: TutorialCover(tutorial: t, height: 78, radius: 14)),
            const SizedBox(width: 16),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(t.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800, color: EtchColors.ink)),
              const SizedBox(height: 4),
              Text(showStudents ? '${t.students} students · ${t.rating} rating' : 'By ${t.tutorName} · ${t.duration}', style: const TextStyle(color: EtchColors.muted, fontSize: 12)),
            ])),
            const SizedBox(width: 12),
            const Icon(Icons.chevron_right_rounded, color: EtchColors.muted),
          ]),
        ),
      ),
    );
  }

  void _showCreate(BuildContext context) {
    final title = TextEditingController();
    final subject = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.fromLTRB(24, 20, 24, 24 + MediaQuery.of(context).viewInsets.bottom),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Center(child: Container(width: 44, height: 5, decoration: BoxDecoration(color: EtchColors.line, borderRadius: BorderRadius.circular(99)))),
            const SizedBox(height: 20),
            const Text('Create a tutorial', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: EtchColors.ink)),
            const SizedBox(height: 6),
            const Text('Share your knowledge with students on Etch.', style: TextStyle(color: EtchColors.muted)),
            const SizedBox(height: 20),
            TextField(controller: title, decoration: _input('Tutorial title')),
            const SizedBox(height: 12),
            TextField(controller: subject, decoration: _input('Subject or category')),
            const SizedBox(height: 18),
            PrimaryButton(
              label: 'Create draft',
              icon: Icons.arrow_forward_rounded,
              expand: true,
              onPressed: () {
                Navigator.pop(context);
                _snack(context, title.text.trim().isEmpty ? 'Tutorial draft created (demo).' : 'Draft "${title.text.trim()}" created (demo).');
              },
            ),
          ]),
        );
      },
    );
  }

  InputDecoration _input(String hint) => InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: EtchColors.bg,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: EtchColors.line)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: EtchColors.line)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: EtchColors.tealDeep, width: 1.4)),
      );

  void _snack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg), behavior: SnackBarBehavior.floating));
  }
}

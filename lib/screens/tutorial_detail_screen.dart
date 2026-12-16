import 'package:flutter/material.dart';
import '../theme.dart';
import '../state.dart';
import '../models/models.dart';
import '../widgets/common.dart';
import 'tutor_detail_screen.dart';

class TutorialDetailScreen extends StatelessWidget {
  const TutorialDetailScreen({super.key, required this.state, required this.tutorialId});
  final AppState state;
  final String tutorialId;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        final t = state.tutorialById(tutorialId);
        final tutor = state.tutorById(t.tutorId);
        final wide = MediaQuery.sizeOf(context).width >= 980;
        return Scaffold(
          backgroundColor: EtchColors.bg,
          appBar: AppBar(
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.transparent,
            title: const Text('Tutorial details', style: TextStyle(fontWeight: FontWeight.w700)),
            actions: [
              IconButton(
                onPressed: () => state.toggleSaved(t.id),
                icon: Icon(state.isSaved(t.id) ? Icons.bookmark_rounded : Icons.bookmark_border_rounded),
              ),
              const SizedBox(width: 8),
            ],
          ),
          body: ListView(
            padding: EdgeInsets.fromLTRB(wide ? 56 : 20, 24, wide ? 56 : 20, 40),
            children: [
              wide
                  ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Expanded(flex: 7, child: _Main(state: state, t: t, tutor: tutor)),
                      const SizedBox(width: 28),
                      Expanded(flex: 4, child: _SideCard(state: state, t: t, tutor: tutor)),
                    ])
                  : Column(children: [
                      _Main(state: state, t: t, tutor: tutor),
                      const SizedBox(height: 20),
                      _SideCard(state: state, t: t, tutor: tutor),
                    ]),
            ],
          ),
        );
      },
    );
  }
}

class _Main extends StatelessWidget {
  const _Main({required this.state, required this.t, required this.tutor});
  final AppState state;
  final Tutorial t;
  final Tutor tutor;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      TutorialCover(tutorial: t, height: 300, radius: 28),
      const SizedBox(height: 24),
      Wrap(spacing: 10, runSpacing: 10, children: [
        Pill(label: t.category),
        Pill(label: t.level),
        Pill(label: t.duration, icon: Icons.schedule_outlined),
      ]),
      const SizedBox(height: 18),
      Text(t.title, style: Theme.of(context).textTheme.displayMedium),
      const SizedBox(height: 14),
      Wrap(spacing: 18, runSpacing: 10, crossAxisAlignment: WrapCrossAlignment.center, children: [
        RatingRow(rating: t.rating, count: t.students),
        InfoChip(icon: Icons.play_lesson_outlined, label: '${t.lessons} lessons'),
        InfoChip(icon: Icons.people_outline_rounded, label: '${t.students} students enrolled'),
      ]),
      const SizedBox(height: 24),
      Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: EtchColors.line)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('About this tutorial', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: EtchColors.ink)),
          const SizedBox(height: 12),
          Text(t.description, style: const TextStyle(color: EtchColors.muted, height: 1.8, fontSize: 15)),
          const SizedBox(height: 20),
          const Text('What you\'ll learn', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: EtchColors.ink)),
          const SizedBox(height: 12),
          ...[
            'Clear, practical explanations you can apply right away',
            'Step-by-step guidance from ${t.tutorName}',
            'Real examples and exercises to build confidence',
            'A supportive learning pace designed for ${t.level.toLowerCase()} learners',
          ].map((e) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Padding(padding: EdgeInsets.only(top: 2), child: Icon(Icons.check_circle_rounded, size: 18, color: EtchColors.tealDeep)),
              const SizedBox(width: 10),
              Expanded(child: Text(e, style: const TextStyle(color: EtchColors.muted, height: 1.6))),
            ]),
          )),
        ]),
      ),
      const SizedBox(height: 20),
      Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: EtchColors.line)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Your tutor', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: EtchColors.ink)),
          const SizedBox(height: 16),
          InkWell(
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => TutorDetailScreen(state: state, tutorId: tutor.id))),
            borderRadius: BorderRadius.circular(16),
            child: Row(children: [
              Avatar(name: tutor.name, size: 56),
              const SizedBox(width: 14),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tutor.name, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: EtchColors.ink)),
                const SizedBox(height: 2),
                Text(tutor.headline, style: const TextStyle(color: EtchColors.muted, fontSize: 13)),
              ])),
              const Icon(Icons.arrow_forward_rounded, color: EtchColors.muted),
            ]),
          ),
          const SizedBox(height: 14),
          Text(tutor.bio, style: const TextStyle(color: EtchColors.muted, height: 1.7)),
        ]),
      ),
    ]);
  }
}

class _SideCard extends StatelessWidget {
  const _SideCard({required this.state, required this.t, required this.tutor});
  final AppState state;
  final Tutorial t;
  final Tutor tutor;

  @override
  Widget build(BuildContext context) {
    final enrolled = state.isEnrolled(t.id);
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: EtchColors.line)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(t.price == 0 ? 'Free' : '\$${t.price}', style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w800, color: EtchColors.ink)),
        const SizedBox(height: 4),
        Text(t.price == 0 ? 'Start learning at no cost' : 'One-time tutorial access', style: const TextStyle(color: EtchColors.muted)),
        const SizedBox(height: 20),
        PrimaryButton(
          label: enrolled ? 'Enrolled — go to lessons' : (t.price == 0 ? 'Enroll for free' : 'Enroll now'),
          icon: enrolled ? Icons.check_circle_outline_rounded : Icons.arrow_forward_rounded,
          expand: true,
          onPressed: () {
            if (!enrolled) {
              state.enroll(t.id);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('You\'re enrolled in "${t.title}"'), behavior: SnackBarBehavior.floating));
            } else {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Lessons view coming soon in this demo.'), behavior: SnackBarBehavior.floating));
            }
          },
        ),
        const SizedBox(height: 10),
        GhostButton(
          label: 'Book a session with tutor',
          icon: Icons.calendar_month_outlined,
          expand: true,
          onPressed: () => _bookSession(context, state, t, tutor),
        ),
        const SizedBox(height: 20),
        const Divider(),
        const SizedBox(height: 16),
        _row(Icons.play_lesson_outlined, '${t.lessons} lessons'),
        _row(Icons.schedule_outlined, t.duration),
        _row(Icons.bar_chart_rounded, '${t.level} level'),
        _row(Icons.all_inclusive_rounded, 'Learn at your own pace'),
        _row(Icons.chat_bubble_outline_rounded, 'Tutor support'),
        const SizedBox(height: 16),
        Wrap(spacing: 8, runSpacing: 8, children: t.tags.map((tag) => Pill(label: tag)).toList()),
      ]),
    );
  }

  Widget _row(IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(children: [Icon(icon, size: 18, color: EtchColors.tealDeep), const SizedBox(width: 12), Text(label, style: const TextStyle(color: EtchColors.ink, fontWeight: FontWeight.w500))]),
    );
  }

  void _bookSession(BuildContext context, AppState state, Tutorial t, Tutor tutor) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (context) {
        int selected = 0;
        final slots = ['Tomorrow, 2:00 PM', 'Thu, 10:00 AM', 'Fri, 4:30 PM', 'Sat, 11:00 AM'];
        return StatefulBuilder(builder: (context, setSheet) {
          return Padding(
            padding: EdgeInsets.fromLTRB(24, 20, 24, 24 + MediaQuery.of(context).viewInsets.bottom),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Center(child: Container(width: 44, height: 5, decoration: BoxDecoration(color: EtchColors.line, borderRadius: BorderRadius.circular(99)))),
              const SizedBox(height: 20),
              const Text('Book a session', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: EtchColors.ink)),
              const SizedBox(height: 6),
              Text('Choose a time with ${tutor.name}', style: const TextStyle(color: EtchColors.muted)),
              const SizedBox(height: 20),
              ...List.generate(slots.length, (i) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: InkWell(
                  onTap: () => setSheet(() => selected = i),
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: selected == i ? EtchColors.tealSoft : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: selected == i ? EtchColors.tealDeep : EtchColors.line),
                    ),
                    child: Row(children: [
                      Icon(Icons.calendar_month_outlined, color: selected == i ? EtchColors.tealDeep : EtchColors.muted),
                      const SizedBox(width: 12),
                      Text(slots[i], style: TextStyle(fontWeight: FontWeight.w700, color: selected == i ? EtchColors.tealDeep : EtchColors.ink)),
                      const Spacer(),
                      if (selected == i) const Icon(Icons.check_circle_rounded, color: EtchColors.tealDeep),
                    ]),
                  ),
                ),
              )),
              const SizedBox(height: 10),
              PrimaryButton(
                label: 'Confirm booking',
                icon: Icons.check_rounded,
                expand: true,
                onPressed: () {
                  state.addBooking(Booking(id: 'b${DateTime.now().millisecondsSinceEpoch}', tutorialId: t.id, tutorialTitle: t.title, tutorName: tutor.name, dateLabel: slots[selected], status: 'Confirmed'));
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Session booked with ${tutor.name} for ${slots[selected]}'), behavior: SnackBarBehavior.floating));
                },
              ),
            ]),
          );
        });
      },
    );
  }
}

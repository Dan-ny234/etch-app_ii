import 'package:flutter/material.dart';
import '../theme.dart';
import '../state.dart';
import '../widgets/common.dart';
import 'tutorial_detail_screen.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key, required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 980;
    final savedAll = state.saved.map((id) => state.tutorialById(id)).toList();
    final enrolledAll = state.enrolled.map((id) => state.tutorialById(id)).toList();
    return ListView(
      padding: EdgeInsets.fromLTRB(wide ? 56 : 24, 28, wide ? 56 : 24, 40),
      children: [
        Text('Your learning', style: Theme.of(context).textTheme.displayMedium),
        const SizedBox(height: 8),
        Text('Tutorials you\'ve saved and enrolled in, all in one place.', style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: 28),
        Text('Enrolled', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 26)),
        const SizedBox(height: 14),
        if (enrolledAll.isEmpty)
          _empty('No enrollments yet', 'When you enroll in a tutorial, it will show up here.')
        else
          ...enrolledAll.map((t) => _row(context, t, enrolled: true)),
        const SizedBox(height: 28),
        Text('Saved', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 26)),
        const SizedBox(height: 14),
        if (savedAll.isEmpty)
          _empty('Nothing saved yet', 'Save tutorials you want to come back to.')
        else
          ...savedAll.map((t) => _row(context, t, enrolled: false)),
      ],
    );
  }

  Widget _empty(String title, String body) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: EtchColors.line)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w800, color: EtchColors.ink)),
        const SizedBox(height: 6),
        Text(body, style: const TextStyle(color: EtchColors.muted)),
      ]),
    );
  }

  Widget _row(BuildContext context, dynamic t, {required bool enrolled}) {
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
              Text('By ${t.tutorName} · ${t.duration}', style: const TextStyle(color: EtchColors.muted, fontSize: 12)),
            ])),
            const SizedBox(width: 12),
            IconButton(
              onPressed: () => enrolled ? null : state.toggleSaved(t.id),
              icon: Icon(enrolled ? Icons.play_circle_outline_rounded : Icons.bookmark_rounded, color: enrolled ? EtchColors.tealDeep : EtchColors.ink),
            ),
          ]),
        ),
      ),
    );
  }
}

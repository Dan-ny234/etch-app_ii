import 'package:flutter/material.dart';
import '../theme.dart';
import '../state.dart';
import '../data/sample_data.dart';
import '../widgets/common.dart';
import 'tutorial_detail_screen.dart';

class TutorDetailScreen extends StatelessWidget {
  const TutorDetailScreen({super.key, required this.state, required this.tutorId});
  final AppState state;
  final String tutorId;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        final tutor = state.tutorById(tutorId);
        final tutorials = SampleData.tutorials.where((t) => t.tutorId == tutor.id).toList();
        final wide = MediaQuery.sizeOf(context).width >= 980;
        return Scaffold(
          backgroundColor: EtchColors.bg,
          appBar: AppBar(backgroundColor: Colors.white, surfaceTintColor: Colors.transparent, title: const Text('Tutor profile', style: TextStyle(fontWeight: FontWeight.w700))),
          body: ListView(
            padding: EdgeInsets.fromLTRB(wide ? 56 : 20, 24, wide ? 56 : 20, 40),
            children: [
              Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(28), border: Border.all(color: EtchColors.line)),
                child: Wrap(
                  spacing: 28,
                  runSpacing: 24,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Avatar(name: tutor.name, size: 88),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 620),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Wrap(spacing: 10, runSpacing: 10, crossAxisAlignment: WrapCrossAlignment.center, children: [
                          Text(tutor.name, style: Theme.of(context).textTheme.headlineMedium),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(color: tutor.available ? EtchColors.green.withValues(alpha: 0.12) : EtchColors.line.withValues(alpha: 0.6), borderRadius: BorderRadius.circular(999)),
                            child: Text(tutor.available ? 'Available for sessions' : 'Currently booked', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: tutor.available ? const Color(0xFF4E8A61) : EtchColors.muted)),
                          ),
                        ]),
                        const SizedBox(height: 6),
                        Text(tutor.headline, style: const TextStyle(color: EtchColors.muted, fontSize: 16)),
                        const SizedBox(height: 14),
                        Text(tutor.bio, style: const TextStyle(color: EtchColors.muted, height: 1.7)),
                        const SizedBox(height: 16),
                        Wrap(spacing: 8, runSpacing: 8, children: tutor.specialties.map((s) => Pill(label: s)).toList()),
                      ]),
                    ),
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      _stat('Rating', tutor.rating.toStringAsFixed(1)),
                      _stat('Students', '${tutor.students}'),
                      _stat('Tutorials', '${tutor.tutorials}'),
                      _stat('Rate', '\$${tutor.hourlyRate}/hr'),
                      _stat('Location', tutor.location),
                    ]),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              Text('Tutorials by ${tutor.name.split(' ').first}', style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 16),
              if (tutorials.isEmpty)
                Container(
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: EtchColors.line)),
                  child: const Text('No tutorials published yet.', style: TextStyle(color: EtchColors.muted)),
                )
              else
                LayoutBuilder(builder: (context, c) {
                  final cross = c.maxWidth >= 1000 ? 3 : c.maxWidth >= 650 ? 2 : 1;
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: tutorials.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: cross, mainAxisSpacing: 20, crossAxisSpacing: 20, mainAxisExtent: 340),
                    itemBuilder: (context, i) {
                      final t = tutorials[i];
                      return InkWell(
                        onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => TutorialDetailScreen(state: state, tutorialId: t.id))),
                        borderRadius: BorderRadius.circular(24),
                        child: Container(
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: EtchColors.line)),
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Padding(padding: const EdgeInsets.all(10), child: TutorialCover(tutorial: t, height: 150)),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(18, 6, 18, 18),
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Text(t.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: EtchColors.ink, height: 1.3)),
                                const SizedBox(height: 10),
                                Row(children: [RatingRow(rating: t.rating), const Spacer(), Text(t.price == 0 ? 'Free' : '\$${t.price}', style: const TextStyle(fontWeight: FontWeight.w800, color: EtchColors.ink))]),
                              ]),
                            ),
                          ]),
                        ),
                      );
                    },
                  );
                }),
            ],
          ),
        );
      },
    );
  }

  Widget _stat(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        SizedBox(width: 74, child: Text(label, style: const TextStyle(color: EtchColors.muted, fontSize: 13))),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w800, color: EtchColors.ink)),
      ]),
    );
  }
}

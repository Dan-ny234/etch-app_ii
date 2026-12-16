import 'package:flutter/material.dart';
import '../theme.dart';
import '../state.dart';
import '../data/sample_data.dart';
import '../widgets/common.dart';
import 'tutorial_detail_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key, required this.state});
  final AppState state;
  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  late final TextEditingController _controller;
  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.state.query);
  }
  @override
  void dispose() { _controller.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 980;
    final cats = ['All', ...SampleData.categories.map((c) => c.name)];
    final items = widget.state.filteredTutorials;
    return ListView(
      padding: EdgeInsets.fromLTRB(wide ? 56 : 24, 28, wide ? 56 : 24, 40),
      children: [
        Text('Explore tutorials', style: Theme.of(context).textTheme.displayMedium),
        const SizedBox(height: 8),
        Text('Find the right lesson and tutor for your next step.', style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              width: wide ? 420 : double.infinity,
              child: TextField(
                controller: _controller,
                onChanged: widget.state.setQuery,
                decoration: InputDecoration(
                  hintText: 'Search tutorials, subjects, tutors...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: EtchColors.line)),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: EtchColors.line)),
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: EtchColors.tealDeep, width: 1.4)),
                ),
              ),
            ),
            Text('${items.length} results', style: const TextStyle(color: EtchColors.muted, fontWeight: FontWeight.w600)),
          ],
        ),
        const SizedBox(height: 18),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: cats.map((c) {
              final active = widget.state.selectedCategory == c;
              return Padding(
                padding: const EdgeInsets.only(right: 10),
                child: ChoiceChip(
                  label: Text(c),
                  selected: active,
                  onSelected: (_) => widget.state.setCategory(c),
                  selectedColor: EtchColors.ink,
                  labelStyle: TextStyle(color: active ? Colors.white : EtchColors.ink, fontWeight: FontWeight.w600),
                  backgroundColor: Colors.white,
                  side: BorderSide(color: active ? EtchColors.ink : EtchColors.line),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                  showCheckmark: false,
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 24),
        if (items.isEmpty)
          Container(
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: EtchColors.line)),
            child: const Column(children: [
              Icon(Icons.search_off_rounded, size: 44, color: EtchColors.muted),
              SizedBox(height: 12),
              Text('No tutorials match that search.', style: TextStyle(fontWeight: FontWeight.w700, color: EtchColors.ink)),
              SizedBox(height: 6),
              Text('Try a different keyword or category.', style: TextStyle(color: EtchColors.muted)),
            ]),
          )
        else
          LayoutBuilder(builder: (context, c) {
            final cross = c.maxWidth >= 1000 ? 3 : c.maxWidth >= 650 ? 2 : 1;
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: cross, mainAxisSpacing: 20, crossAxisSpacing: 20, mainAxisExtent: 390),
              itemBuilder: (context, i) {
                final t = items[i];
                return InkWell(
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => TutorialDetailScreen(state: widget.state, tutorialId: t.id))),
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: EtchColors.line)),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Stack(children: [
                          TutorialCover(tutorial: t, height: 180),
                          Positioned(right: 12, top: 12, child: GestureDetector(
                            onTap: () => widget.state.toggleSaved(t.id),
                            child: Container(width: 36, height: 36, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                              child: Icon(widget.state.isSaved(t.id) ? Icons.bookmark_rounded : Icons.bookmark_border_rounded, size: 18, color: EtchColors.ink)),
                          )),
                        ]),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(18, 6, 18, 18),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Row(children: [Pill(label: t.level), const Spacer(), RatingRow(rating: t.rating, count: t.students)]),
                          const SizedBox(height: 12),
                          Text(t.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: EtchColors.ink, height: 1.25)),
                          const SizedBox(height: 10),
                          Text('By ${t.tutorName}', style: const TextStyle(color: EtchColors.muted, fontSize: 13, fontWeight: FontWeight.w500)),
                          const SizedBox(height: 16),
                          Row(children: [
                            InfoChip(icon: Icons.play_lesson_outlined, label: '${t.lessons} lessons'),
                            const SizedBox(width: 14),
                            InfoChip(icon: Icons.schedule_outlined, label: t.duration),
                            const Spacer(),
                            Text(t.price == 0 ? 'Free' : '\$${t.price}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: EtchColors.ink)),
                          ]),
                        ]),
                      ),
                    ]),
                  ),
                );
              },
            );
          }),
      ],
    );
  }
}

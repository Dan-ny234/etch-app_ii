import 'package:flutter/material.dart';
import '../theme.dart';
import '../state.dart';
import '../data/sample_data.dart';
import '../models/models.dart';
import '../widgets/common.dart';
import 'tutorial_detail_screen.dart';
import 'tutor_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.state, required this.onExplore});
  final AppState state;
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        _Hero(state: state, onExplore: onExplore),
        const _StatsBand(),
        _CategorySection(state: state, onExplore: onExplore),
        _FeaturedSection(state: state),
        const _HowItWorks(),
        _TutorsSection(state: state),
        const _TestimonialsSection(),
        _CtaBand(onExplore: onExplore),
        const _Footer(),
      ],
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.state, required this.onExplore});
  final AppState state;
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 980;
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: EtchColors.line)),
      ),
      padding: EdgeInsets.fromLTRB(wide ? 56 : 24, wide ? 44 : 28, wide ? 56 : 24, wide ? 44 : 28),
      child: wide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 6, child: _HeroCopy(state: state, onExplore: onExplore)),
                const SizedBox(width: 36),
                const Expanded(flex: 5, child: _HeroVisual()),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _HeroCopy(state: state, onExplore: onExplore),
                const SizedBox(height: 28),
                const _HeroVisual(),
              ],
            ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({required this.state, required this.onExplore});
  final AppState state;
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final isStudent = state.role == UserRole.student;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Pill(label: 'The learning platform for everyone', icon: Icons.auto_awesome),
        const SizedBox(height: 22),
        Text(
          isStudent ? 'Learn something\nnew, beautifully.' : 'Share what you know.\nTeach with impact.',
          style: Theme.of(context).textTheme.displayLarge,
        ),
        const SizedBox(height: 18),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            isStudent
                ? 'Etch connects curious students with skilled tutors for practical, personal tutorials. Find the right guide, learn at your pace, and grow with confidence.'
                : 'Etch gives tutors a simple place to create tutorials, reach motivated students, and build a teaching practice that matters.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 17),
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            PrimaryButton(
              label: isStudent ? 'Explore tutorials' : 'Start teaching',
              icon: Icons.arrow_forward_rounded,
              onPressed: onExplore,
            ),
            GhostButton(
              label: isStudent ? 'Become a tutor' : 'Browse students',
              icon: Icons.swap_horiz_rounded,
              onPressed: () {
                state.setRole(isStudent ? UserRole.tutor : UserRole.student);
              },
            ),
          ],
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 18,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            _AvatarStack(),
            const Text('Loved by 10,000+ learners & tutors', style: TextStyle(color: EtchColors.muted, fontWeight: FontWeight.w600, fontSize: 13)),
          ],
        ),
      ],
    );
  }
}

class _AvatarStack extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const names = ['Amara N', 'Daniel O', 'Sofia M', 'James A'];
    return SizedBox(
      width: 128,
      height: 38,
      child: Stack(
        children: List.generate(names.length, (i) {
          return Positioned(
            left: i * 26.0,
            child: Container(
              decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
              child: Avatar(name: names[i], size: 34),
            ),
          );
        }),
      ),
    );
  }
}

class _HeroVisual extends StatelessWidget {
  const _HeroVisual();

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.15,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          gradient: const LinearGradient(
            colors: [Color(0xFF9BC0C7), Color(0xFFD7E8EA)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(right: -30, top: -20, child: _circle(180, Colors.white.withValues(alpha: 0.28))),
            Positioned(left: -10, bottom: 30, child: _circle(120, Colors.white.withValues(alpha: 0.22))),
            Positioned(
              left: 28, right: 28, top: 28, bottom: 28,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.7)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Avatar(name: 'Daniel Okafor', size: 40),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Flutter from scratch', style: TextStyle(fontWeight: FontWeight.w800, color: EtchColors.ink)),
                                SizedBox(height: 2),
                                Text('with Daniel Okafor', style: TextStyle(fontSize: 12, color: EtchColors.muted)),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(color: EtchColors.green.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(999)),
                            child: const Text('Live', style: TextStyle(color: Color(0xFF4E8A61), fontWeight: FontWeight.w800, fontSize: 11)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(color: EtchColors.dark, borderRadius: BorderRadius.circular(18)),
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(children: [
                                _windowDot(const Color(0xFFFF7A6A)),
                                _windowDot(const Color(0xFFF2C76E)),
                                _windowDot(const Color(0xFF7FD39A)),
                                const Spacer(),
                                const Text('lesson_01.dart', style: TextStyle(color: Colors.white54, fontSize: 11)),
                              ]),
                              const SizedBox(height: 18),
                              _codeLine('class', ' EtchApp ', 'extends StatelessWidget {', const Color(0xFF9CD7E0)),
                              const SizedBox(height: 8),
                              _codeLine('  Widget', ' build', '(context) {', const Color(0xFFF2D08A)),
                              const SizedBox(height: 8),
                              const Text('    return LearnBeautifully();', style: TextStyle(color: Color(0xFFB9F0C8), fontFamily: 'monospace', fontSize: 12, height: 1.5)),
                              const SizedBox(height: 8),
                              _codeLine('  }', '', '', const Color(0xFF9CD7E0)),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
                                child: const Text('12 students in session', style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w600)),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          const Icon(Icons.schedule_rounded, size: 16, color: EtchColors.muted),
                          const SizedBox(width: 6),
                          const Text('Next lesson in 15 min', style: TextStyle(color: EtchColors.muted, fontSize: 12, fontWeight: FontWeight.w600)),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                            decoration: BoxDecoration(color: EtchColors.ink, borderRadius: BorderRadius.circular(10)),
                            child: const Text('Join now', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              right: -10, bottom: 40,
              child: _FloatingCard(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    CircleAvatar(radius: 16, backgroundColor: EtchColors.tealSoft, child: Icon(Icons.star_rounded, color: EtchColors.tealDeep, size: 18)),
                    SizedBox(width: 10),
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('4.9 average rating', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12, color: EtchColors.ink)),
                      Text('from 2,400+ reviews', style: TextStyle(fontSize: 11, color: EtchColors.muted)),
                    ]),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _circle(double size, Color color) => Container(width: size, height: size, decoration: BoxDecoration(shape: BoxShape.circle, color: color));
  static Widget _windowDot(Color color) => Container(margin: const EdgeInsets.only(right: 6), width: 9, height: 9, decoration: BoxDecoration(color: color, shape: BoxShape.circle));
  static Widget _codeLine(String a, String b, String c, Color color) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontFamily: 'monospace', fontSize: 12, height: 1.5, color: Colors.white70),
        children: [
          TextSpan(text: a, style: TextStyle(color: color)),
          TextSpan(text: b, style: const TextStyle(color: Colors.white)),
          TextSpan(text: c, style: const TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}

class _FloatingCard extends StatelessWidget {
  const _FloatingCard({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 24, offset: const Offset(0, 10))],
        border: Border.all(color: EtchColors.line),
      ),
      child: child,
    );
  }
}

class _StatsBand extends StatelessWidget {
  const _StatsBand();
  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 800;
    final items = const [
      ('10k+', 'Active learners'),
      ('500+', 'Expert tutors'),
      ('1.2k', 'Tutorials'),
      ('4.9/5', 'Average rating'),
    ];
    return Container(
      color: EtchColors.dark,
      padding: EdgeInsets.symmetric(horizontal: wide ? 56 : 24, vertical: 28),
      child: Wrap(
        spacing: 24,
        runSpacing: 20,
        alignment: WrapAlignment.spaceBetween,
        children: items.map((e) => SizedBox(
          width: wide ? 180 : 140,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(e.$1, style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800, letterSpacing: -1)),
              const SizedBox(height: 4),
              Text(e.$2, style: TextStyle(color: Colors.white.withValues(alpha: 0.68), fontSize: 13, fontWeight: FontWeight.w500)),
            ],
          ),
        )).toList(),
      ),
    );
  }
}

class _CategorySection extends StatelessWidget {
  const _CategorySection({required this.state, required this.onExplore});
  final AppState state;
  final VoidCallback onExplore;

  IconData _icon(String key) {
    switch (key) {
      case 'design': return Icons.brush_outlined;
      case 'code': return Icons.code_rounded;
      case 'business': return Icons.trending_up_rounded;
      case 'math': return Icons.calculate_outlined;
      case 'language': return Icons.translate_rounded;
      case 'science': return Icons.science_outlined;
      default: return Icons.school_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 980;
    return Padding(
      padding: EdgeInsets.fromLTRB(wide ? 56 : 24, 56, wide ? 56 : 24, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeading(
            eyebrow: 'Browse by category',
            title: 'Find what sparks\nyour curiosity.',
            subtitle: 'From code to creativity, explore tutorials across subjects taught by people who truly know their craft.',
            action: TextButton.icon(onPressed: onExplore, icon: const Icon(Icons.arrow_forward_rounded, size: 18), label: const Text('All categories')),
          ),
          const SizedBox(height: 28),
          LayoutBuilder(builder: (context, c) {
            final cross = c.maxWidth >= 1000 ? 6 : c.maxWidth >= 700 ? 3 : 2;
            return GridView.count(
              crossAxisCount: cross,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: 1.05,
              children: SampleData.categories.map((cat) {
                return InkWell(
                  onTap: () { state.setCategory(cat.name); onExplore(); },
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: EtchColors.line),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 44, height: 44,
                          decoration: BoxDecoration(color: EtchColors.tealSoft, borderRadius: BorderRadius.circular(12)),
                          child: Icon(_icon(cat.icon), color: EtchColors.tealDeep),
                        ),
                        const Spacer(),
                        Text(cat.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: EtchColors.ink)),
                        const SizedBox(height: 4),
                        Text('${cat.count} tutorials', style: const TextStyle(fontSize: 12, color: EtchColors.muted)),
                      ],
                    ),
                  ),
                );
              }).toList(),
            );
          }),
        ],
      ),
    );
  }
}

class _FeaturedSection extends StatelessWidget {
  const _FeaturedSection({required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 980;
    final items = SampleData.tutorials.take(3).toList();
    return Padding(
      padding: EdgeInsets.fromLTRB(wide ? 56 : 24, 48, wide ? 56 : 24, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            eyebrow: 'Featured tutorials',
            title: 'Hand-picked lessons\nto get you started.',
            subtitle: 'Practical tutorials made by tutors who care about your progress.',
          ),
          const SizedBox(height: 28),
          LayoutBuilder(builder: (context, c) {
            final cross = c.maxWidth >= 1000 ? 3 : c.maxWidth >= 650 ? 2 : 1;
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: cross,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                mainAxisExtent: 390,
              ),
              itemBuilder: (context, i) => _TutorialCard(tutorial: items[i], state: state),
            );
          }),
        ],
      ),
    );
  }
}

class _TutorialCard extends StatelessWidget {
  const _TutorialCard({required this.tutorial, required this.state});
  final Tutorial tutorial;
  final AppState state;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => TutorialDetailScreen(state: state, tutorialId: tutorial.id))),
      borderRadius: BorderRadius.circular(24),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: EtchColors.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: Stack(
                children: [
                  TutorialCover(tutorial: tutorial, height: 180),
                  Positioned(
                    right: 12, top: 12,
                    child: GestureDetector(
                      onTap: () => state.toggleSaved(tutorial.id),
                      child: Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                        child: Icon(state.isSaved(tutorial.id) ? Icons.bookmark_rounded : Icons.bookmark_border_rounded, size: 18, color: EtchColors.ink),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 6, 18, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Pill(label: tutorial.level),
                      const Spacer(),
                      RatingRow(rating: tutorial.rating, count: tutorial.students),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(tutorial.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: EtchColors.ink, height: 1.25)),
                  const SizedBox(height: 10),
                  Text('By ${tutorial.tutorName}', style: const TextStyle(color: EtchColors.muted, fontSize: 13, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      InfoChip(icon: Icons.play_lesson_outlined, label: '${tutorial.lessons} lessons'),
                      const SizedBox(width: 14),
                      InfoChip(icon: Icons.schedule_outlined, label: tutorial.duration),
                      const Spacer(),
                      Text(tutorial.price == 0 ? 'Free' : '\$${tutorial.price}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: EtchColors.ink)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HowItWorks extends StatelessWidget {
  const _HowItWorks();
  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 980;
    final steps = const [
      ('01', Icons.search_rounded, 'Find your tutor', 'Browse by subject, level, or goal and discover tutors who fit the way you learn.'),
      ('02', Icons.calendar_month_outlined, 'Book a tutorial', 'Pick a tutorial or session time that works for you. No complicated setup.'),
      ('03', Icons.auto_graph_rounded, 'Learn and grow', 'Get practical guidance, build real skills, and track your progress as you go.'),
    ];
    return Container(
      margin: const EdgeInsets.only(top: 48),
      color: EtchColors.sand.withValues(alpha: 0.45),
      padding: EdgeInsets.fromLTRB(wide ? 56 : 24, 56, wide ? 56 : 24, 56),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            eyebrow: 'How it works',
            title: 'Learning, made simple.',
            subtitle: 'Etch removes the friction so you can focus on what matters: understanding, practicing, and improving.',
          ),
          const SizedBox(height: 30),
          LayoutBuilder(builder: (context, c) {
            final cross = c.maxWidth >= 900 ? 3 : 1;
            return GridView.count(
              crossAxisCount: cross,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 18,
              crossAxisSpacing: 18,
              childAspectRatio: cross == 1 ? 2.2 : 1.25,
              children: steps.map((s) => Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: EtchColors.line)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Container(width: 48, height: 48, decoration: BoxDecoration(color: EtchColors.tealSoft, borderRadius: BorderRadius.circular(14)), child: Icon(s.$2, color: EtchColors.tealDeep)),
                      const Spacer(),
                      Text(s.$1, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: EtchColors.tealDeep.withValues(alpha: 0.5))),
                    ]),
                    const Spacer(),
                    Text(s.$3, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: EtchColors.ink, height: 1.2)),
                    const SizedBox(height: 10),
                    Text(s.$4, style: const TextStyle(color: EtchColors.muted, height: 1.6)),
                  ],
                ),
              )).toList(),
            );
          }),
        ],
      ),
    );
  }
}

class _TutorsSection extends StatelessWidget {
  const _TutorsSection({required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 980;
    final tutors = SampleData.tutors.take(3).toList();
    return Padding(
      padding: EdgeInsets.fromLTRB(wide ? 56 : 24, 56, wide ? 56 : 24, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            eyebrow: 'Meet our tutors',
            title: 'Real people.\nReal expertise.',
            subtitle: 'Skilled, friendly tutors who know how to explain things clearly and help you make real progress.',
          ),
          const SizedBox(height: 28),
          LayoutBuilder(builder: (context, c) {
            final cross = c.maxWidth >= 1000 ? 3 : c.maxWidth >= 650 ? 2 : 1;
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: tutors.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: cross, mainAxisSpacing: 20, crossAxisSpacing: 20, mainAxisExtent: 300,
              ),
              itemBuilder: (context, i) {
                final t = tutors[i];
                return InkWell(
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => TutorDetailScreen(state: state, tutorId: t.id))),
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: EtchColors.line)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Avatar(name: t.name, size: 54),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: t.available ? EtchColors.green.withValues(alpha: 0.12) : EtchColors.line.withValues(alpha: 0.6),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(t.available ? 'Available' : 'Booked', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: t.available ? const Color(0xFF4E8A61) : EtchColors.muted)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        Text(t.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: EtchColors.ink)),
                        const SizedBox(height: 4),
                        Text(t.headline, style: const TextStyle(color: EtchColors.muted, fontSize: 13, height: 1.5)),
                        const Spacer(),
                        Wrap(spacing: 8, runSpacing: 8, children: t.specialties.map((s) => Pill(label: s)).toList()),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            RatingRow(rating: t.rating),
                            const SizedBox(width: 14),
                            InfoChip(icon: Icons.people_outline_rounded, label: '${t.students} students'),
                            const Spacer(),
                            Text('\$${t.hourlyRate}/hr', style: const TextStyle(fontWeight: FontWeight.w800, color: EtchColors.ink)),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }),
        ],
      ),
    );
  }
}

class _TestimonialsSection extends StatelessWidget {
  const _TestimonialsSection();
  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 980;
    return Padding(
      padding: EdgeInsets.fromLTRB(wide ? 56 : 24, 56, wide ? 56 : 24, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            eyebrow: 'What people say',
            title: 'A platform people\nactually love.',
          ),
          const SizedBox(height: 28),
          LayoutBuilder(builder: (context, c) {
            final cross = c.maxWidth >= 1000 ? 3 : 1;
            return GridView.count(
              crossAxisCount: cross,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 18,
              crossAxisSpacing: 18,
              childAspectRatio: cross == 1 ? 1.8 : 1.15,
              children: SampleData.testimonials.map((t) => Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: EtchColors.line)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.format_quote_rounded, color: EtchColors.teal, size: 34),
                    const SizedBox(height: 12),
                    Expanded(child: Text('"${t['quote']}"', style: const TextStyle(fontSize: 16, height: 1.7, color: EtchColors.ink))),
                    const SizedBox(height: 16),
                    Text(t['name']!, style: const TextStyle(fontWeight: FontWeight.w800, color: EtchColors.ink)),
                    const SizedBox(height: 2),
                    Text(t['role']!, style: const TextStyle(color: EtchColors.muted, fontSize: 12)),
                  ],
                ),
              )).toList(),
            );
          }),
        ],
      ),
    );
  }
}

class _CtaBand extends StatelessWidget {
  const _CtaBand({required this.onExplore});
  final VoidCallback onExplore;
  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 980;
    return Container(
      margin: EdgeInsets.fromLTRB(wide ? 56 : 24, 56, wide ? 56 : 24, 0),
      padding: EdgeInsets.symmetric(horizontal: wide ? 48 : 28, vertical: wide ? 44 : 34),
      decoration: BoxDecoration(
        color: EtchColors.dark,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Wrap(
        spacing: 24,
        runSpacing: 24,
        crossAxisAlignment: WrapCrossAlignment.center,
        alignment: WrapAlignment.spaceBetween,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ready to learn something new?', style: Theme.of(context).textTheme.displayMedium?.copyWith(color: Colors.white)),
                const SizedBox(height: 12),
                Text('Join Etch and connect with tutors who make learning clear, practical, and enjoyable.', style: TextStyle(color: Colors.white.withValues(alpha: 0.72), fontSize: 16, height: 1.7)),
              ],
            ),
          ),
          PrimaryButton(label: 'Get started free', icon: Icons.arrow_forward_rounded, onPressed: onExplore, invert: true),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();
  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 980;
    return Container(
      margin: const EdgeInsets.only(top: 56),
      color: EtchColors.dark,
      padding: EdgeInsets.fromLTRB(wide ? 56 : 24, 44, wide ? 56 : 24, 28),
      child: Column(
        children: [
          Wrap(
            spacing: 40,
            runSpacing: 28,
            alignment: WrapAlignment.spaceBetween,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 320),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const EtchLogo(light: true),
                    const SizedBox(height: 16),
                    Text('A warm place where students and tutors meet to learn, teach, and grow together.', style: TextStyle(color: Colors.white.withValues(alpha: 0.68), height: 1.7)),
                  ],
                ),
              ),
              _footerCol('Platform', ['Explore tutorials', 'Find a tutor', 'Become a tutor', 'How it works']),
              _footerCol('Company', ['About', 'Careers', 'Blog', 'Contact']),
              _footerCol('Legal', ['Privacy policy', 'Terms of use', 'Cookie settings']),
            ],
          ),
          const SizedBox(height: 34),
          Divider(color: Colors.white.withValues(alpha: 0.12)),
          const SizedBox(height: 18),
          Wrap(
            spacing: 16,
            runSpacing: 10,
            alignment: WrapAlignment.spaceBetween,
            children: [
              Text('© 2026 Etch. Made for curious minds.', style: TextStyle(color: Colors.white.withValues(alpha: 0.55), fontSize: 13)),
              Text('Students & tutors, together.', style: TextStyle(color: Colors.white.withValues(alpha: 0.55), fontSize: 13)),
            ],
          ),
        ],
      ),
    );
  }

  static Widget _footerCol(String title, List<String> items) {
    return SizedBox(
      width: 160,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
          const SizedBox(height: 14),
          ...items.map((e) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(e, style: TextStyle(color: Colors.white.withValues(alpha: 0.68), fontSize: 13)),
          )),
        ],
      ),
    );
  }
}

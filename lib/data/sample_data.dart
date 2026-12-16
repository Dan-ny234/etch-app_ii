import '../models/models.dart';

class SampleData {
  static const categories = <Category>[
    Category(name: 'Design', icon: 'design', count: 24),
    Category(name: 'Development', icon: 'code', count: 38),
    Category(name: 'Business', icon: 'business', count: 16),
    Category(name: 'Mathematics', icon: 'math', count: 12),
    Category(name: 'Languages', icon: 'language', count: 19),
    Category(name: 'Science', icon: 'science', count: 14),
  ];

  static const tutors = <Tutor>[
    Tutor(
      id: 't1',
      name: 'Amara Nwosu',
      headline: 'Product designer & UI mentor',
      bio:
          'I help students move from rough ideas to clear, usable interfaces. My sessions are practical, friendly, and focused on building real portfolio work.',
      specialties: ['UI Design', 'Figma', 'Portfolio'],
      rating: 4.9,
      students: 1280,
      tutorials: 12,
      hourlyRate: 25,
      location: 'Lagos',
      available: true,
    ),
    Tutor(
      id: 't2',
      name: 'Daniel Okafor',
      headline: 'Flutter developer & coding coach',
      bio:
          'From first app to confident builder. I teach Flutter with hands-on projects, clean explanations, and support that meets you where you are.',
      specialties: ['Flutter', 'Dart', 'Mobile Apps'],
      rating: 4.8,
      students: 940,
      tutorials: 9,
      hourlyRate: 30,
      location: 'Abuja',
      available: true,
    ),
    Tutor(
      id: 't3',
      name: 'Sofia Martins',
      headline: 'Data & maths tutor',
      bio:
          'I make tricky concepts feel simple. Whether you are preparing for exams or learning for work, we will build confidence step by step.',
      specialties: ['Statistics', 'Algebra', 'Data Basics'],
      rating: 5.0,
      students: 760,
      tutorials: 7,
      hourlyRate: 20,
      location: 'Online',
      available: false,
    ),
    Tutor(
      id: 't4',
      name: 'James Adeyemi',
      headline: 'Business strategy mentor',
      bio:
          'Learn how to plan, launch, and grow with clarity. I work with students and early founders on practical business skills.',
      specialties: ['Strategy', 'Marketing', 'Pitching'],
      rating: 4.7,
      students: 610,
      tutorials: 6,
      hourlyRate: 35,
      location: 'Nairobi',
      available: true,
    ),
  ];

  static const tutorials = <Tutorial>[
    Tutorial(
      id: 'c1',
      title: 'Flutter from scratch: build your first app',
      category: 'Development',
      level: 'Beginner',
      duration: '4h 30m',
      lessons: 18,
      price: 0,
      rating: 4.9,
      students: 3420,
      tutorId: 't2',
      tutorName: 'Daniel Okafor',
      description:
          'A friendly, project-based introduction to Flutter. You will learn layouts, state, navigation, and ship a complete app by the end.',
      tags: ['Flutter', 'Mobile', 'Beginner'],
      imageTone: 0,
      featured: true,
    ),
    Tutorial(
      id: 'c2',
      title: 'UI design essentials for real products',
      category: 'Design',
      level: 'Beginner',
      duration: '3h 15m',
      lessons: 14,
      price: 15,
      rating: 4.8,
      students: 2180,
      tutorId: 't1',
      tutorName: 'Amara Nwosu',
      description:
          'Learn the foundations of great UI: hierarchy, spacing, color, typography, and how to turn ideas into clean screens people love to use.',
      tags: ['UI', 'Figma', 'Design'],
      imageTone: 1,
      featured: true,
    ),
    Tutorial(
      id: 'c3',
      title: 'Practical algebra for everyday problem solving',
      category: 'Mathematics',
      level: 'All levels',
      duration: '2h 45m',
      lessons: 11,
      price: 10,
      rating: 5.0,
      students: 1560,
      tutorId: 't3',
      tutorName: 'Sofia Martins',
      description:
          'Build confidence with algebra through clear explanations and real examples. Perfect for students who want concepts to finally click.',
      tags: ['Maths', 'Algebra', 'Foundations'],
      imageTone: 2,
      featured: true,
    ),
    Tutorial(
      id: 'c4',
      title: 'Start a small business: from idea to plan',
      category: 'Business',
      level: 'Intermediate',
      duration: '5h 10m',
      lessons: 20,
      price: 20,
      rating: 4.7,
      students: 980,
      tutorId: 't4',
      tutorName: 'James Adeyemi',
      description:
          'Turn your idea into a simple, actionable plan. Learn how to define your customer, price your offer, and make your first move.',
      tags: ['Business', 'Strategy', 'Planning'],
      imageTone: 3,
      featured: false,
    ),
    Tutorial(
      id: 'c5',
      title: 'Conversational English for confident speaking',
      category: 'Languages',
      level: 'Beginner',
      duration: '6h 00m',
      lessons: 24,
      price: 12,
      rating: 4.8,
      students: 1890,
      tutorId: 't1',
      tutorName: 'Amara Nwosu',
      description:
          'Practice real conversations, improve pronunciation, and speak with confidence in everyday and professional situations.',
      tags: ['English', 'Speaking', 'Practice'],
      imageTone: 0,
      featured: false,
    ),
    Tutorial(
      id: 'c6',
      title: 'Git & GitHub: collaborate like a pro',
      category: 'Development',
      level: 'Beginner',
      duration: '2h 00m',
      lessons: 9,
      price: 0,
      rating: 4.9,
      students: 4100,
      tutorId: 't2',
      tutorName: 'Daniel Okafor',
      description:
          'Understand version control without the confusion. Learn commits, branches, pull requests, and the workflow used by real teams.',
      tags: ['Git', 'GitHub', 'Tools'],
      imageTone: 1,
      featured: false,
    ),
  ];

  static const testimonials = [
    {
      'quote':
          'Etch made learning feel personal. My tutor broke everything down and I finally built my first app.',
      'name': 'Chidinma E.',
      'role': 'Student, Development',
    },
    {
      'quote':
          'I love teaching here. The platform makes it easy to reach students who are genuinely eager to learn.',
      'name': 'Amara Nwosu',
      'role': 'Tutor, Design',
    },
    {
      'quote':
          'The lessons are practical and the tutors are patient. It feels like having a mentor, not just a video.',
      'name': 'Tunde A.',
      'role': 'Student, Business',
    },
  ];
}

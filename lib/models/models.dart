enum UserRole { student, tutor }

class Tutorial {
  const Tutorial({
    required this.id,
    required this.title,
    required this.category,
    required this.level,
    required this.duration,
    required this.lessons,
    required this.price,
    required this.rating,
    required this.students,
    required this.tutorId,
    required this.tutorName,
    required this.description,
    required this.tags,
    required this.imageTone,
    this.featured = false,
  });

  final String id;
  final String title;
  final String category;
  final String level;
  final String duration;
  final int lessons;
  final int price;
  final double rating;
  final int students;
  final String tutorId;
  final String tutorName;
  final String description;
  final List<String> tags;
  final int imageTone; // 0 teal,1 sand,2 dark,3 green
  final bool featured;
}

class Tutor {
  const Tutor({
    required this.id,
    required this.name,
    required this.headline,
    required this.bio,
    required this.specialties,
    required this.rating,
    required this.students,
    required this.tutorials,
    required this.hourlyRate,
    required this.location,
    required this.available,
  });

  final String id;
  final String name;
  final String headline;
  final String bio;
  final List<String> specialties;
  final double rating;
  final int students;
  final int tutorials;
  final int hourlyRate;
  final String location;
  final bool available;
}

class Category {
  const Category({required this.name, required this.icon, required this.count});
  final String name;
  final String icon;
  final int count;
}

class Booking {
  const Booking({
    required this.id,
    required this.tutorialId,
    required this.tutorialTitle,
    required this.tutorName,
    required this.dateLabel,
    required this.status,
  });
  final String id;
  final String tutorialId;
  final String tutorialTitle;
  final String tutorName;
  final String dateLabel;
  final String status;
}

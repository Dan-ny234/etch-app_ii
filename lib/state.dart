import 'package:flutter/material.dart';
import 'models/models.dart';
import 'data/sample_data.dart';

class AppState extends ChangeNotifier {
  UserRole role = UserRole.student;
  final Set<String> saved = {'c1', 'c3'};
  final Set<String> enrolled = {'c6'};
  final List<Booking> bookings = [
    const Booking(
      id: 'b1',
      tutorialId: 'c2',
      tutorialTitle: 'UI design essentials for real products',
      tutorName: 'Amara Nwosu',
      dateLabel: 'Tomorrow, 2:00 PM',
      status: 'Confirmed',
    ),
  ];
  String selectedCategory = 'All';
  String query = '';

  List<Tutorial> get filteredTutorials {
    return SampleData.tutorials.where((t) {
      final matchesCategory = selectedCategory == 'All' || t.category == selectedCategory;
      final q = query.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          t.title.toLowerCase().contains(q) ||
          t.category.toLowerCase().contains(q) ||
          t.tutorName.toLowerCase().contains(q) ||
          t.tags.any((tag) => tag.toLowerCase().contains(q));
      return matchesCategory && matchesQuery;
    }).toList();
  }

  List<Tutorial> get featured => SampleData.tutorials.where((t) => t.featured).toList();

  bool isSaved(String id) => saved.contains(id);
  bool isEnrolled(String id) => enrolled.contains(id);

  void toggleSaved(String id) {
    if (saved.contains(id)) {
      saved.remove(id);
    } else {
      saved.add(id);
    }
    notifyListeners();
  }

  void enroll(String id) {
    enrolled.add(id);
    notifyListeners();
  }

  void addBooking(Booking booking) {
    bookings.insert(0, booking);
    notifyListeners();
  }

  void setRole(UserRole value) {
    role = value;
    notifyListeners();
  }

  void setCategory(String value) {
    selectedCategory = value;
    notifyListeners();
  }

  void setQuery(String value) {
    query = value;
    notifyListeners();
  }

  Tutor tutorById(String id) => SampleData.tutors.firstWhere((t) => t.id == id);
  Tutorial tutorialById(String id) => SampleData.tutorials.firstWhere((t) => t.id == id);
}

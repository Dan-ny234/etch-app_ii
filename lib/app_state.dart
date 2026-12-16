import 'dart:math';
import 'package:flutter/material.dart';
import 'models.dart';

class AppState extends ChangeNotifier {
  EtchUser? currentUser;
  bool seenIntro = false;

  // auth flow temp
  UserRole pendingRole = UserRole.student;
  Map<String, dynamic> pendingSignup = {};
  String? pendingCode;
  String? pendingCodeEmail;

  final List<ChatThread> threads = [
    ChatThread(
      id: 'c1',
      name: 'Ms. Amara Nwosu',
      roleLabel: 'Maths Tutor',
      lastMessage: 'Great work today. Try question 5 before our next class.',
      time: '10:24',
      unread: 2,
      online: true,
      messages: const [
        ChatMessage(id: 'm1', text: 'Good morning! Are you ready for today\'s algebra session?', fromMe: false, time: '09:10'),
        ChatMessage(id: 'm2', text: 'Yes ma\'am. I revised quadratic equations.', fromMe: true, time: '09:12', status: MessageStatus.read),
        ChatMessage(id: 'm3', text: 'Perfect. We\'ll start from factorization then move to word problems.', fromMe: false, time: '09:13'),
        ChatMessage(id: 'm4', text: 'I got confused on question 3 yesterday.', fromMe: true, time: '09:15', status: MessageStatus.read),
        ChatMessage(id: 'm5', text: 'No problem — send a photo and I\'ll walk you through it.', fromMe: false, time: '09:16'),
        ChatMessage(id: 'm6', text: 'Great work today. Try question 5 before our next class.', fromMe: false, time: '10:24'),
      ],
    ),
    ChatThread(
      id: 'c2',
      name: 'Physics Study Room',
      roleLabel: 'Group • 12 members',
      lastMessage: 'Daniel: The formula sheet is in the files tab.',
      time: '09:41',
      unread: 0,
      online: false,
      isClass: true,
      messages: const [
        ChatMessage(id: 'm1', text: 'Welcome to Physics Study Room! Share questions and resources here.', fromMe: false, time: 'Yesterday'),
        ChatMessage(id: 'm2', text: 'Can someone explain projectile motion simply?', fromMe: true, time: '09:20', status: MessageStatus.delivered),
        ChatMessage(id: 'm3', text: 'Daniel: The formula sheet is in the files tab.', fromMe: false, time: '09:41'),
      ],
    ),
    ChatThread(
      id: 'c3',
      name: 'Daniel Okafor',
      roleLabel: 'Flutter Tutor',
      lastMessage: 'Let\'s build the login screen in our next session.',
      time: 'Yesterday',
      unread: 0,
      online: false,
      messages: const [
        ChatMessage(id: 'm1', text: 'Your widget tree is getting cleaner. Nice progress!', fromMe: false, time: 'Yesterday'),
        ChatMessage(id: 'm2', text: 'Thank you! I finally understand state.', fromMe: true, time: 'Yesterday', status: MessageStatus.read),
        ChatMessage(id: 'm3', text: 'Let\'s build the login screen in our next session.', fromMe: false, time: 'Yesterday'),
      ],
    ),
    ChatThread(
      id: 'c4',
      name: 'English Practice',
      roleLabel: 'Personal tutorial',
      lastMessage: 'You: I\'ll send my essay draft tonight.',
      time: 'Mon',
      unread: 0,
      online: true,
      messages: const [
        ChatMessage(id: 'm1', text: 'Try to use more active voice in your introduction.', fromMe: false, time: 'Mon'),
        ChatMessage(id: 'm2', text: 'I\'ll send my essay draft tonight.', fromMe: true, time: 'Mon', status: MessageStatus.read),
      ],
    ),
  ];

  String generateCode() {
    final r = Random();
    return (100000 + r.nextInt(900000)).toString();
  }

  void startSignup({required UserRole role, required Map<String, dynamic> data}) {
    pendingRole = role;
    pendingSignup = data;
    pendingCode = generateCode();
    pendingCodeEmail = data['email'] as String;
    notifyListeners();
  }

  bool verifyCode(String code) {
    if (code.trim() == pendingCode) {
      currentUser = EtchUser(
        role: pendingRole,
        name: (pendingSignup['name'] ?? '') as String,
        phone: (pendingSignup['phone'] ?? '') as String,
        email: (pendingSignup['email'] ?? '') as String,
        school: pendingSignup['school'] as String?,
        level: pendingSignup['level'] as String?,
        interests: (pendingSignup['interests'] as List<String>?) ?? const [],
        subjects: (pendingSignup['subjects'] as List<String>?) ?? const [],
        qualification: pendingSignup['qualification'] as String?,
        experience: pendingSignup['experience'] as String?,
        bio: pendingSignup['bio'] as String?,
        verified: true,
      );
      notifyListeners();
      return true;
    }
    return false;
  }

  bool login({required String email, required String password}) {
    // Demo login: accepts any non-empty credentials and creates a demo student.
    if (email.trim().isEmpty || password.trim().isEmpty) return false;
    currentUser = EtchUser(
      role: pendingRole,
      name: email.split('@').first.replaceAll('.', ' ').trim().isEmpty ? 'Etch User' : _title(email.split('@').first.replaceAll('.', ' ')),
      phone: '',
      email: email.trim(),
      verified: true,
    );
    notifyListeners();
    return true;
  }

  void logout() {
    currentUser = null;
    pendingCode = null;
    pendingSignup = {};
    notifyListeners();
  }

  void sendMessage(String threadId, String text) {
    final index = threads.indexWhere((t) => t.id == threadId);
    if (index == -1) return;
    final t = threads[index];
    final now = TimeOfDay.now();
    final time = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
    final msg = ChatMessage(id: 'm${DateTime.now().millisecondsSinceEpoch}', text: text, fromMe: true, time: time, status: MessageStatus.sent);
    threads[index] = ChatThread(
      id: t.id,
      name: t.name,
      roleLabel: t.roleLabel,
      lastMessage: 'You: $text',
      time: time,
      unread: 0,
      online: t.online,
      messages: [...t.messages, msg],
      isClass: t.isClass,
    );
    notifyListeners();
  }

  void markRead(String threadId) {
    final index = threads.indexWhere((t) => t.id == threadId);
    if (index == -1) return;
    final t = threads[index];
    if (t.unread == 0) return;
    threads[index] = ChatThread(
      id: t.id,
      name: t.name,
      roleLabel: t.roleLabel,
      lastMessage: t.lastMessage,
      time: t.time,
      unread: 0,
      online: t.online,
      messages: t.messages,
      isClass: t.isClass,
    );
    notifyListeners();
  }

  static String _title(String s) => s.split(' ').where((p) => p.isNotEmpty).map((p) => p[0].toUpperCase() + p.substring(1)).join(' ');
}

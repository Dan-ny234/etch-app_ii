import 'dart:async';
import 'package:flutter/material.dart';
import 'models.dart';
import 'services/auth_service.dart';
import 'services/chat_service.dart';

class AppState extends ChangeNotifier {
  final AuthService _auth = AuthService();
  final ChatService _chat = ChatService();

  EtchUser? currentUser;
  bool seenIntro = false;
  bool busy = false;

  // auth flow temp
  UserRole pendingRole = UserRole.student;
  Map<String, dynamic> pendingSignup = {};
  String? pendingCode;
  String? pendingCodeEmail;
  String? pendingPassword;
  String? lastAuthMessage;

  StreamSubscription? _threadsSub;
  final Map<String, StreamSubscription> _messageSubs = {};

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
        ChatMessage(id: 'm5', text: 'No problem - send a photo and I\'ll walk you through it.', fromMe: false, time: '09:16'),
        ChatMessage(id: 'm6', text: 'Great work today. Try question 5 before our next class.', fromMe: false, time: '10:24'),
      ],
    ),
    ChatThread(
      id: 'c2',
      name: 'Physics Study Room',
      roleLabel: 'Group - 12 members',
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

  bool get firebaseReady => AuthService.firebaseReady;

  Future<AuthResult> startSignup({required UserRole role, required Map<String, dynamic> data, required String password}) async {
    busy = true;
    notifyListeners();
    pendingRole = role;
    pendingSignup = data;
    pendingPassword = password;
    pendingCodeEmail = (data['email'] as String).trim();
    final res = await _auth.sendSignupCode(role: role, data: data);
    if (res.code != null) pendingCode = res.code;
    lastAuthMessage = res.message;
    busy = false;
    notifyListeners();
    return res;
  }

  Future<AuthResult> verifyCode(String code) async {
    busy = true;
    notifyListeners();
    if (firebaseReady) {
      final res = await _auth.verifyCodeAndCreateAccount(
        email: pendingCodeEmail ?? '',
        code: code,
        password: pendingPassword ?? '',
        pendingRole: pendingRole,
        pendingData: pendingSignup,
      );
      if (res.ok && res.user != null) {
        currentUser = res.user;
        await _startChatSync();
      }
      lastAuthMessage = res.message;
      busy = false;
      notifyListeners();
      return res;
    }

    // Demo fallback
    final ok = code.trim() == (pendingCode ?? '');
    if (ok) {
      currentUser = EtchUser(
        id: 'local_${DateTime.now().millisecondsSinceEpoch}',
        role: pendingRole,
        name: (pendingSignup['name'] ?? '') as String,
        phone: (pendingSignup['phone'] ?? '') as String,
        email: (pendingSignup['email'] ?? '') as String,
        username: pendingSignup['username'] as String?,
        school: pendingSignup['school'] as String?,
        level: pendingSignup['level'] as String?,
        interests: (pendingSignup['interests'] as List<String>?) ?? const [],
        subjects: (pendingSignup['subjects'] as List<String>?) ?? const [],
        qualification: pendingSignup['qualification'] as String?,
        experience: pendingSignup['experience'] as String?,
        bio: pendingSignup['bio'] as String?,
        verified: true,
      );
      lastAuthMessage = 'Account created (demo).';
    } else {
      lastAuthMessage = 'Incorrect code.';
    }
    busy = false;
    notifyListeners();
    return AuthResult(ok: ok, message: lastAuthMessage, user: currentUser);
  }

  Future<AuthResult> resendCode() async {
    if (pendingSignup.isEmpty || pendingCodeEmail == null) {
      return const AuthResult(ok: false, message: 'No signup in progress.');
    }
    return startSignup(role: pendingRole, data: pendingSignup, password: pendingPassword ?? '');
  }

  Future<AuthResult> login({required String email, required String password}) async {
    busy = true;
    notifyListeners();
    if (firebaseReady) {
      final res = await _auth.login(email: email, password: password);
      if (res.ok && res.user != null) {
        currentUser = res.user;
        await _startChatSync();
      } else if (res.ok && res.user == null) {
        // Auth succeeded but no profile doc - create a minimal one.
        currentUser = EtchUser(
          id: _auth.auth.currentUser?.uid,
          role: pendingRole,
          name: email.split('@').first,
          phone: '',
          email: email.trim(),
          verified: true,
        );
      }
      lastAuthMessage = res.message;
      busy = false;
      notifyListeners();
      return res;
    }

    // Demo login
    if (email.trim().isEmpty || password.trim().isEmpty) {
      busy = false;
      notifyListeners();
      return const AuthResult(ok: false, message: 'Enter your email and password to continue.');
    }
    currentUser = EtchUser(
      id: 'local_${email.trim().toLowerCase()}',
      role: pendingRole,
      name: email.split('@').first.replaceAll('.', ' ').trim().isEmpty ? 'Etch User' : _title(email.split('@').first.replaceAll('.', ' ')),
      phone: '',
      email: email.trim(),
      verified: true,
    );
    busy = false;
    notifyListeners();
    return AuthResult(ok: true, user: currentUser);
  }

  Future<void> logout() async {
    await _threadsSub?.cancel();
    for (final s in _messageSubs.values) {
      await s.cancel();
    }
    _messageSubs.clear();
    await _auth.signOut();
    currentUser = null;
    pendingCode = null;
    pendingSignup = {};
    pendingPassword = null;
    notifyListeners();
  }

  Future<void> _startChatSync() async {
    final uid = currentUser?.id;
    if (uid == null || !firebaseReady) return;
    await _threadsSub?.cancel();
    _threadsSub = _chat.watchThreads(uid).listen((remote) {
      if (remote.isNotEmpty) {
        threads
          ..clear()
          ..addAll(remote);
        notifyListeners();
      }
    });
  }

  void watchMessages(String threadId) {
    final uid = currentUser?.id;
    if (uid == null || !firebaseReady || _messageSubs.containsKey(threadId)) return;
    _messageSubs[threadId] = _chat.watchMessages(threadId).listen((msgs) {
      final index = threads.indexWhere((t) => t.id == threadId);
      if (index == -1) return;
      final t = threads[index];
      threads[index] = ChatThread(
        id: t.id,
        name: t.name,
        roleLabel: t.roleLabel,
        lastMessage: t.lastMessage,
        time: t.time,
        unread: t.unread,
        online: t.online,
        messages: msgs.map((m) => ChatMessage(id: m.id, text: m.text, fromMe: m.senderId == uid, time: m.time, status: m.status, senderId: m.senderId)).toList(),
        isClass: t.isClass,
        memberIds: t.memberIds,
      );
      notifyListeners();
    });
  }

  Future<void> sendMessage(String threadId, String text) async {
    final index = threads.indexWhere((t) => t.id == threadId);
    if (index == -1) return;
    final t = threads[index];
    final now = DateTime.now();
    final time = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    if (firebaseReady && currentUser?.id != null && !threadId.startsWith('local_') && !threadId.startsWith('c')) {
      await _chat.sendMessage(threadId: threadId, senderId: currentUser!.id!, text: text);
      return;
    }

    // local/demo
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
      memberIds: t.memberIds,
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
      memberIds: t.memberIds,
    );
    notifyListeners();
  }

  static String _title(String s) => s.split(' ').where((p) => p.isNotEmpty).map((p) => p[0].toUpperCase() + p.substring(1)).join(' ');
}

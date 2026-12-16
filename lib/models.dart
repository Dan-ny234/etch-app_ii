
enum UserRole { student, tutor }

class EtchUser {
  const EtchUser({
    this.id,
    required this.role,
    required this.name,
    required this.phone,
    required this.email,
    this.username,
    this.school,
    this.level,
    this.interests = const [],
    this.subjects = const [],
    this.qualification,
    this.experience,
    this.bio,
    this.verified = false,
  });

  final String? id;
  final UserRole role;
  final String name;
  final String phone;
  final String email;
  final String? username;
  // Student
  final String? school;
  final String? level;
  final List<String> interests;
  // Tutor
  final List<String> subjects;
  final String? qualification;
  final String? experience;
  final String? bio;
  final bool verified;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1)).toUpperCase();
  }

  String get roleLabel => role == UserRole.student ? 'Student' : 'Tutor';

  Map<String, dynamic> toMap() => {
        'id': id,
        'role': role.name,
        'name': name,
        'nameLower': name.toLowerCase(),
        'phone': phone,
        'email': email,
        'emailLower': email.toLowerCase(),
        'username': username,
        'usernameLower': (username ?? '').toLowerCase(),
        'school': school,
        'level': level,
        'interests': interests,
        'subjects': subjects,
        'qualification': qualification,
        'experience': experience,
        'bio': bio,
        'verified': verified,
      };

  static EtchUser fromMap(Map<String, dynamic> map) {
    return EtchUser(
      id: map['id'] as String?,
      role: (map['role'] == 'tutor') ? UserRole.tutor : UserRole.student,
      name: (map['name'] ?? '') as String,
      phone: (map['phone'] ?? '') as String,
      email: (map['email'] ?? '') as String,
      username: map['username'] as String?,
      school: map['school'] as String?,
      level: map['level'] as String?,
      interests: List<String>.from((map['interests'] as List?) ?? const []),
      subjects: List<String>.from((map['subjects'] as List?) ?? const []),
      qualification: map['qualification'] as String?,
      experience: map['experience'] as String?,
      bio: map['bio'] as String?,
      verified: (map['verified'] ?? false) as bool,
    );
  }
}

class ChatThread {
  const ChatThread({
    required this.id,
    required this.name,
    required this.roleLabel,
    required this.lastMessage,
    required this.time,
    required this.unread,
    required this.online,
    required this.messages,
    this.isClass = false,
    this.memberIds = const [],
  });

  final String id;
  final String name;
  final String roleLabel;
  final String lastMessage;
  final String time;
  final int unread;
  final bool online;
  final List<ChatMessage> messages;
  final bool isClass;
  final List<String> memberIds;

  static ChatThread fromMap(String id, Map<String, dynamic> map) {
    return ChatThread(
      id: id,
      name: (map['name'] ?? 'Chat') as String,
      roleLabel: (map['roleLabel'] ?? 'Personal tutorial') as String,
      lastMessage: (map['lastMessage'] ?? '') as String,
      time: (map['time'] ?? '') as String,
      unread: 0,
      online: false,
      messages: const [],
      isClass: (map['isClass'] ?? false) as bool,
      memberIds: List<String>.from((map['memberIds'] as List?) ?? const []),
    );
  }
}

class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.text,
    required this.fromMe,
    required this.time,
    this.status = MessageStatus.sent,
    this.senderId,
  });

  final String id;
  final String text;
  final bool fromMe;
  final String time;
  final MessageStatus status;
  final String? senderId;

  static ChatMessage fromMap(String id, Map<String, dynamic> map, {String? currentUserId}) {
    final senderId = map['senderId'] as String?;
    return ChatMessage(
      id: id,
      text: (map['text'] ?? '') as String,
      fromMe: currentUserId != null && senderId == currentUserId,
      time: (map['time'] ?? '') as String,
      status: _status(map['status'] as String?),
      senderId: senderId,
    );
  }

  static MessageStatus _status(String? s) {
    switch (s) {
      case 'read': return MessageStatus.read;
      case 'delivered': return MessageStatus.delivered;
      case 'sending': return MessageStatus.sending;
      default: return MessageStatus.sent;
    }
  }
}

enum MessageStatus { sending, sent, delivered, read }

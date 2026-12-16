enum UserRole { student, tutor }

class EtchUser {
  const EtchUser({
    required this.role,
    required this.name,
    required this.phone,
    required this.email,
    this.school,
    this.level,
    this.interests = const [],
    this.subjects = const [],
    this.qualification,
    this.experience,
    this.bio,
    this.verified = false,
  });

  final UserRole role;
  final String name;
  final String phone;
  final String email;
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
}

class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.text,
    required this.fromMe,
    required this.time,
    this.status = MessageStatus.sent,
  });

  final String id;
  final String text;
  final bool fromMe;
  final String time;
  final MessageStatus status;
}

enum MessageStatus { sending, sent, delivered, read }

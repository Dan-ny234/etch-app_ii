import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../models.dart';

class ChatService {
  ChatService({this._firestore});
  final FirebaseFirestore? _firestore;
  static bool get firebaseReady => Firebase.apps.isNotEmpty;
  FirebaseFirestore get db => _firestore ?? FirebaseFirestore.instance;

  Stream<List<ChatThread>> watchThreads(String userId) {
    if (!firebaseReady) return const Stream.empty();
    return db
        .collection('threads')
        .where('memberIds', arrayContains: userId)
        .orderBy('updatedAt', descending: true)
        .snapshots()
        .map((s) => s.docs.map((d) => ChatThread.fromMap(d.id, d.data())).toList());
  }

  Stream<List<ChatMessage>> watchMessages(String threadId, {String? currentUserId}) {
    if (!firebaseReady) return const Stream.empty();
    return db
        .collection('threads')
        .doc(threadId)
        .collection('messages')
        .orderBy('createdAt')
        .snapshots()
        .map((s) => s.docs
            .map((d) => ChatMessage.fromMap(d.id, d.data(), currentUserId: currentUserId))
            .toList());
  }

  Future<String> createOrGetDirectThread({
    required EtchUser me,
    required String otherUserId,
    required String otherName,
    required String otherRole,
  }) async {
    if (!firebaseReady) throw StateError('Firebase not configured');
    final id = _directId(me.id ?? me.email, otherUserId);
    await createThreadDocument(
      id: id,
      name: otherName,
      roleLabel: otherRole,
      memberIds: [me.id ?? '', otherUserId],
    );
    return id;
  }

  Future<void> createThreadDocument({
    required String id,
    required String name,
    required String roleLabel,
    required List<String> memberIds,
  }) async {
    if (!firebaseReady) return;
    final ref = db.collection('threads').doc(id);
    final snap = await ref.get();
    if (snap.exists) return;
    await ref.set({
      'id': id,
      'name': name,
      'roleLabel': roleLabel,
      'lastMessage': 'Say hi and start learning.',
      'time': '',
      'unreadBy': {for (final m in memberIds) m: 0},
      'memberIds': memberIds,
      'isClass': false,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<void> sendMessage({
    required String threadId,
    required String senderId,
    required String text,
  }) async {
    if (!firebaseReady) return;
    final now = DateTime.now();
    final time = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
    final threadRef = db.collection('threads').doc(threadId);
    await threadRef.collection('messages').add({
      'text': text,
      'senderId': senderId,
      'time': time,
      'status': 'sent',
      'createdAt': FieldValue.serverTimestamp(),
    });
    await threadRef.set({
      'lastMessage': text,
      'time': time,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<List<EtchUser>> searchUsers(String query) async {
    if (!firebaseReady) return [];
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return [];
    // Simple prefix search by nameLower/usernameLower; requires stored fields.
    final snap = await db
        .collection('users')
        .where('nameLower', isGreaterThanOrEqualTo: q)
        .where('nameLower', isLessThanOrEqualTo: '$q\uf8ff')
        .limit(20)
        .get();
    return snap.docs.map((d) => EtchUser.fromMap(d.data())).toList();
  }

  String _directId(String a, String b) {
    final list = [a, b]..sort();
    return 'dm_${list[0]}_${list[1]}'.replaceAll(RegExp(r'[^a-zA-Z0-9_@.-]'), '_');
  }
}

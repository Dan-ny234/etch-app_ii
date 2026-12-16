import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

import '../models.dart';

class AuthResult {
  const AuthResult({required this.ok, this.message, this.user, this.code});
  final bool ok;
  final String? message;
  final EtchUser? user;
  final String? code;
}

class AuthService {
  AuthService({this._auth, this._firestore});

  final FirebaseAuth? _auth;
  final FirebaseFirestore? _firestore;

  static bool get firebaseReady => Firebase.apps.isNotEmpty;

  FirebaseAuth get auth => _auth ?? FirebaseAuth.instance;
  FirebaseFirestore get db => _firestore ?? FirebaseFirestore.instance;

  String generateCode() {
    final r = Random.secure();
    return (100000 + r.nextInt(900000)).toString();
  }

  Future<AuthResult> sendSignupCode({
    required UserRole role,
    required Map<String, dynamic> data,
  }) async {
    final email = ((data['email'] ?? '') as String).trim().toLowerCase();
    final code = generateCode();
    if (!firebaseReady) {
      return AuthResult(ok: true, message: 'Demo mode: use code $code', code: code);
    }
    try {
      await db.collection('email_codes').doc(email).set({
        'code': code,
        'email': email,
        'role': role.name,
        'data': data,
        'createdAt': FieldValue.serverTimestamp(),
        'expiresAt': DateTime.now().add(const Duration(minutes: 10)).toIso8601String(),
      });
      // Actual email delivery needs a backend/Cloud Function trigger.
      return AuthResult(
        ok: true,
        message: 'Verification code created. Connect an email backend/Cloud Function to deliver it. Demo code: $code',
        code: code,
      );
    } catch (e) {
      return AuthResult(ok: false, message: 'Could not create verification code: $e');
    }
  }

  Future<AuthResult> verifyCodeAndCreateAccount({
    required String email,
    required String code,
    required String password,
    required UserRole pendingRole,
    required Map<String, dynamic> pendingData,
  }) async {
    if (!firebaseReady) {
      return const AuthResult(ok: true, message: 'Demo verification passed.');
    }
    try {
      final normalizedEmail = email.trim().toLowerCase();
      final ref = db.collection('email_codes').doc(normalizedEmail);
      final snap = await ref.get();
      final stored = snap.data();
      if (stored == null) {
        return const AuthResult(ok: false, message: 'No verification code found. Please request a new one.');
      }
      if ((stored['code'] ?? '') != code.trim()) {
        return const AuthResult(ok: false, message: 'Incorrect code.');
      }
      final expiresAt = DateTime.tryParse((stored['expiresAt'] ?? '') as String);
      if (expiresAt != null && DateTime.now().isAfter(expiresAt)) {
        return const AuthResult(ok: false, message: 'Code expired. Please request a new one.');
      }

      UserCredential cred;
      try {
        cred = await auth.createUserWithEmailAndPassword(email: normalizedEmail, password: password);
      } on FirebaseAuthException catch (e) {
        if (e.code == 'email-already-in-use') {
          cred = await auth.signInWithEmailAndPassword(email: normalizedEmail, password: password);
        } else {
          rethrow;
        }
      }

      final uid = cred.user!.uid;
      final user = EtchUser(
        id: uid,
        role: pendingRole,
        name: (pendingData['name'] ?? '') as String,
        phone: (pendingData['phone'] ?? '') as String,
        email: normalizedEmail,
        username: (pendingData['username'] as String?)?.trim(),
        school: pendingData['school'] as String?,
        level: pendingData['level'] as String?,
        interests: (pendingData['interests'] as List<String>?) ?? const [],
        subjects: (pendingData['subjects'] as List<String>?) ?? const [],
        qualification: pendingData['qualification'] as String?,
        experience: pendingData['experience'] as String?,
        bio: pendingData['bio'] as String?,
        verified: true,
      );
      await db.collection('users').doc(uid).set(user.toMap(), SetOptions(merge: true));
      await ref.delete();
      return AuthResult(ok: true, user: user);
    } on FirebaseAuthException catch (e) {
      return AuthResult(ok: false, message: e.message ?? e.code);
    } catch (e) {
      return AuthResult(ok: false, message: 'Verification failed: $e');
    }
  }

  Future<AuthResult> login({required String email, required String password}) async {
    if (!firebaseReady) {
      return const AuthResult(ok: true, message: 'Demo login');
    }
    try {
      final cred = await auth.signInWithEmailAndPassword(email: email.trim().toLowerCase(), password: password);
      final user = await fetchUser(cred.user!.uid);
      return AuthResult(ok: true, user: user);
    } on FirebaseAuthException catch (e) {
      return AuthResult(ok: false, message: e.message ?? e.code);
    } catch (e) {
      return AuthResult(ok: false, message: 'Login failed: $e');
    }
  }

  Future<EtchUser?> fetchUser(String uid) async {
    if (!firebaseReady) return null;
    final snap = await db.collection('users').doc(uid).get();
    final data = snap.data();
    if (data == null) return null;
    return EtchUser.fromMap(data);
  }

  Future<void> signOut() async {
    if (!firebaseReady) return;
    await auth.signOut();
  }
}

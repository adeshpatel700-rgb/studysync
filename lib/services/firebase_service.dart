// lib/services/firebase_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
//import '../models/user_model.dart';
import '../models/study_session.dart';

class FirebaseService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Auth methods
  static Future<UserCredential?> signUp(
    String email,
    String password,
    String displayName,
  ) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Create user document in Firestore
      await _firestore.collection('users').doc(result.user!.uid).set({
        'email': email,
        'displayName': displayName,
        'createdAt': DateTime.now().toIso8601String(),
        'totalStudyTime': 0,
      });

      return result;
    } catch (e) {
      print('Sign up error: $e');
      return null;
    }
  }

  static Future<UserCredential?> signIn(String email, String password) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      print('Sign in error: $e');
      return null;
    }
  }

  static Future<void> signOut() async {
    await _auth.signOut();
  }

  // Study session methods
  static Future<String?> createStudySession(StudySession session) async {
    try {
      DocumentReference docRef =
          await _firestore.collection('study_sessions').add(session.toMap());
      return docRef.id;
    } catch (e) {
      print('Create session error: $e');
      return null;
    }
  }

  static Stream<List<StudySession>> getUserStudySessions(String userId) {
    return _firestore
        .collection('study_sessions')
        .where('userId', isEqualTo: userId)
        .orderBy('startTime', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => StudySession.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }

  static Future<void> updateStudySession(
    String sessionId,
    Map<String, dynamic> updates,
  ) async {
    await _firestore
        .collection('study_sessions')
        .doc(sessionId)
        .update(updates);
  }
}

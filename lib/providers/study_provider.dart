// lib/providers/study_provider.dart
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/study_session.dart';
import '../services/firebase_service.dart';

class StudyProvider with ChangeNotifier {
  List<StudySession> _sessions = [];
  bool _isLoading = false;

  List<StudySession> get sessions => _sessions;
  bool get isLoading => _isLoading;

  // Calculate total study hours
  double get totalStudyHours {
    return _sessions.fold(
      0.0,
      (total, session) => total + (session.duration / 60),
    );
  }

  // Calculate weekly hours (last 7 days)
  double get weeklyHours {
    final weekAgo = DateTime.now().subtract(const Duration(days: 7));
    return _sessions
        .where((session) => session.startTime.isAfter(weekAgo))
        .fold(0.0, (total, session) => total + (session.duration / 60));
  }

  // Calculate current streak
  int get currentStreak {
    if (_sessions.isEmpty) return 0;

    final today = DateTime.now();
    final sortedSessions = _sessions.toList()
      ..sort((a, b) => b.startTime.compareTo(a.startTime));

    int streak = 0;
    DateTime currentDate = today;

    for (final session in sortedSessions) {
      final sessionDate = DateTime(
        session.startTime.year,
        session.startTime.month,
        session.startTime.day,
      );
      final checkDate = DateTime(
        currentDate.year,
        currentDate.month,
        currentDate.day,
      );

      if (sessionDate.isAtSameMomentAs(checkDate)) {
        streak++;
        currentDate = currentDate.subtract(const Duration(days: 1));
      } else if (sessionDate.isBefore(
        checkDate.subtract(const Duration(days: 1)),
      )) {
        break;
      }
    }

    return streak;
  }

  // Load user's study sessions
  void loadUserSessions() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    _isLoading = true;
    notifyListeners();

    FirebaseService.getUserStudySessions(user.uid).listen((sessions) {
      _sessions = sessions;
      _isLoading = false;
      notifyListeners();
    });
  }

  // Create a new study session
  Future<bool> createSession(StudySession session) async {
    _isLoading = true;
    notifyListeners();

    final sessionId = await FirebaseService.createStudySession(session);

    _isLoading = false;
    notifyListeners();

    if (sessionId != null) {
      // Session will be automatically added via the stream
      return true;
    }
    return false;
  }

  // Complete a study session
  Future<void> completeSession(String sessionId, int duration) async {
    await FirebaseService.updateStudySession(sessionId, {
      'isCompleted': true,
      'duration': duration,
      'endTime': DateTime.now().toIso8601String(),
    });
  }
}

// lib/models/study_session.dart
class StudySession {
  final String? id;
  final String userId;
  final String title;
  final String? description;
  final DateTime startTime;
  final DateTime? endTime;
  final int duration; // in minutes
  final String category;
  final bool isCompleted;

  StudySession({
    this.id,
    required this.userId,
    required this.title,
    this.description,
    required this.startTime,
    this.endTime,
    this.duration = 0,
    this.category = 'General',
    this.isCompleted = false,
  });

  factory StudySession.fromMap(Map<String, dynamic> map, String id) {
    return StudySession(
      id: id,
      userId: map['userId'],
      title: map['title'],
      description: map['description'],
      startTime: DateTime.parse(map['startTime']),
      endTime: map['endTime'] != null ? DateTime.parse(map['endTime']) : null,
      duration: map['duration'] ?? 0,
      category: map['category'] ?? 'General',
      isCompleted: map['isCompleted'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'title': title,
      'description': description,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime?.toIso8601String(),
      'duration': duration,
      'category': category,
      'isCompleted': isCompleted,
    };
  }
}

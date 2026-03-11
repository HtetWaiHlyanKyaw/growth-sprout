import 'package:cloud_firestore/cloud_firestore.dart';

class CompletedCourse {
  final String courseId;
  final String posterUrl;
  final String title;
  final String instructorId;
  final String instructorName;
  // final String userId;
  final DateTime completedAt;

  CompletedCourse({
    required this.courseId,
    required this.title,
    required this.instructorName,
    required this.posterUrl,
    required this.instructorId,
    required this.completedAt,
  });

  factory CompletedCourse.fromJson(Map<String, dynamic> json) {
    return CompletedCourse(
      courseId: json['courseId'],
      title: json['title'],
      instructorName: json['instructorName'],
      instructorId: json['instructorId'],
      posterUrl: json['posterUrl'],
      completedAt: (json['completedAt'] as Timestamp).toDate(),
    );
  }
}

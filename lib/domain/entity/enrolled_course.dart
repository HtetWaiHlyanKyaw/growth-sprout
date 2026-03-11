import 'package:cloud_firestore/cloud_firestore.dart';

class EnrolledCourse {
  final String courseId;
  final String posterUrl;
  final String title;
  final String instructorId;
  final String instructorName;
  final double progress;
  final DateTime enrolledAt;

  EnrolledCourse({
    required this.courseId,
    required this.title,
    required this.instructorName,
    required this.posterUrl,
    required this.instructorId,
    required this.progress,
    required this.enrolledAt,
  });

  factory EnrolledCourse.fromJson(Map<String, dynamic> json) {
    return EnrolledCourse(
      courseId: json['courseId'],
      progress: json['progress'],
      posterUrl: json['posterUrl'],
      instructorId: json['instructorId'],
      instructorName: json['instructorName'],
      title: json['title'],
      enrolledAt: (json['enrolledAt'] as Timestamp).toDate(),
    );
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';

class CourseEnrollment {
  final String id;
  final String userId;
  final DateTime timestamp;

  CourseEnrollment({
    required this.id,
    required this.userId,
    required this.timestamp,
  });

  factory CourseEnrollment.fromJson(Map<String, dynamic> json, String id) {
    return CourseEnrollment(
      id: id,
      userId: json['userId'],
      timestamp: (json['timestamp'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toJson() => {'userId': userId, 'timestamp': timestamp};
}

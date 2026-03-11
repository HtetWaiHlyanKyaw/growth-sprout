import 'package:cloud_firestore/cloud_firestore.dart';

class Comment {
  final String id;
  final String name;
  final String comment;
  final DateTime timestamp;

  Comment({
    required this.id,
    required this.name,
    required this.comment,
    required this.timestamp,
  });

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      id: json['id'],
      name: json['name'],
      comment: json['comment'],
      timestamp: (json['timestamp'] as Timestamp).toDate(),
    );
  }
}

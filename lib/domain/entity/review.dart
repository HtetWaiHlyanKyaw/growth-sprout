import 'package:cloud_firestore/cloud_firestore.dart';

class Review {
  final String id;
  final String name;
  final String imageUrl;
  final String comment;
  final int rating;
  final DateTime timestamp;

  Review({
    required this.id,
    required this.imageUrl,
    required this.name,
    required this.comment,
    required this.rating,
    required this.timestamp,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'],
      imageUrl: json['imageUrl'],
      name: json['name'],
      comment: json['comment'],
      rating: json['rating'],
      timestamp: (json['timestamp'] as Timestamp).toDate(),
    );
  }
}

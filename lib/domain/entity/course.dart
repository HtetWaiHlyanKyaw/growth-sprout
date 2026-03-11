import 'dart:ffi';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/lesson.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/review.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/section.dart';

class Course {
  final String id;
  final String title;
  final String posterUrl;
  final String description;
  final double rating;
  final String categoryId;
  final String? price;
  final String instructorId;
  final String instructorName;
  final DateTime timestamp;
  final List<Section> sections;
  final List<Review> reviews;

  Course({
    required this.id,
    required this.title,
    required this.posterUrl,
    this.price,
    required this.description,
    required this.rating,
    required this.categoryId,
    required this.instructorId,
    required this.instructorName,
    required this.timestamp,
    required this.sections,
    required this.reviews,
  });

  factory Course.fromJson(
    String id,
    Map<String, dynamic> json,
    List<Section> sections,
    List<Review> reviews,
  ) {
    return Course(
      id: id,
      title: json['title'],
      posterUrl: json['posterUrl'],
      rating: json['rating'].toDouble(),
      categoryId: json['categoryId'],
      instructorId: json['instructorId'],
      instructorName: json['instructorName'],
      timestamp: (json['timestamp'] as Timestamp).toDate(),
      price: json['price'],
      description: json['description'],
      sections: sections,
      reviews: reviews,
    );
  }
  //
  // Map<String, dynamic> toJson() {
  //   return {
  //     'id': id,
  //     'title': title,
  //     'posterUrl': posterUrl,
  //     'rating': rating,
  //     'categoryId': categoryId,
  //     'instructorId': instructorId,
  //     'timestamp': Timestamp.fromDate(timestamp),
  //     'price': price,
  //     'description': description,
  //     'lessons': sections,
  //   };
  // }
}

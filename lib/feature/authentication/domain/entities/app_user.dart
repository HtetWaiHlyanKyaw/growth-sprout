import 'package:cloud_firestore/cloud_firestore.dart';

class AppUser {
  final String id;
  final String name;
  final String email;
  final DateTime? dateOfBirth;
  final Gender? gender;
  final String? profileUrl;
  final UserRole role;

  AppUser({
    required this.id,
    required this.name,
    required this.email,
    this.dateOfBirth,
    this.gender,
    this.profileUrl,
    required this.role,
  });

  Map<String, dynamic> toJson(AppUser user) {
    return {
      'id': user.id,
      'name': user.name,
      'email': user.email,
      'date_of_birth': user.dateOfBirth,
      'gender': user.gender,
      'profile_url': user.profileUrl,
      'role': user.role,
    };
  }

  factory AppUser.fromJson(Map<String, dynamic> json, String id) {
    return AppUser(
      id: id,
      name: json['name'] as String,
      email: json['email'] as String,
      profileUrl: json['profile_url'] as String?,
      gender: json['gender'] != null
          ? Gender.values.firstWhere(
              (g) => g.name == json['gender'],
              orElse: () => Gender.unspecified,
            )
          : null,
      role: json['role'] != null
          ? UserRole.values.firstWhere(
              (r) => r.name == json['role'],
              orElse: () => UserRole.learner,
            )
          : UserRole.learner,
      dateOfBirth: json['date_of_birth'] != null
          ? (json['date_of_birth'] as Timestamp).toDate()
          : null,
    );
  }
}

enum Gender { male, female, unspecified }

enum UserRole { instructor, learner }

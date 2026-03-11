import 'comment.dart';

class Lesson {
  final String id;
  final String courseId;
  final String title;
  final MediaType mediaType;
  final String mediaUrl;
  final int duration;
  final List<Comment> comments;

  Lesson({
    required this.id,
    required this.courseId,
    required this.title,
    required this.mediaUrl,
    required this.comments,
    required this.mediaType,
    required this.duration,
  });

  factory Lesson.fromJson(
    Map<String, dynamic> json,
    String id,
    String courseId,
    List<Comment> comments,
  ) {
    return Lesson(
      id: id,
      courseId: courseId,
      title: json['title'],
      mediaUrl: json['mediaUrl'],
      duration: json['duration'],
      mediaType: MediaType.video,
      comments: comments,
    );
  }

  Map<String, dynamic> toJson() => {
    'title': title,
    'courseId': courseId,
    'videoUrl': mediaUrl,
    'duration': duration,
    'mediaType': mediaTypeToString(mediaType),
    'comments': comments,
  };
}

enum MediaType { video, document }

/// media type helpers
String mediaTypeToString(MediaType type) => type.name;

MediaType mediaTypeFromString(String value) =>
    MediaType.values.firstWhere((e) => e.name == value);

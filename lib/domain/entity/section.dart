import 'package:growth_sprout_e_learning_app/domain/entity/lesson.dart';

class Section {
  final String title;
  final String id;
  final List<Lesson> lessons;

  Section({required this.title, required this.id, required this.lessons});

  factory Section.fromJson(
    Map<String, dynamic> json,
    String id,
    List<Lesson> lessons,
  ) {
    return Section(title: json['title'], id: id, lessons: lessons);
  }
}

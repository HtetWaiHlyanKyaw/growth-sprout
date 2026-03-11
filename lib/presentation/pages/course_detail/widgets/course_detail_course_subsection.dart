import 'package:flutter/material.dart';

class CourseDetailCourseSubsection extends StatelessWidget {
  final String title;
  final String value;
  const CourseDetailCourseSubsection({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        '$title: $value',
        style: Theme.of(context).textTheme.bodyLarge,
      ),
    );
  }
}

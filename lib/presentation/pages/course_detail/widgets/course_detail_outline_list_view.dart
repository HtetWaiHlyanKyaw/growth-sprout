import 'package:flutter/material.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/section.dart';

import '../../../../core/utils/time_formatter.dart';

class CourseDetailOutlineListView extends StatelessWidget {
  final List<Section> sections;
  const CourseDetailOutlineListView({super.key, required this.sections});

  @override
  Widget build(BuildContext context) {
    final secondaryColor = Theme.of(context).colorScheme.secondary;

    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: sections.length,
      itemBuilder: (context, index) {
        final section = sections[index];
        return ExpansionTile(
          collapsedBackgroundColor: secondaryColor.withAlpha(
            (0.1 * 255).toInt(),
          ),
          backgroundColor: secondaryColor.withAlpha((0.1 * 255).toInt()),
          title: Text(
            section.title,
            // style: Theme.of(context).textTheme.bodyLarge,
          ),
          children: [
            ...section.lessons.map(
              (lesson) => ListTile(
                // tileColor: Theme.of(context).colorScheme.tertiary,
                title: Text(
                  lesson.title,
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                trailing: Text(
                  formatIntSecToMinAndSec(lesson.duration),
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

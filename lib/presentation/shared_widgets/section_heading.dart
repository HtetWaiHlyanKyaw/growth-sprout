import 'package:flutter/material.dart';

class SectionHeading extends StatelessWidget {
  final String title;
  final Alignment alignment;
  const SectionHeading({
    super.key,
    required this.title,
    this.alignment = Alignment.centerLeft,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: Text(title, style: Theme.of(context).textTheme.titleSmall),
    );
  }
}

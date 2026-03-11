import 'package:flutter/material.dart';

import '../../../core/constants/app_spacings.dart';

class FilledAndOutlinedButtonGroup extends StatelessWidget {
  final String outlinedTitle;
  final String filledTitle;

  const FilledAndOutlinedButtonGroup({
    super.key,
    required this.outlinedTitle,
    required this.filledTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          OutlinedButton(
            onPressed: () {},
            child: Text(
              outlinedTitle,
              style: TextStyle(
                color: Theme.of(context).colorScheme.inverseSurface,
              ),
            ),
          ),
          SizedBox(width: AppSpacings.md),
          FilledButton(onPressed: () {}, child: Text(filledTitle)),
        ],
      ),
    );
  }
}

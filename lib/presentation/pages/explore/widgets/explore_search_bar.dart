import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../core/constants/app_spacings.dart';

class ExploreSearchBar extends StatelessWidget {
  const ExploreSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    final surfaceColor = Theme.of(context).colorScheme.surface;
    final primaryColor = Theme.of(context).colorScheme.primary;
    final backgroundColor = Theme.of(
      context,
    ).colorScheme.inversePrimary.withAlpha((0.1 * 255).toInt());

    return Container(
      padding: EdgeInsets.all(AppSpacings.xs),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        children: [
          const SizedBox(width: AppSpacings.md),

          Expanded(
            child: TextField(
              controller: TextEditingController(),
              onSubmitted: (value) {},
              textInputAction: TextInputAction.search,
              onChanged: (value) {},
              style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
              decoration: InputDecoration(
                suffixIcon: IconButton(
                  icon: Icon(
                    Icons.clear,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  onPressed: () {},
                ),
                hintText: 'Enter course title',
                hintStyle: TextStyle(
                  fontFamily: 'Manrope',
                  color: Theme.of(context).colorScheme.secondary,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 12.0),
              ),
            ),
          ),

          IconButton(
            onPressed: () {},
            style: IconButton.styleFrom(backgroundColor: primaryColor),
            icon: Icon(Icons.search, color: surfaceColor),
          ),
        ],
      ),
    );
  }
}

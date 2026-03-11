import 'package:flutter/material.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_colors.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_font_sizes.dart';

class AppChoiceChip extends StatelessWidget {
  final String option;
  final String selectedOption;
  final bool isDisabled;
  final void Function(String) onSelected;

  const AppChoiceChip({
    super.key,
    required this.option,
    required this.selectedOption,
    required this.onSelected,
    this.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      disabledColor: Theme.of(context).colorScheme.surface,

      showCheckmark: false,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
      label: Text(
        option,
        style: TextStyle(
          fontSize: AppFontSizes.bodyLarge,
          color: selectedOption == option
              ? Theme.of(context).colorScheme.primary
              : Theme.of(context).colorScheme.inverseSurface,
        ),
      ),
      selected: selectedOption == option,
      selectedColor: Theme.of(context).colorScheme.primary.withAlpha(51),
      onSelected: isDisabled
          ? null
          : (bool selected) {
              if (selected) {
                onSelected(option);
              }
            },
    );
  }
}

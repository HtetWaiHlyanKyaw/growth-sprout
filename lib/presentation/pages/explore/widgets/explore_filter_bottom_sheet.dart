import 'package:flutter/material.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_spacings.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/buttons/filled_and_outlined_button_group.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/chips/AppChoiceChip.dart';

class ExploreFilterBottomSheet extends StatefulWidget {
  const ExploreFilterBottomSheet({super.key});

  @override
  State<ExploreFilterBottomSheet> createState() =>
      _ExploreFilterBottomSheetState();
}

class _ExploreFilterBottomSheetState extends State<ExploreFilterBottomSheet> {
  String selectedPriceType = 'All';
  RangeValues selectedPriceRange = const RangeValues(0, 100);
  double selectedRating = 1;
  String selectedDuration = '<1 hour';

  final List<String> priceOptions = ['All', 'Free', 'Paid'];
  final List<String> durationOptions = [
    '<1 hour',
    '1–3 hours',
    '3–6 hours',
    '6+ hours',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacings.lg,
        vertical: AppSpacings.xl,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Filter Courses",
              style: Theme.of(context).textTheme.labelLarge,
            ),

            SizedBox(height: AppSpacings.md),
            _buildSection(
              'Price',
              Wrap(
                spacing: 10,
                children: priceOptions.map((price) {
                  return AppChoiceChip(
                    option: price,
                    selectedOption: selectedPriceType,
                    onSelected: (_) =>
                        setState(() => selectedPriceType = price),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            // PRICE RANGE SLIDER
            if (selectedPriceType == 'Paid' || selectedPriceType == 'All') ...[
              _buildSection(
                'Price range',
                RangeSlider(
                  values: selectedPriceRange,
                  min: 0,
                  max: 500,
                  divisions: 100,
                  labels: RangeLabels(
                    '\$${selectedPriceRange.start.round()}',
                    '\$${selectedPriceRange.end.round()}',
                  ),
                  onChanged: (values) {
                    setState(() => selectedPriceRange = values);
                  },
                ),
              ),
            ],
            const SizedBox(height: 20),

            // RATING SLIDER
            _buildSection(
              'Rating',

              Slider(
                value: selectedRating,
                min: 1,
                max: 5,
                divisions: 4,
                label: '${selectedRating.toStringAsFixed(0)}',
                onChanged: (value) {
                  setState(() => selectedRating = value);
                },
              ),
            ),
            const SizedBox(height: 20),

            // DURATION CHOICE
            _buildSection(
              'Duration',
              Wrap(
                spacing: 10,
                children: durationOptions.map((duration) {
                  return AppChoiceChip(
                    option: duration,
                    selectedOption: selectedDuration,
                    onSelected: (_) =>
                        setState(() => selectedDuration = duration),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: AppSpacings.sectionSpacing),
            FilledAndOutlinedButtonGroup(
              filledTitle: 'Apply',
              outlinedTitle: 'Reset',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String label, Widget widget) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        SizedBox(height: AppSpacings.sm),
        widget,
      ],
    );
  }
}

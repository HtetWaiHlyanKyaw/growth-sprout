import 'package:flutter/material.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_spacings.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/course_detail/widgets/course_detail_outline_list_view.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/buttons/filled_and_outlined_button_group.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/section_heading.dart';

class ExploreSortBottomSheet extends StatefulWidget {
  const ExploreSortBottomSheet({super.key});

  @override
  State<ExploreSortBottomSheet> createState() => _ExploreSortBottomSheetState();
}

class _ExploreSortBottomSheetState extends State<ExploreSortBottomSheet> {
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
            Text("Sort Courses", style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 20),

            const Text(
              "Price",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Wrap(
              spacing: 10,
              children: priceOptions.map((price) {
                return ChoiceChip(
                  label: Text(price),
                  selected: selectedPriceType == price,
                  onSelected: (_) => setState(() => selectedPriceType = price),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            // PRICE RANGE SLIDER
            if (selectedPriceType == 'Paid' || selectedPriceType == 'All') ...[
              const Text(
                "Price Range (\$)",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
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
              const SizedBox(height: 20),
            ],

            // RATING SLIDER
            const Text(
              "Rating (stars and above)",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Slider(
              value: selectedRating,
              min: 1,
              max: 5,
              divisions: 4,
              label: '${selectedRating.toStringAsFixed(1)}+',
              onChanged: (value) {
                setState(() => selectedRating = value);
              },
            ),
            const SizedBox(height: 20),

            // DURATION CHOICE
            const Text(
              "Duration",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Wrap(
              spacing: 10,
              children: durationOptions.map((duration) {
                return ChoiceChip(
                  label: Text(duration),
                  selected: selectedDuration == duration,
                  onSelected: (_) =>
                      setState(() => selectedDuration = duration),
                );
              }).toList(),
            ),
            const SizedBox(height: 40),
            FilledAndOutlinedButtonGroup(
              filledTitle: 'Apply',
              outlinedTitle: 'Reset',
            ),
          ],
        ),
      ),
    );
  }
}

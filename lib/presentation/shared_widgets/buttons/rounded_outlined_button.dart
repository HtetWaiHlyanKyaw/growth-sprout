import 'package:flutter/material.dart';

import '../../../core/constants/app_font_sizes.dart';

class RoundedOutlinedButton extends StatelessWidget {
  final String title;
  final void Function()? onPressed;
  final Color? color;
  final bool isLoading;

  const RoundedOutlinedButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.color,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: BorderSide(
            color: color ?? Theme.of(context).colorScheme.primary,
          ),
        ),
        onPressed: isLoading ? () {} : onPressed,
        child: isLoading
            ? Center(child: CircularProgressIndicator(color: Colors.red))
            : Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  title,
                  style: TextStyle(
                    color: color ?? Theme.of(context).colorScheme.primary,
                    fontSize: AppFontSizes.large,
                    fontFamily: 'Manrope',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
      ),
    );
  }
}

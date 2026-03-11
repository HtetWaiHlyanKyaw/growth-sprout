import 'package:flutter/material.dart';

import '../../../core/constants/app_font_sizes.dart';

class RoundedFilledButton extends StatelessWidget {
  final String title;
  final void Function()? onPressed;
  final Color? color;
  const RoundedFilledButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: color ?? Theme.of(context).colorScheme.primary,
        ),
        onPressed: onPressed,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: onPressed == null
              ? CircularProgressIndicator()
              : Text(
                  title,
                  style: TextStyle(
                    color: Colors.white,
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

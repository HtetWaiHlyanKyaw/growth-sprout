import 'package:flutter/material.dart';

class ErrorSnackbar extends StatelessWidget {
  final String text;
  const ErrorSnackbar({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return SnackBar(
      content: Text(text, style: TextStyle(color: Colors.white)),
      backgroundColor: Colors.red.shade400,
    );
  }
}

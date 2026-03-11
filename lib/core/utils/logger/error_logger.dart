import 'package:flutter/foundation.dart';

class ErrorLogger {
  // Network image error
  static void logImageError({
    required String imageUrl,
    required Object error,
    StackTrace? stackTrace,
  }) {
    debugPrint('-----Image Load Error-----');
    debugPrint('URL: $imageUrl');
    debugPrint('Error: $error');
    if (stackTrace != null) debugPrint('StackTrace: $stackTrace');
  }
}

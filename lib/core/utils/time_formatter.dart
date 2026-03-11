String formatIntSecToMinAndSec(int seconds) {
  final minutes = seconds ~/ 60;
  final remainingSeconds = seconds % 60;

  if (minutes > 0) {
    if (remainingSeconds <= 0) {
      return '${minutes}m';
    }
    return '${minutes}m ${remainingSeconds}s';
  } else {
    return '${remainingSeconds}s';
  }
}

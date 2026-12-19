// this code is AI generated
class CustomTimer {
  final Stopwatch _stopwatch = Stopwatch();

  // Start the timer
  void start() {
    _stopwatch.start();
  }

  // Pause the timer
  void pause() {
    _stopwatch.stop();
  }

  // Reset the timer
  void reset() {
    _stopwatch.reset();
  }

  // Get elapsed time
  Duration get elapsed => _stopwatch.elapsed;

  // Get elapsed seconds
  int get seconds => elapsed.inSeconds;

  // Get elapsed minutes
  int get minutes => elapsed.inMinutes;

  // Check whether the timer is running
  bool get isRunning => _stopwatch.isRunning;

  // Format time as HH:MM:SS
  String get formattedTime {
    String twoDigits(int n) => n.toString().padLeft(2, '0');

    final hours = twoDigits(elapsed.inHours);
    final minutes = twoDigits(elapsed.inMinutes.remainder(60));
    final seconds = twoDigits(elapsed.inSeconds.remainder(60));

    return '$hours:$minutes:$seconds';
  }
}

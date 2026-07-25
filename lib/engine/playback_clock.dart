import 'dart:core';

class PlaybackClock {
  final Stopwatch _stopwatch = Stopwatch();

  void start() {
    _stopwatch
      ..reset()
      ..start();
  }

  void stop() {
    _stopwatch.stop();
  }

  void reset() {
    _stopwatch
      ..stop()
      ..reset();
  }

  int get elapsedMilliseconds => _stopwatch.elapsedMilliseconds;

  int get elapsedMicroseconds => _stopwatch.elapsedMicroseconds;

  bool get isRunning => _stopwatch.isRunning;
}
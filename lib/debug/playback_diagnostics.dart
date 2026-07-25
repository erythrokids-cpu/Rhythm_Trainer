class PlaybackDiagnostics {
  int eventCount = 0;

  double? _lastTimeMs;

  double minInterval = double.infinity;
  double maxInterval = 0;

  double sumIntervals = 0;

  void registerEvent(double timeMs) {
    if (_lastTimeMs != null) {
      final dt = timeMs - _lastTimeMs!;

      if (dt < minInterval) {
        minInterval = dt;
      }

      if (dt > maxInterval) {
        maxInterval = dt;
      }

      sumIntervals += dt;
    }

    _lastTimeMs = timeMs;
    eventCount++;
  }

  double get averageInterval {
    if (eventCount <= 1) return 0;
    return sumIntervals / (eventCount - 1);
  }

  void printReport() {
    if (eventCount < 2) return;

    print(
      "[DIAG] "
      "events=$eventCount "
      "avg=${averageInterval.toStringAsFixed(2)}ms "
      "min=${minInterval.toStringAsFixed(2)}ms "
      "max=${maxInterval.toStringAsFixed(2)}ms",
    );
  }

  void reset() {
    eventCount = 0;
    _lastTimeMs = null;
    minInterval = double.infinity;
    maxInterval = 0;
    sumIntervals = 0;
  }
}
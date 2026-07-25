class TimelineRecorder {
  final List<String> _rows = [];

  void record({
    required int index,
    required double scheduledMs,
    required double actualMs,
  }) {
    final error = actualMs - scheduledMs;

    _rows.add(
      "#${index.toString().padLeft(3)}  "
      "plan=${scheduledMs.toStringAsFixed(2)}  "
      "fact=${actualMs.toStringAsFixed(2)}  "
      "err=${error >= 0 ? "+" : ""}${error.toStringAsFixed(2)}",
    );
  }

  void printReport() {
    print("========== TIMELINE ==========");

    for (final row in _rows) {
      print(row);
    }

    print("==============================");
  }

  void clear() {
    _rows.clear();
  }
}
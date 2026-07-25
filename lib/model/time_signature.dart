class TimeSignature {
  final int beatsPerBar;
  final int beatUnit;

  const TimeSignature({
    required this.beatsPerBar,
    required this.beatUnit,
  });

  double get wholeNotesPerBar => beatsPerBar / beatUnit;
}
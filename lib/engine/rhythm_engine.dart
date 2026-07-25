import '../model/rhythm_pattern.dart';
import '../model/tempo_reference.dart';

class RhythmEngine {
  static double cycleDurationMs(
    RhythmPattern pattern,
    double bpm,
  ) {
    final beatDuration = 60000.0 / bpm;

    final beatsPerWhole =
        pattern.tempoReference.unitsPerWholeNote;

    final wholeNoteDuration =
        beatDuration * beatsPerWhole;

    final barDuration =
        wholeNoteDuration *
        pattern.timeSignature.wholeNotesPerBar;

    return barDuration * pattern.cycleLength;
  }
}
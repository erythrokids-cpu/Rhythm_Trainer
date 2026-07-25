import 'event_role.dart';
import 'rhythm_event.dart';
import 'rhythm_pattern.dart';
import 'tempo_reference.dart';
import 'time_signature.dart';

class RhythmLibrary {
  static const commonTime = TimeSignature(
    beatsPerBar: 4,
    beatUnit: 4,
  );

  static final sonClave = RhythmPattern(
    id: "son_clave",
    name: "Son Clave",
    timeSignature: commonTime,
    cycleLength: 1,
    tempoReference: TempoReference.quarter,
    events: const [
      RhythmEvent(
        phase: 0.0000,
        role: EventRole.accent,
      ),
      RhythmEvent(
        phase: 0.1875,
      ),
      RhythmEvent(
        phase: 0.3750,
      ),
      RhythmEvent(
        phase: 0.6250,
        role: EventRole.accent,
      ),
      RhythmEvent(
        phase: 0.7500,
      ),
    ],
  );

  static final bossaClave = RhythmPattern(
    id: "bossa_clave",
    name: "Bossa Clave",
    timeSignature: commonTime,
    cycleLength: 1,
    tempoReference: TempoReference.quarter,
    events: const [
      RhythmEvent(
        phase: 0.0000,
        role: EventRole.accent,
      ),
      RhythmEvent(
        phase: 0.1875,
      ),
      RhythmEvent(
        phase: 0.3750,
      ),
      RhythmEvent(
        phase: 0.6250,
        role: EventRole.accent,
      ),
      RhythmEvent(
        phase: 0.8125,
      ),
    ],
  );

  static final all = [
    sonClave,
    bossaClave,
  ];
}
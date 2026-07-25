import 'rhythm_event.dart';
import 'tempo_reference.dart';
import 'time_signature.dart';

class RhythmPattern {
  final String id;

  final String name;

  /// Музыкальный размер.
  final TimeSignature timeSignature;

  /// Количество тактов в цикле.
  final int cycleLength;

  /// Какая длительность соответствует BPM.
  final TempoReference tempoReference;

  /// События цикла.
  final List<RhythmEvent> events;

  const RhythmPattern({
    required this.id,
    required this.name,
    required this.timeSignature,
    required this.cycleLength,
    required this.tempoReference,
    required this.events,
  });
}
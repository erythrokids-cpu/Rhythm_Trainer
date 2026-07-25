import 'event_role.dart';

class RhythmEvent {
  /// Положение события внутри цикла.
  /// 0.0 = начало, 1.0 = конец цикла.
  final double phase;

  /// Роль события.
  final EventRole role;

  const RhythmEvent({
    required this.phase,
    this.role = EventRole.normal,
  });
}
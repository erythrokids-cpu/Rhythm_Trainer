import '../model/rhythm_event.dart';
import '../model/rhythm_pattern.dart';
import 'rhythm_engine.dart';

class ScheduledEvent {
  final RhythmEvent event;

  final double timeMs;

  const ScheduledEvent({
    required this.event,
    required this.timeMs,
  });
}

class Schedule {
  final double cycleDurationMs;

  final List<ScheduledEvent> events;

  const Schedule({
    required this.cycleDurationMs,
    required this.events,
  });
}

class Scheduler {
  static Schedule build(
    RhythmPattern pattern,
    double bpm,
  ) {
    final duration = RhythmEngine.cycleDurationMs(
      pattern,
      bpm,
    );

    final events = pattern.events.map((event) {
      return ScheduledEvent(
        event: event,
        timeMs: event.phase * duration,
      );
    }).toList();

    return Schedule(
      cycleDurationMs: duration,
      events: events,
    );
  }
}
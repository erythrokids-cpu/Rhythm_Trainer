import 'dart:async';

import '../debug/timeline_recorder.dart';
import '../output/audio_output.dart';
import 'scheduler.dart';

class PlaybackEngine {
  Schedule? _schedule;

  AudioOutput? _output;

  final Stopwatch _clock = Stopwatch();

  final TimelineRecorder _timeline = TimelineRecorder();

  bool _running = false;

  Future<void>? _loopFuture;

  Future<void> play({
    required Schedule schedule,
    required AudioOutput output,
  }) async {
    stop();

    _schedule = schedule;
    _output = output;

    _timeline.clear();

    _clock
      ..reset()
      ..start();

    _running = true;

    _loopFuture = _loop();
  }

  Future<void> _loop() async {
    final schedule = _schedule!;
    final output = _output!;

    final events = schedule.events;
    final cycle = schedule.cycleDurationMs;

    while (_running) {
      final cycleStart =
          _clock.elapsedMicroseconds / 1000.0;

      for (var i = 0; i < events.length && _running; i++) {
        final event = events[i];

        while (_running) {
          final now =
              (_clock.elapsedMicroseconds / 1000.0) -
                  cycleStart;

          final remaining = event.timeMs - now;

          if (remaining <= 0) break;

          if (remaining > 8) {
            await Future.delayed(
              Duration(
                milliseconds: (remaining - 2).floor(),
              ),
            );
          } else {
            await Future.delayed(
              const Duration(
                microseconds: 200,
              ),
            );
          }
        }

        if (!_running) break;

        final actual =
            (_clock.elapsedMicroseconds / 1000.0) -
                cycleStart;

        output.play(event.event.role);

        _timeline.record(
          index: i,
          scheduledMs: event.timeMs,
          actualMs: actual,
        );
      }

      while (_running) {
        final elapsed =
            (_clock.elapsedMicroseconds / 1000.0) -
                cycleStart;

        final remain = cycle - elapsed;

        if (remain <= 0) break;

        if (remain > 8) {
          await Future.delayed(
            Duration(
              milliseconds: (remain - 2).floor(),
            ),
          );
        } else {
          await Future.delayed(
            const Duration(
              microseconds: 200,
            ),
          );
        }
      }
    }
  }

  void stop() {
    _running = false;

    _clock.stop();

    _timeline.printReport();
  }
}
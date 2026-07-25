import '../output/audio_output.dart';
import 'playback_engine.dart';
import 'scheduler.dart';

class Transport {
  final PlaybackEngine _playbackEngine = PlaybackEngine();

  Future<void> start({
    required Schedule schedule,
    required AudioOutput output,
  }) async {
    await _playbackEngine.play(
      schedule: schedule,
      output: output,
    );
  }

  void stop() {
    _playbackEngine.stop();
  }
}
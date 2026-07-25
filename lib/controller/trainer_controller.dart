import '../engine/playback_state.dart';
import '../engine/scheduler.dart';
import '../engine/transport.dart';
import '../model/rhythm_library.dart';
import '../model/rhythm_pattern.dart';
import '../output/native_audio_output.dart';

class TrainerController {
  RhythmPattern selectedPattern = RhythmLibrary.sonClave;

  double bpm = 90;

  PlaybackState playbackState = PlaybackState.stopped;

  final Transport transport = Transport();

  final NativeAudioOutput output = NativeAudioOutput();

  TrainerController();

  void selectPattern(RhythmPattern pattern) {
    selectedPattern = pattern;
  }

  void setBpm(double value) {
    bpm = value;
  }

  Schedule get schedule =>
      Scheduler.build(selectedPattern, bpm);

  Future<void> play() async {
    await output.init();

    playbackState = PlaybackState.playing;

    await transport.start(
      schedule: schedule,
      output: output,
    );
  }

  void stop() {
    playbackState = PlaybackState.stopped;

    transport.stop();
  }

  Future<void> dispose() async {
    await output.dispose();
  }

  bool get isPlaying =>
      playbackState == PlaybackState.playing;
}
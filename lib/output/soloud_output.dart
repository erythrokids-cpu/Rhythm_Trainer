import 'package:rhythm_native_audio/rhythm_native_audio.dart';

import 'audio_output.dart';
import '../model/event_role.dart';

class SoloudOutput implements AudioOutput {
  @override
  Future<void> init() async {
    await RhythmNativeAudio.init();
  }

  @override
  Future<void> play(EventRole role) async {
    // Пока движок AudioTrack только создаётся.
    // В 0029 здесь появится:
    //
    // accent -> id = 1
    // normal -> id = 0
  }

  @override
  Future<void> dispose() async {
    await RhythmNativeAudio.dispose();
  }
}
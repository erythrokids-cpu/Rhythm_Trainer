import 'package:audioplayers/audioplayers.dart';

class AudioEngine {

  final AudioPlayer _player = AudioPlayer();

  Future<void> playClick() async {

    await _player.stop();

    await _player.play(
      AssetSource('audio/click.wav'),
    );

  }

}
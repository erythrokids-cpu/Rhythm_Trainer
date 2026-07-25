import 'package:audioplayers/audioplayers.dart';

import 'audio_output.dart';
import '../audio/sample_bank.dart';
import '../model/event_role.dart';

class SampleOutput implements AudioOutput {
  final SampleBank bank = const SampleBank();

  static const int poolSize = 8;

  final List<AudioPlayer> _players = [];

  int _nextPlayer = 0;

  @override
  Future<void> init() async {
    if (_players.isNotEmpty) {
      return;
    }

    for (int i = 0; i < poolSize; i++) {
      final player = AudioPlayer();

      await player.setPlayerMode(
        PlayerMode.lowLatency,
      );

      _players.add(player);
    }
  }

  @override
  Future<void> play(EventRole role) async {
    final player = _players[_nextPlayer];

    _nextPlayer++;

    if (_nextPlayer >= _players.length) {
      _nextPlayer = 0;
    }

    await player.stop();

    await player.play(
      AssetSource(
        bank.fileFor(role),
      ),
    );
  }

  @override
  Future<void> dispose() async {
    for (final player in _players) {
      await player.dispose();
    }

    _players.clear();
  }
}
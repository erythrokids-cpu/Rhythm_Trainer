import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart';

import '../model/event_role.dart';
import 'audio_output.dart';
import 'package:rhythm_native_audio/rhythm_native_audio.dart';

class NativeAudioOutput implements AudioOutput {
  bool _initialized = false;

  static const _assets = AssetBundle.rootBundle;

  Future<String> _copyAssetToTemp(String assetName) async {
    final data = await _assets.load(assetName);

    final bytes = data.buffer.asUint8List();

    final tempDir = Directory.systemTemp;

    final file = File('${tempDir.path}/${assetName.split('/').last}');

    await file.writeAsBytes(
      bytes,
      flush: true,
    );

    return file.path;
  }

  @override
  Future<void> init() async {
    if (_initialized) return;

    await RhythmNativeAudio.init();

    final clickPath =
        await _copyAssetToTemp(
      'assets/audio/click.wav',
    );

    final accentPath =
        await _copyAssetToTemp(
      'assets/audio/accent.wav',
    );

    await RhythmNativeAudio.loadSample(
      id: 0,
      path: clickPath,
    );

    await RhythmNativeAudio.loadSample(
      id: 1,
      path: accentPath,
    );

    _initialized = true;
  }

  @override
  Future<void> play(EventRole role) async {
    if (!_initialized) {
      await init();
    }

    switch (role) {
      case EventRole.normal:
        await RhythmNativeAudio.play(0);
        break;

      case EventRole.accent:
        await RhythmNativeAudio.play(1);
        break;
    }
  }

  @override
  Future<void> dispose() async {
    await RhythmNativeAudio.dispose();
    _initialized = false;
  }
}
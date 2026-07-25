import '../model/event_role.dart';

abstract class AudioOutput {
  Future<void> init();

  Future<void> play(EventRole role);

  Future<void> dispose();
}
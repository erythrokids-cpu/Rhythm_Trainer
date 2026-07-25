import '../model/event_role.dart';

abstract class AudioBackend {
  Future<void> initialize();

  Future<void> preload();

  void play(EventRole role);

  Future<void> dispose();
}
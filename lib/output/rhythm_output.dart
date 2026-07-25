import '../model/event_role.dart';

abstract class RhythmOutput {

  Future<void> play(EventRole role);

}
import '../model/event_role.dart';

class SampleBank {
  const SampleBank();

  static const String click = "audio/click.wav";
  static const String accent = "audio/accent.wav";

  String fileFor(EventRole role) {
    switch (role) {
      case EventRole.normal:
        return click;

      case EventRole.accent:
        return accent;
    }
  }
}
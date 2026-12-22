import 'package:lux/lux_core.dart';

class AudioBibleChapter {
  final Uri uri;
  final Map<Reference, AudioBibleVerseTiming> timings;
  final DateTime? expirationTime;

  AudioBibleChapter({required this.uri, required this.timings, this.expirationTime});

  bool get isExpired => expirationTime?.isBefore(DateTime.now()) ?? false;
}

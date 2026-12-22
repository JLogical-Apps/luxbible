import 'package:lux/lux.dart';
import 'package:utils_core/utils_core.dart';

class AudioBibleChapterLoader {
  final Map<BibleTranslation, Map<Reference, AudioBibleVerseTiming>> hostedTimings;

  final chapters = <(BibleTranslation, ChapterReference), AudioBibleChapter>{};

  AudioBibleChapterLoader({required this.hostedTimings});

  AudioBibleChapter? getLoadedChapter(BibleTranslation translation, ChapterReference reference) =>
      switch (translation.audioSource) {
        HostedAudioBibleSource() => getHostedChapter(translation, reference),
        YouVersionAudioBibleSource() => switch (chapters[(translation, reference)]) {
          final chapter? when !chapter.isExpired => chapter,
          _ => null,
        },
        null => null,
      };

  Future<AudioBibleChapter> load(BibleTranslation translation, ChapterReference reference) async =>
      getLoadedChapter(translation, reference) ??
      switch (translation.audioSource) {
        YouVersionAudioBibleSource(:final stableId) =>
          chapters[(translation, reference)] = await YouVersion.fetchAudioChapter(
            stableId: stableId,
            chapterReference: reference,
          ),
        _ => throw StateError('$translation has no audio for ${reference.osisId()}'),
      };

  Future<void> preload(BibleTranslation translation, ChapterReference reference) async {
    if (!translation.hasAudioBible) return;

    try {
      await load(translation, reference);
    } catch (_) {
      // Playing the chapter loads it again and reports the failure then.
    }
  }

  AudioBibleChapter getHostedChapter(BibleTranslation translation, ChapterReference reference) {
    final timings = hostedTimings[translation] ?? {};
    return AudioBibleChapter(
      uri: Uri.https(
        'audio.luxbible.app',
        'bible/${translation.title().toLowerCase()}/${reference.book.osisId()}_${reference.chapterNum}.mp3',
      ),
      timings: reference.references.mapToMap((reference) => MapEntry(reference, timings[reference])).withoutNullValues,
    );
  }
}

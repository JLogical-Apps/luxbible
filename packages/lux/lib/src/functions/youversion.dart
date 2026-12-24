import 'package:collection/collection.dart';
import 'package:dio/dio.dart';
import 'package:lux/lux.dart';
import 'package:utils_core/utils_core.dart';
import 'package:xml/xml.dart';

class YouVersion {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.youversion.com',
      headers: {'x-yvp-app-key': 'UIFrcghkECmF1yy9KNy7akj073UqDcodMPk2eJa0BDpr6TDt'},
    ),
  )..interceptors.add(LogInterceptor(responseBody: false));

  static Future<Chapter> fetchChapter({required int bibleId, required ChapterReference chapterReference}) async {
    final response = await dio.get(
      '/v1/bibles/$bibleId/passages/${chapterReference.usxId()}',
      queryParameters: {'format': 'html', 'include_headings': true, 'include_notes': true},
    );

    final content = response.data['content'] as String;
    final root = XmlDocument.parse(content).rootElement;
    return XmlBibleParser.parse(
      root.childElements,
      getVerseNumbers: (element) => element.classNames.has('yv-v')
          ? (
              verseNum: int.parse(element.getAttribute('v')!),
              endVerseNum: element.getAttribute('ev')?.mapIfNonNull(int.parse),
            )
          : null,
      shouldIgnore: (element) => element.classNames.has('yv-vlbl'),
      buildFootnote: (element) => element.classNames.has('yv-n') ? UsxUtils.noteToMarkdown(element) : null,
      isRedLetters: (element) => element.classNames.has('wj'),
      isItalic: (element) => element.classNames.has('it'),
      isUppercase: (element) => element.classNames.has('sc'),
      getParagraphStyle: (element) => element.classNames.firstWhereOrNull((className) => !className.startsWith('yv-')),
      buildSectionText: (element) => element.children
          .where(
            (node) => switch (node) {
              XmlElement() => node.getAttribute('class')?.startsWith('yv-') != true,
              _ => true,
            },
          )
          .map(
            (node) => switch (node) {
              XmlText(:final value) => value,
              XmlElement() => node.innerText,
              _ => '',
            },
          )
          .join(),
      buildText: (text) => text,
    );
  }

  static Future<AudioBibleChapter> fetchAudioChapter({
    required String stableId,
    required ChapterReference chapterReference,
  }) async {
    // Recordings are looked up by stable ID because their regular IDs change between responses.
    // The audio endpoints occasionally return a 500 that succeeds when requested again.
    final recordings = await dio.getWithRetry('/v1/audio-bibles', queryParameters: {'stable_ids[]': stableId});
    final recording = switch (recordings.data) {
      {'data': [final Map<String, dynamic> recording, ...]} => recording,
      _ => throw StateError('Audio recording $stableId is unavailable'),
    };

    final response = await dio.getWithRetry(
      '/v1/audio-bibles/${recording['id']}/books/${chapterReference.book.usxCode()}/chapters/${chapterReference.chapterNum}',
    );
    final sources = (response.data['playback_sources'] as List).cast<Map<String, dynamic>>();
    final timings = (response.data['timings'] as List? ?? []).cast<Map<String, dynamic>>();

    return AudioBibleChapter(
      uri: Uri.parse(sources.firstWhere((source) => source['format'] == 'mp3')['url']),
      timings: timings.mapToMap(
        (timing) => MapEntry(
          chapterReference.getReference(int.parse((timing['passage_id'] as String).split('.').last)),
          AudioBibleVerseTiming(
            start: Duration(milliseconds: timing['start_ms']),
            end: Duration(milliseconds: timing['end_ms']),
          ),
        ),
      ),
      // The MP3 URL is temporary and only works for as long as the response may be cached.
      expirationTime: DateTime.now().add(response.maxAge ?? .zero),
    );
  }
}

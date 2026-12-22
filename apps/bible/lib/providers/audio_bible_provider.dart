import 'dart:async';

import 'package:audio_service/audio_service.dart';
import 'package:bible/providers/audio_bible_timings_provider.dart';
import 'package:bible/providers/user_provider.dart';
import 'package:bible/services/audio_bible_chapter_loader.dart';
import 'package:bible/services/audio_bible_handler.dart';
import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:lux/lux.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:utils_core/utils_core.dart';

part 'audio_bible_provider.freezed.dart';
part 'audio_bible_provider.g.dart';

enum AudioBibleContext { bible, plan }

@freezed
sealed class AudioBibleContextState with _$AudioBibleContextState {
  const AudioBibleContextState._();

  const factory AudioBibleContextState({
    required BibleTranslation translation,
    required ChapterPassage passage,
    AudioBibleChapter? chapter,
  }) = _AudioBibleContextState;

  Map<Reference, AudioBibleVerseTiming> get timings => this.chapter?.timings ?? {};

  Duration get startPosition => passage.getAudioStartPosition(timings);
  Duration? get clipEnd => passage.isWholeChapter ? null : passage.getLastAudioTiming(timings)?.end;
  Duration? getEndPosition(Duration? duration) => clipEnd ?? duration;

  Reference? getReferenceAtPosition(Duration position) =>
      timings.getReferenceAtPosition(passage: passage, position: position);

  // The first verse is emphasized during a chapter introduction, so its start includes the introduction.
  Duration getVerseStartPosition(Duration position) => switch (timings[getReferenceAtPosition(position)]) {
    null => position,
    final timing when timing == passage.getFirstAudioTiming(timings) => startPosition,
    final timing => timing.start,
  };
}

class AudioBibleState {
  final Map<AudioBibleContext, AudioBibleContextState> sessions;
  final AudioBibleContext? activeContext;
  final bool isPlayPending;
  final DateTime? timerEndTime;

  const AudioBibleState({this.sessions = const {}, this.activeContext, this.isPlayPending = false, this.timerEndTime});

  AudioBibleContextState? get activeSession => sessions[activeContext];
  AudioBibleContextState? getSessionFor(AudioBibleContext context) => sessions[context];

  AudioBibleState copyWith({
    Map<AudioBibleContext, AudioBibleContextState>? sessions,
    AudioBibleContext? activeContext,
    bool clearActiveContext = false,
    bool? isPlayPending,
    DateTime? timerEndTime,
    bool clearTimerEndTime = false,
  }) => AudioBibleState(
    sessions: sessions ?? this.sessions,
    activeContext: clearActiveContext ? null : activeContext ?? this.activeContext,
    isPlayPending: isPlayPending ?? this.isPlayPending,
    timerEndTime: clearTimerEndTime ? null : timerEndTime ?? this.timerEndTime,
  );
}

@Riverpod(keepAlive: true)
AudioBibleHandler? audioBibleHandler(Ref ref) => null;

@Riverpod(keepAlive: true)
AudioBibleChapterLoader audioBibleChapterLoader(Ref ref) =>
    AudioBibleChapterLoader(hostedTimings: ref.watch(audioBibleTimingsProvider));

@riverpod
Stream<Duration> audioBiblePosition(Ref ref) {
  final handler = ref.watch(audioBibleHandlerProvider);
  return handler == null
      ? .empty()
      : handler.player.createPositionStream(
          steps: 1,
          minPeriod: Duration(milliseconds: 16),
          maxPeriod: Duration(milliseconds: 16),
        );
}

@riverpod
AudioBibleContextState? audioBible(Ref ref, {required AudioBibleContext context}) =>
    ref.watch(audioBibleControllerProvider.select((state) => state.getSessionFor(context)));

@Riverpod(keepAlive: true)
class AudioBibleController extends _$AudioBibleController {
  final positions = <AudioBibleContext, Duration>{};

  final spokenReferenceSubjects = AudioBibleContext.values.mapToMap(
    (context) => MapEntry(context, BehaviorSubject<Reference?>.seeded(null)),
  );
  final completionSubjects = AudioBibleContext.values.mapToMap(
    (context) => MapEntry(context, PublishSubject<ChapterPassage>()),
  );
  final errorSubject = BehaviorSubject<Object?>.seeded(null);

  StreamSubscription<PlayerState>? playerStateSubscription;
  StreamSubscription<PlayerException>? errorSubscription;
  StreamSubscription<Duration>? positionSubscription;

  Timer? timer;
  Object? currentLoad;

  AudioBibleHandler? get handler => ref.read(audioBibleHandlerProvider);
  AudioPlayer? get player => handler?.player;

  @override
  AudioBibleState build() {
    playerStateSubscription = player?.playerStateStream.listen(handlePlayerState);
    errorSubscription = player?.errorStream.listen(handlePlayerError);
    positionSubscription = player?.positionStream.listen(handlePosition);

    ref.listen(
      userProvider.select((user) => user.audio.speed),
      (_, speed) => handler?.setSpeed(speed),
      fireImmediately: true,
    );

    ref.onDispose(() {
      playerStateSubscription?.cancel();
      errorSubscription?.cancel();
      positionSubscription?.cancel();
      timer?.cancel();

      for (var subject in <Subject>[...spokenReferenceSubjects.values, ...completionSubjects.values]) {
        subject.close();
      }

      errorSubject.close();
    });

    return const AudioBibleState();
  }

  ValueStream<Reference?> spokenReferences(AudioBibleContext context) => spokenReferenceSubjects[context]!;

  Stream<ChapterPassage> completions(AudioBibleContext context) => completionSubjects[context]!;

  ValueStream<Object?> get errors => errorSubject;
  Object? get error => errorSubject.value;

  bool get isPlayRequested => state.isPlayPending || player?.playing == true;

  Future<bool> play({required AudioBibleContext context, required ChapterPassage passage}) async {
    if (handler == null) return false;

    final translation = ref.read(userProvider).getTranslationFor(passage.chapter.book);
    if (!translation.hasAudioBible) {
      return false;
    }

    final session = state.getSessionFor(context);
    final isSamePassage = session?.translation == translation && session?.passage == passage;
    final isCurrent = state.activeContext == context && isSamePassage && error == null;
    if (isCurrent && state.isPlayPending) {
      return true;
    }

    final position = player?.position ?? .zero;
    final chapter = isCurrent ? session?.chapter : null;
    final hasFinished =
        chapter != null &&
        (player?.processingState == .completed || passage.hasReachedAudioEnd(position, chapter.timings));

    if (chapter != null && !chapter.isExpired) {
      if (hasFinished) {
        await seekTo(context: context, position: passage.getAudioStartPosition(chapter.timings));
      }
      preloadNextChapter(passage);
      await handler?.play();
      return true;
    }

    if (hasFinished || !isSamePassage) {
      positions.remove(context);
    } else if (chapter != null) {
      positions[context] = position;
    }

    await activate(context: context, translation: translation, passage: passage, shouldPlay: true);

    return error == null;
  }

  Future<bool> toggle({required AudioBibleContext context, required ChapterPassage passage}) async {
    final session = state.getSessionFor(context);
    if (state.activeContext == context && session?.passage == passage && isPlayRequested) {
      await pause(context: context);
      return true;
    }

    return play(context: context, passage: passage);
  }

  Future<void> replacePassage({required AudioBibleContext context, required ChapterPassage passage}) async {
    final session = state.getSessionFor(context);
    if (session == null) {
      return;
    }

    final translation = ref.read(userProvider).getTranslationFor(passage.chapter.book);
    if (session.translation == translation && session.passage == passage) {
      return;
    }

    positions.remove(context);

    if (state.activeContext == context && translation.hasAudioBible) {
      await activate(context: context, translation: translation, passage: passage, shouldPlay: isPlayRequested);
      return;
    }

    if (state.activeContext == context) {
      cancelLoad();
      await handler?.pause();
    }
    updateSession(context, AudioBibleContextState(translation: translation, passage: passage));
  }

  Future<void> pause({required AudioBibleContext context}) async {
    if (state.activeContext == context && state.getSessionFor(context) != null) {
      state = state.copyWith(isPlayPending: false);
      await handler?.pause();
    }
  }

  Future<void> seekTo({required AudioBibleContext context, required Duration position}) async {
    final session = state.getSessionFor(context);
    if (state.activeContext != context || session == null || session.chapter == null) {
      return;
    }

    final clampedPosition = position.clamp(.zero, player?.duration ?? .zero);
    final reference = session.getReferenceAtPosition(clampedPosition);
    await handler?.seek(clampedPosition);
    if (reference != null) {
      emitSpokenReference(context: context, reference: reference, force: true);
    }
  }

  Future<void> seekBy({required AudioBibleContext context, required Duration offset}) =>
      seekTo(context: context, position: (player?.position ?? .zero) + offset);

  Future<void> remove({required AudioBibleContext context}) async {
    final removedSession = state.getSessionFor(context);
    if (removedSession == null) {
      return;
    }

    final wasActive = state.activeContext == context;
    if (wasActive) {
      cancelLoad();
      await handler?.stop();
    }

    positions.remove(context);
    spokenReferenceSubjects[context]!.add(null);

    state = state.copyWith(sessions: {...state.sessions}..remove(context), clearActiveContext: wasActive);

    if (!wasActive) {
      return;
    }

    final nextContext = AudioBibleContext.values.firstWhereOrNull(
      (availableContext) => availableContext != context && state.getSessionFor(availableContext) != null,
    );
    final nextSession = nextContext == null ? null : state.getSessionFor(nextContext);
    if (nextContext == null || nextSession == null) {
      setTimer(null);
      return;
    }

    await activate(
      context: nextContext,
      translation: nextSession.translation,
      passage: nextSession.passage,
      shouldPlay: false,
    );
  }

  void setTimer(Duration? duration) {
    timer?.cancel();
    timer = null;

    if (duration == null) {
      state = state.copyWith(clearTimerEndTime: true);
      return;
    }

    final endTime = DateTime.now().add(duration);
    state = state.copyWith(timerEndTime: endTime);
    timer = Timer(duration, () async {
      state = state.copyWith(clearTimerEndTime: true, isPlayPending: false);
      await handler?.stop();
    });
  }

  Future<void> activate({
    required AudioBibleContext context,
    required BibleTranslation translation,
    required ChapterPassage passage,
    required bool shouldPlay,
  }) async {
    final load = Object();
    currentLoad = load;

    if (state.activeContext case final activeContext?
        when activeContext != context && state.activeSession?.chapter != null) {
      positions[activeContext] = player?.position ?? .zero;
    }

    final loader = ref.read(audioBibleChapterLoaderProvider);
    final loadedChapter = loader.getLoadedChapter(translation, passage.chapter);

    errorSubject.add(null);
    spokenReferenceSubjects[context]!.add(null);
    state = state.copyWith(
      sessions: {
        ...state.sessions,
        context: AudioBibleContextState(translation: translation, passage: passage, chapter: loadedChapter),
      },
      activeContext: context,
      isPlayPending: shouldPlay,
    );

    // Pausing between passages lets Android drop the foreground service and wake lock, so loading the next
    // passage stalls while the screen is locked. Staying in the playing state starts it once it's loaded instead.
    if (!shouldPlay || (loadedChapter == null && player?.processingState != .completed)) {
      await handler?.pause();
    }

    try {
      final chapter = loadedChapter ?? await loader.load(translation, passage.chapter);
      if (currentLoad != load) return;

      final session = AudioBibleContextState(translation: translation, passage: passage, chapter: chapter);
      final startPosition = positions[context] ?? session.startPosition;
      updateSession(context, session);

      await handler?.loadUrl(
        chapter.uri.toString(),
        MediaItem(
          id: passage.format(),
          album: translation.fullName(),
          title: passage.format(),
          artUri: (await ref.read(pathServiceProvider)?.getAssetAsFile('assets/images/lux-logo-full.png'))?.uri,
        ),
        initialPosition: startPosition,
        clipEnd: session.clipEnd,
      );
      if (currentLoad != load) return;

      positions[context] = startPosition;

      if (session.getReferenceAtPosition(startPosition) case final reference?) {
        emitSpokenReference(context: context, reference: reference, force: true);
      }

      if (state.isPlayPending) {
        preloadNextChapter(passage);
        final playback = handler?.play();
        state = state.copyWith(isPlayPending: false);
        await playback;
      }
    } on PlayerInterruptedException {
      // A newer load superseded this one, which owns the player now.
    } catch (error) {
      if (currentLoad == load) handleError(error);
    }
  }

  // Loading while the current chapter plays keeps auto-advance working on a locked phone.
  void preloadNextChapter(ChapterPassage passage) {
    if (passage.chapter.next case final nextChapter?) {
      ref
          .read(audioBibleChapterLoaderProvider)
          .preload(ref.read(userProvider).getTranslationFor(nextChapter.book), nextChapter);
    }
  }

  void cancelLoad() {
    currentLoad = null;
    state = state.copyWith(isPlayPending: false);
  }

  void handlePlayerState(PlayerState playerState) {
    if (playerState.processingState == .completed && playerState.playing) {
      completeActivePassage();
    }
  }

  void handlePlayerError(PlayerException error) {
    // Without a chapter, the failure belongs to audio that is already being replaced.
    if (state.activeSession?.chapter != null) {
      handleError(error);
    }
  }

  void handleError(Object error) {
    final context = state.activeContext;
    if (context == null) {
      return;
    }
    state = state.copyWith(isPlayPending: false);
    handler?.pause();
    errorSubject.add(error);
  }

  void handlePosition(Duration position) {
    final context = state.activeContext;
    final session = state.activeSession;
    final reference = session?.getReferenceAtPosition(position);
    final canFollow = player?.processingState != .loading && player?.processingState != .buffering;
    if (context != null && canFollow && reference != null) {
      emitSpokenReference(context: context, reference: reference);
    }
  }

  void completeActivePassage() {
    final context = state.activeContext;
    final session = state.activeSession;
    if (context == null || session == null || session.chapter == null) {
      return;
    }

    final completionSubject = completionSubjects[context]!;
    if (completionSubject.hasListener) {
      completionSubject.add(session.passage);
    } else {
      handler?.pause();
    }
  }

  void emitSpokenReference({required AudioBibleContext context, required Reference reference, bool force = false}) {
    final subject = spokenReferenceSubjects[context]!;
    if (!force && subject.valueOrNull == reference) {
      return;
    }

    subject.add(reference);
  }

  void updateSession(AudioBibleContext context, AudioBibleContextState session) {
    if (state.getSessionFor(context) == null) {
      return;
    }

    state = state.copyWith(sessions: {...state.sessions, context: session});
  }
}

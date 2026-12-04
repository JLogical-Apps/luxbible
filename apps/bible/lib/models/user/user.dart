import 'package:bible/models/annotation.dart';
import 'package:bible/models/bible_plan.dart';
import 'package:bible/models/bookmark.dart';
import 'package:bible/models/calendar_date_time.dart';
import 'package:bible/models/color_enum.dart';
import 'package:bible/models/commentary_type.dart';
import 'package:bible/models/highlight_style.dart';
import 'package:bible/models/hydrated_bible_plan_progress.dart';
import 'package:bible/models/notebook.dart';
import 'package:bible/models/notebook_file.dart';
import 'package:bible/models/reminder.dart';
import 'package:bible/models/resource_type.dart';
import 'package:bible/models/study_panel.dart';
import 'package:bible/models/user/audio_bible_configuration.dart';
import 'package:bible/models/user/copy_configuration.dart';
import 'package:bible/models/user/language.dart';
import 'package:bible/models/user/main_toolbar_configuration.dart';
import 'package:bible/models/user/message.dart';
import 'package:bible/models/user/migration.dart';
import 'package:bible/models/user/navigation_configuration.dart';
import 'package:bible/models/user/onboarding_progress.dart';
import 'package:bible/models/user/onboarding_step.dart';
import 'package:bible/models/user/text_selection_configuration.dart';
import 'package:bible/models/user/theme_layout_configuration.dart';
import 'package:bible/models/user/toolbar_preset.dart';
import 'package:bible/models/user/tutorial.dart';
import 'package:bible/models/user/verse_selection_configuration.dart';
import 'package:bible/models/whats_new_highlight.dart';
import 'package:bible/ui/widgets/interlinear_word_tile.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:lux/lux.dart';
import 'package:utils_core/utils_core.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
sealed class User with _$User {
  const User._();

  const factory User({
    required BibleTranslation translation,
    @Default(BibleTranslation.bsb) BibleTranslation studyTranslation,
    @Default(BibleTranslation.bsb) BibleTranslation audioTranslation,
    @Default(BibleTranslation.oshb) BibleTranslation oldTestamentTranslation,
    @Default(BibleTranslation.statresgnt) BibleTranslation newTestamentTranslation,
    @JsonKey(name: 'bibles') @KnownBibleTranslations() List<BibleTranslation>? compareBibles,
    @Default([]) @KnownBibleTranslations() List<BibleTranslation> recentBibles,
    @KnownCommentaryTypes() List<CommentaryType>? commentaries,
    @KnownResourceTypes() List<ResourceType>? resourceOrder,
    @ChapterPositionFromReference('lastReference')
    @Default(ChapterPosition(reference: ChapterReference(chapterNum: 1, book: BookType.genesis)))
    ChapterPosition lastPosition,
    String? currentBookmarkId,
    @ChapterPositionFromReference('viewHistory') @Default([]) List<ChapterPosition> viewHistory,
    @Default(HighlightStyle.fallback) @JsonKey(readValue: _readLastHighlightStyle) HighlightStyle lastHighlightStyle,
    @Default({}) Map<String, Bookmark> bookmarkById,
    @Default([]) List<Annotation> annotations,
    @Default([]) List<Notebook> notebooks,
    String? lastNotebookId,
    @Default(true) bool isDefaultNotebookVisible,
    @Default(MainToolbarConfiguration()) MainToolbarConfiguration mainToolbar,
    @Default(VerseSelectionConfiguration()) VerseSelectionConfiguration verseSelection,
    @Default(TextSelectionConfiguration()) TextSelectionConfiguration textSelection,
    @Default([]) List<String> searchHistory,
    @Default(InterlinearDirection.reverse) InterlinearDirection interlinearDirection,
    @Default(ThemeMode.system) ThemeMode theme,
    @Default(ThemeLayoutConfiguration()) ThemeLayoutConfiguration themeLayout,
    @Default([]) List<StudyPanel> studyPanels,
    int? studyPanelIndex,
    @Default(0.5) double studyPanelBottomPosition,
    @Default({}) @KnownTutorials() Set<Tutorial> tutorials,
    OnboardingProgress? onboarding,
    @Default({}) @KnownOnboardingTours() Set<OnboardingTour> startedOnboardingTours,
    @JsonKey(name: 'highlightStyles') List<(HighlightStyle, String label)>? highlightStyleOverrides,
    @JsonKey(name: 'planProgressByType') @Default({}) Map<String, BiblePlanProgress> planProgressById,
    Reminder? verseOfTheDayReminder,
    @Default(AudioBibleConfiguration()) AudioBibleConfiguration audio,
    Migration? latestMigration,
    @Default({}) Set<Message> messages,
    @Default(0) int activeDayCount,
    CalendarDateTime? lastActiveDate,
    @JsonKey(readValue: _readLastReviewRequestDate) CalendarDateTime? lastReviewRequestDate,
    @Default(CopyConfiguration()) CopyConfiguration copy,
    @Default(NavigationConfiguration()) NavigationConfiguration navigation,
    String? lastSeenWhatsNewVersion,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  List<BibleTranslation> get compareBiblesOrDefault => compareBibles ?? getDefaultBibleTranslations(.device);
  List<(HighlightStyle, String label)> get highlightStyles => highlightStyleOverrides ?? HighlightStyle.defaults;

  BibleTranslation getTranslationFor(BookType book) => translation.effectiveFor(
    book,
    oldTestamentTranslation: oldTestamentTranslation,
    newTestamentTranslation: newTestamentTranslation,
    studyTranslation: studyTranslation,
  );

  (BibleTranslation, BibleTranslation, BibleTranslation, BibleTranslation) get translationsSelection =>
      (translation, oldTestamentTranslation, newTestamentTranslation, studyTranslation);

  bool get isReviewRequestEligible =>
      activeDayCount >= 3 &&
      switch (lastReviewRequestDate) {
        null => true,
        final date => date.toDateTime().getDaysUntil(DateTime.now()) >= 120,
      };

  bool shouldRequestReviewAfterUpdate(User previousUser) =>
      isReviewRequestEligible && annotations.length > previousUser.annotations.length;

  List<CommentaryType> get commentariesOrDefault => commentaries ?? CommentaryType.values;

  // Types added after the user last reordered go at the end.
  List<ResourceType> get resourceOrderOrDefault => {...?resourceOrder, ...ResourceType.values}.toList();

  ChapterReference get lastReference => lastPosition.reference;

  Uri? get audioUri => getTranslationFor(lastReference.book).getAudioAssetUri(lastReference);

  Bookmark? get currentBookmark => bookmarkById[currentBookmarkId];

  List<Annotation> getVerseSelectionAnnotations(VerseSelection verseSelection) =>
      visibleAnnotations.where((annotation) => annotation.verseSelection?.hasAnyOf(verseSelection) == true).toList();

  bool isVerseSelectionAnnotated(VerseSelection verseSelection) =>
      getVerseSelectionAnnotations(verseSelection).isNotEmpty;

  List<(Annotation, BibleTextSelection)> getTextSelectionAnnotationsInVerseSelection(
    VerseSelection verseSelection, {
    required BibleTranslation translation,
  }) => visibleAnnotations
      .map((annotation) => (annotation, annotation.textSelection))
      .whereType<(Annotation, BibleTextSelection)>()
      .where(
        (annotationAndSelection) =>
            annotationAndSelection.$2.translation == translation &&
            annotationAndSelection.$2.isInVerseSelection(verseSelection),
      )
      .toList();

  List<Annotation> getTextSelectionAnnotations(BibleTextSelection textSelection) =>
      visibleAnnotations.where((annotation) {
        final ts = annotation.textSelection;
        return ts != null && ts.translation == textSelection.translation && ts.intersects(textSelection);
      }).toList();

  bool isTextSelectionAnnotated(BibleTextSelection textSelection) =>
      getTextSelectionAnnotations(textSelection).isNotEmpty;

  Map<int, List<Annotation>> getMarkedTextSelectionAnnotationsByOffset({
    required Reference reference,
    required BibleTranslation translation,
  }) => visibleAnnotations
      .where((annotation) => annotation.hasMarker)
      .map((annotation) => (annotation, annotation.textSelection))
      .whereType<(Annotation, BibleTextSelection)>()
      .where(
        (annotationAndSelection) =>
            annotationAndSelection.$2.translation == translation &&
            annotationAndSelection.$2.start.toReference() == reference,
      )
      .groupListsBy((records) => records.$2.start.characterOffset)
      .map((offset, records) => MapEntry(offset, records.map((record) => record.$1).toList()));

  List<Reference> getExpandedReferences(Reference reference) =>
      getVerseSelectionAnnotations(
        VerseSelection.reference(reference),
      ).where((annotation) => annotation.hasHighlight).lastOrNull?.verseSelection?.references ??
      [reference];

  BibleTextSelection getExpandedTextSelection(BibleTextSelection textSelection) =>
      getTextSelectionAnnotations(
        textSelection,
      ).where((annotation) => annotation.hasHighlight).lastOrNull?.textSelection ??
      textSelection;

  ToolbarPreset? get toolbarPreset => ToolbarPreset.values.firstWhereOrNull((preset) => preset.matches(this));

  List<OnboardingTour> get pendingOnboardingTours => OnboardingTour.values
      .where((tour) => !startedOnboardingTours.has(tour) && activeDayCount >= tour.requiredActiveDayCount)
      .toList();

  bool get hasUnseenWhatsNew => lastSeenWhatsNewVersion != WhatsNewHighlight.releaseVersion;

  User withNewBookmark(String bookmarkId, Bookmark bookmark) =>
      copyWith(bookmarkById: {...bookmarkById, bookmarkId: bookmark}, currentBookmarkId: bookmarkId);

  User withEditedBookmark({required String bookmarkId, required Bookmark bookmark}) =>
      copyWith(bookmarkById: {...bookmarkById}..[bookmarkId] = bookmark);

  User withRemovedBookmark(String bookmarkId) =>
      copyWith(bookmarkById: {...bookmarkById}..remove(bookmarkId), currentBookmarkId: null);

  Notebook? getNotebookById(String? id) =>
      id == null ? null : notebooks.firstWhereOrNull((notebook) => notebook.id == id);

  Notebook? get lastNotebook => getNotebookById(lastNotebookId);

  bool isNotebookVisible(String? notebookId) => getNotebookById(notebookId)?.isVisible ?? isDefaultNotebookVisible;

  List<Annotation> get visibleAnnotations =>
      annotations.where((annotation) => isNotebookVisible(annotation.notebookId)).toList();

  // Annotations kept from a notebook deleted before 1.11.0 still carry its ID but belong to Default.
  List<Annotation> getNotebookAnnotations(String? notebookId) =>
      annotations.where((annotation) => getNotebookById(annotation.notebookId)?.id == notebookId).toList();

  User withNewNotebook(Notebook notebook) => copyWith(notebooks: [notebook, ...notebooks], lastNotebookId: notebook.id);

  User withUpdatedNotebook(Notebook notebook) =>
      copyWith(notebooks: notebooks.map((n) => n.id == notebook.id ? notebook : n).toList());

  User withRemovedNotebook(String notebookId, {required bool deleteAnnotations}) => copyWith(
    notebooks: notebooks.where((notebook) => notebook.id != notebookId).toList(),
    annotations: deleteAnnotations
        ? annotations.where((annotation) => annotation.notebookId != notebookId).toList()
        : annotations
              .map(
                (annotation) =>
                    annotation.notebookId == notebookId ? annotation.copyWith(notebookId: null) : annotation,
              )
              .toList(),
    lastNotebookId: lastNotebookId == notebookId ? null : lastNotebookId,
  );

  User withReorderedNotebooks(int oldIndex, int newIndex) =>
      copyWith(notebooks: notebooks.withReorder(oldIndex, newIndex));

  User withNotebookVisible(String? notebookId, {required bool isVisible}) => switch (getNotebookById(notebookId)) {
    final notebook? => withUpdatedNotebook(notebook.copyWith(isVisible: isVisible)),
    null => copyWith(isDefaultNotebookVisible: isVisible),
  };

  User withNotebookImport(NotebookImport import) => copyWith(
    notebooks: switch (import.target) {
      NewNotebookImportTarget(:final notebook) => [notebook, ...notebooks],
      ExistingNotebookImportTarget() => notebooks,
    },
    highlightStyleOverrides: import.highlightStyles.isEmpty
        ? highlightStyleOverrides
        : [...highlightStyles, ...import.highlightStyles],
    annotations: [...annotations, ...import.annotations],
  );

  bool hasHighlightStyle(HighlightStyle style) => highlightStyles.any((entry) => entry.$1 == style);

  String? labelForHighlightStyle(HighlightStyle style) =>
      highlightStyles.firstWhereOrNull((entry) => entry.$1 == style)?.$2;

  HighlightStyle get defaultAnnotationStyle =>
      hasHighlightStyle(lastHighlightStyle) ? lastHighlightStyle : highlightStyles.firstOrNull?.$1 ?? .fallback;

  User withNewHighlightStyle((HighlightStyle, String label) style) =>
      copyWith(highlightStyleOverrides: [style, ...highlightStyles]);

  User withUpdatedHighlightStyle(int index, (HighlightStyle, String label) style, {required bool updateAnnotations}) {
    final previousStyle = highlightStyles[index].$1;
    return copyWith(
      highlightStyleOverrides: highlightStyles.withSetAt(index, style),
      lastHighlightStyle: lastHighlightStyle == previousStyle ? style.$1 : lastHighlightStyle,
      annotations: updateAnnotations
          ? annotations
                .map(
                  (annotation) => annotation.style == previousStyle ? annotation.copyWith(style: style.$1) : annotation,
                )
                .toList()
          : annotations,
    );
  }

  User withRemovedHighlightStyle(int index, {required bool deleteAnnotations}) {
    final style = highlightStyles[index].$1;
    return copyWith(
      highlightStyleOverrides: highlightStyles.whereIndexed((i, _) => i != index).toList(),
      annotations: deleteAnnotations
          ? annotations.where((annotation) => annotation.style != style).toList()
          : annotations,
    );
  }

  User withReorderedHighlightStyles(int oldIndex, int newIndex) =>
      copyWith(highlightStyleOverrides: highlightStyles.withReorder(oldIndex, newIndex));

  User withAnnotation(Annotation annotation) => copyWith(
    annotations: [...annotations, annotation],
    lastHighlightStyle: annotation.style,
    lastNotebookId: annotation.notebookId,
  );

  User withAnnotationUpdated(Annotation oldAnnotation, Annotation newAnnotation) => copyWith(
    annotations: annotations.withRemoved(oldAnnotation) + [newAnnotation],
    lastHighlightStyle: newAnnotation.style,
    lastNotebookId: newAnnotation.notebookId,
  );

  User withRemovedSelectionAnnotations(AnnotationSelection selection) => selection.when(
    verses: (verseSelection) => withRemovedVerseSelectionAnnotations(verseSelection),
    text: (textSelection) => withRemovedTextSelectionAnnotations(textSelection),
  );

  User withRemovedVerseSelectionAnnotations(VerseSelection verseSelection) => copyWith(
    annotations: annotations
        .where((annotation) => annotation.verseSelection?.hasAnyOf(verseSelection) != true)
        .toList(),
  );
  User withRemovedTextSelectionAnnotations(BibleTextSelection textSelection) => copyWith(
    annotations: annotations
        .where((annotation) => annotation.textSelection?.intersects(textSelection) != true)
        .toList(),
  );
  User withRemovedAnnotation(Annotation annotation) => copyWith(annotations: annotations.withRemoved(annotation));

  User withHardNavigation(ChapterPosition position, {String? bookmarkId}) {
    return copyWith(
      lastPosition: position,
      currentBookmarkId: bookmarkId,
      // The current position plus the 20 recents navigation shows.
      viewHistory: [
        position,
        lastPosition,
        ...viewHistory,
      ].distinctBy((position) => position.reference).take(21).toList(),
    );
  }

  User withSoftNavigation(ChapterPosition position) {
    final currentBookmarkId = this.currentBookmarkId;
    final currentBookmark = this.currentBookmark;
    return copyWith(
      lastPosition: position,
      bookmarkById: currentBookmarkId == null || currentBookmark == null
          ? {...bookmarkById}
          : ({...bookmarkById}..[currentBookmarkId] = currentBookmark.copyWith(position: position)),
    );
  }

  User withScrollVerse(int verseNum) {
    final updatedPosition = lastPosition.copyWith(verseNum: verseNum);
    final currentBookmarkId = this.currentBookmarkId;
    final currentBookmark = this.currentBookmark;
    return copyWith(
      lastPosition: updatedPosition,
      viewHistory: viewHistory.isNotEmpty && viewHistory.first.reference == lastPosition.reference
          ? [updatedPosition, ...viewHistory.skip(1)]
          : viewHistory,
      bookmarkById: currentBookmarkId == null || currentBookmark == null
          ? bookmarkById
          : ({...bookmarkById}
              ..[currentBookmarkId] = currentBookmark.copyWith(
                position: currentBookmark.position.copyWith(verseNum: verseNum),
              )),
    );
  }

  User withSearchHistory(String search) =>
      copyWith(searchHistory: [search, ...searchHistory].distinct.take(5).toList());

  User withStudyPanel(StudyPanel studyPanel) {
    final existingIndex = studyPanels.indexOfOrNull(studyPanel);
    return existingIndex == null
        ? copyWith(studyPanels: [...studyPanels, studyPanel], studyPanelIndex: studyPanels.length)
        : copyWith(studyPanelIndex: existingIndex);
  }

  User withStudyPanelAt(StudyPanel studyPanel, int index) {
    final existingIndex = studyPanels.indexOfOrNull(studyPanel);
    return existingIndex == null
        ? copyWith(studyPanels: studyPanels.withSetAt(index, studyPanel))
        : copyWith(studyPanelIndex: existingIndex);
  }

  User withTutorial(Tutorial tutorial) => copyWith(tutorials: {...tutorials, tutorial});

  User withTutorialsReset() => copyWith(tutorials: {});

  User withOnboardingStepCompleted(OnboardingStep step) => copyWith(onboarding: onboarding?.withStepCompleted(step));

  User withOnboardingStarted(OnboardingTour tour) => copyWith(
    onboarding: OnboardingProgress(tour: tour),
    startedOnboardingTours: {...startedOnboardingTours, tour},
  );

  User withOnboardingDismissed() => copyWith(onboarding: null);

  User withPreset(ToolbarPreset preset) => copyWith(
    mainToolbar: mainToolbar.copyWith(
      pinnedShortcut1: preset.mainPinnedShortcuts[0],
      pinnedShortcut2: preset.mainPinnedShortcuts[1],
      longPressShortcut: preset.mainLongPressShortcut,
    ),
    verseSelection: verseSelection.copyWith(
      pinnedShortcut1: preset.versePinnedShortcuts[0],
      pinnedShortcut2: preset.versePinnedShortcuts[1],
      pinnedShortcut3: preset.versePinnedShortcuts[2],
      longPressShortcut: preset.verseLongPressShortcut,
    ),
    textSelection: textSelection.copyWith(
      pinnedShortcut1: preset.textPinnedShortcuts[0],
      pinnedShortcut2: preset.textPinnedShortcuts[1],
      pinnedShortcut3: preset.textPinnedShortcuts[2],
      longPressShortcut: preset.textLongPressShortcut,
    ),
  );

  User withTranslation(BibleTranslation translation) => copyWith(
    translation: translation,
    studyTranslation: translation.isStudy ? translation : studyTranslation,
    audioTranslation: translation.hasAudioBible ? translation : audioTranslation,
    oldTestamentTranslation: translation.testament == .oldTestament ? translation : oldTestamentTranslation,
    newTestamentTranslation: translation.testament == .newTestament ? translation : newTestamentTranslation,
    recentBibles: [translation, ...recentBibles].distinct.toList(),
  );

  List<HydratedBiblePlanProgress> getHydratedPlanProgresses(Map<String, BiblePlan> planById) => planProgressById
      .where((id, _) => planById.containsKey(id))
      .mapToIterable((id, progress) => HydratedBiblePlanProgress(id: id, plan: planById[id]!, progress: progress))
      .toList();

  HydratedBiblePlanProgress? getHydratedPlanProgress({
    required String planId,
    required Map<String, BiblePlan> planById,
  }) => getHydratedPlanProgresses(planById).firstWhereOrNull((progress) => progress.id == planId);

  bool hasStartedPlan(String planId) => planProgressById.containsKey(planId);

  BiblePlanDayProgress getPlanDayProgress({required String planId, required int dayIndex}) =>
      planProgressById[planId]?.getDayProgress(dayIndex) ?? BiblePlanDayProgress.incomplete();

  bool hasCompletedPlanItem({required String planId, required int dayIndex, required BiblePlanDayItem item}) =>
      getPlanDayProgress(planId: planId, dayIndex: dayIndex).isItemComplete(item);

  bool hasCompletedPlanDay({required String planId, required int dayIndex}) =>
      planProgressById[planId]?.days.elementAtOrNull(dayIndex)?.isComplete ?? false;

  List<Annotation> getPlanDayAnnotations(BiblePlanDayId planDay) =>
      annotations.where((annotation) => annotation.planDay == planDay).toList();

  List<Annotation> getPlanInstanceAnnotations(String instanceId) =>
      annotations.where((annotation) => annotation.planDay?.instanceId == instanceId).toList();

  User withStartedPlan({
    required String planId,
    required BiblePlan plan,
    required BiblePlanPace pace,
    List<BiblePlanDayProgress>? days,
  }) => planProgressById.containsKey(planId)
      ? this
      : copyWith(
          planProgressById: {
            ...planProgressById,
            planId: BiblePlanProgress.start(plan, pace: pace, days: days),
          },
        );

  User withResumedPlan({required String planId, required BiblePlanProgress progress}) =>
      copyWith(planProgressById: {...planProgressById, planId: progress});

  User withStoppedPlan(String planId) => copyWith(planProgressById: {...planProgressById}..remove(planId));

  User withReorderedPlans(List<String> orderedPlanIds) => copyWith(
    planProgressById: orderedPlanIds.mapToMap((planId) => MapEntry(planId, planProgressById[planId])).withoutNullValues,
  );

  User withPlanReminder(String planId, Reminder reminder) =>
      withUpdatePlanProgress(planId, (progress) => progress.copyWith(reminder: reminder));

  User withPlanPace(String planId, BiblePlanPace pace) =>
      withUpdatePlanProgress(planId, (progress) => progress.copyWith(pace: pace));

  User withVerseOfTheDayNotificationReminder(Reminder reminder) => copyWith(verseOfTheDayReminder: reminder);

  User withPlanItemToggled({
    required String planId,
    required int dayIndex,
    required BiblePlanDay day,
    required BiblePlanDayItem item,
  }) => hasCompletedPlanItem(planId: planId, dayIndex: dayIndex, item: item)
      ? withPlanItemUncompleted(planId: planId, dayIndex: dayIndex, day: day, item: item)
      : withPlanItemCompleted(planId: planId, dayIndex: dayIndex, day: day, item: item);

  User withPlanCompletedThrough({required String planId, required BiblePlan plan, required int dayIndex}) =>
      withUpdatePlanProgress(planId, (progress) => progress.withCompletedThrough(plan, dayIndex: dayIndex));

  User withPlanDayToggled({required String planId, required int dayIndex}) => withProgressDayUpdated(
    planId: planId,
    dayIndex: dayIndex,
    updater: (dayProgress) => dayProgress.withCompletionToggled(),
  );

  User withProgressDayUpdated({
    required String planId,
    required int dayIndex,
    required BiblePlanDayProgress Function(BiblePlanDayProgress) updater,
  }) => withUpdatePlanProgress(planId, (progress) => progress.withDayUpdated(dayIndex: dayIndex, updater: updater));

  User withPlanItemCompleted({
    required String planId,
    required int dayIndex,
    required BiblePlanDay day,
    required BiblePlanDayItem item,
  }) => withUpdatePlanProgress(
    planId,
    (progress) => progress.withDayUpdated(
      dayIndex: dayIndex,
      updater: (dayProgress) =>
          dayProgress.withItemsCompleted(items: progress.getDayItems(day), completedItems: [item]),
    ),
  );

  User withPlanItemUncompleted({
    required String planId,
    required int dayIndex,
    required BiblePlanDay day,
    required BiblePlanDayItem item,
  }) => withUpdatePlanProgress(
    planId,
    (progress) => progress.withDayUpdated(
      dayIndex: dayIndex,
      updater: (dayProgress) => dayProgress.withItemUncompleted(items: progress.getDayItems(day), item: item),
    ),
  );

  // Clearing an answer leaves the reflection complete so editing it doesn't keep re-completing the day.
  User withPlanReflectionAnswer({
    required String planId,
    required int dayIndex,
    required BiblePlanDay day,
    required int questionIndex,
    required String answer,
  }) {
    final user = withUpdatePlanProgress(
      planId,
      (progress) => progress.withReflectionAnswer(dayIndex: dayIndex, questionIndex: questionIndex, answer: answer),
    );
    return answer.isBlank
        ? user
        : user.withPlanItemCompleted(planId: planId, dayIndex: dayIndex, day: day, item: BiblePlanDayStep.reflection);
  }

  User withPlanReflectionsSkipped({required String planId, required BiblePlan plan, required bool isSkipped}) =>
      withUpdatePlanProgress(planId, (progress) => progress.withReflectionsSkipped(plan, isSkipped: isSkipped));

  User withPlanReflectionSkipOffered(String planId) =>
      withUpdatePlanProgress(planId, (progress) => progress.copyWith(hasOfferedToSkipReflections: true));

  User withUpdatePlanProgress(String planId, BiblePlanProgress Function(BiblePlanProgress) update) =>
      copyWith(planProgressById: planProgressById.withUpdate(planId, update));

  User withMessage(Message message) => copyWith(messages: {...messages, message});
  User withMessagePopped(Message message) => copyWith(messages: messages.withRemoved(message));

  User withActiveDay(DateTime date) => lastActiveDate?.isOnSameLocalDateAs(date) == true
      ? this
      : copyWith(activeDayCount: activeDayCount + 1, lastActiveDate: CalendarDateTime.fromDateTime(date));
}

// Users who were asked before the interval existed restart it from their first launch after updating.
Object? _readLastReviewRequestDate(Map data, String key) =>
    data[key] ?? (data['hasRequestedReview'] == true ? CalendarDateTime.now().toJson() : null);

Object? _readLastHighlightStyle(Map data, String key) {
  final existing = data[key];
  if (existing != null) {
    return existing;
  }

  final rawColor = data['highlightColor'];
  if (rawColor is String) {
    return HighlightStyle(color: ColorEnum.values.byName(rawColor), type: .highlight).toJson();
  }

  return null;
}

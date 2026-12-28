import 'package:bible/models/annotation.dart';
import 'package:bible/models/reference/region_type.dart';
import 'package:bible/models/study_action.dart';
import 'package:bible/models/study_panel.dart';
import 'package:bible/models/user/user.dart';
import 'package:bible/models/verse_selection_action.dart';
import 'package:bible/providers/root_ref.dart';
import 'package:bible/providers/user_provider.dart';
import 'package:bible/providers/viewed_bible_plan_day_provider.dart';
import 'package:bible/ui/sheets/annotation_sheet.dart';
import 'package:bible/ui/widgets/highlight_style_icon.dart';
import 'package:bible/utils/extensions/ref_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:lux/i18n.dart';
import 'package:lux/lux.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:style/style.dart';
import 'package:utils_core/utils_core.dart';
import 'package:uuid/uuid.dart';

enum VerseSelectionShortcut {
  study,
  compare,
  interlinear,
  commentary,
  crossReferences,
  linkedResources,
  annotate,
  highlight,
  share,
  copy;

  String title({User? user, VerseSelection? verseSelection}) =>
      toStudyAction()?.title() ??
      toVerseSelectionAction()?.title() ??
      switch (this) {
        highlight =>
          _isAnnotated(user: user, verseSelection: verseSelection)
              ? t.selectionActions.removeAnnotations
              : t.selectionActions.highlight,
        _ => throw UnimplementedError(),
      };

  String description({User? user, VerseSelection? verseSelection}) =>
      toStudyAction()?.description(regionFormat: null, regionType: RegionType.verses) ??
      toVerseSelectionAction()?.description() ??
      switch (this) {
        highlight =>
          _isAnnotated(user: user, verseSelection: verseSelection)
              ? t.selectionActions.removeVerseAnnotationsDescription(region: RegionType.verses.formatThis())
              : t.selectionActions.highlightVersesDescription(region: RegionType.verses.formatThis()),
        _ => throw UnimplementedError(),
      };

  Widget buildIcon(BuildContext context, {User? user, VerseSelection? verseSelection}) =>
      toStudyAction()?.icon.mapIfNonNull(Icon.new) ??
      toVerseSelectionAction()?.icon.mapIfNonNull(Icon.new) ??
      switch (this) {
        highlight =>
          _isAnnotated(user: user, verseSelection: verseSelection)
              ? Icon(Symbols.ink_eraser)
              : user == null
              ? Icon(Symbols.highlighter_size_3)
              : HighlightStyleIcon(style: user.lastHighlightStyle),
        _ => throw UnimplementedError(),
      };

  Future<void> onPressed(
    BuildContext context, {
    required VerseSelection verseSelection,
    required Function() onDeselect,
    required Function(VerseSelection) onNavigateToVerseSelection,
    Function(StudyPanel)? onAddStudyPanel,
  }) =>
      toStudyAction()?.onPressed(
        context,
        regionFormat: verseSelection.format(),
        verseSelection: verseSelection,
        onNavigateToVerseSelection: onNavigateToVerseSelection,
        onAddStudyPanel: onAddStudyPanel,
        user: ref.read(userProvider),
      ) ??
      toVerseSelectionAction()?.onPressed(
        context,
        selectedVerseSelection: verseSelection,
        onDeselect: onDeselect,
        onNavigateToVerseSelection: onNavigateToVerseSelection,
        onAddStudyPanel: onAddStudyPanel,
      ) ??
      switch (this) {
        highlight => () async {
          final rootContext = context.rootContext;
          onDeselect();

          final user = ref.read(userProvider);
          if (user.isVerseSelectionAnnotated(verseSelection)) {
            ref.updateUser((user) => user.withRemovedVerseSelectionAnnotations(verseSelection));
            return;
          }

          final annotation = Annotation(
            id: Uuid().v4(),
            createdAt: .now(),
            style: user.lastHighlightStyle,
            notebookId: user.lastNotebookId,
            planDay: ref.read(viewedBiblePlanDayProvider),
            selection: AnnotationSelection.verses(verseSelection: verseSelection),
          );
          ref.updateUser((user) => user.withAnnotation(annotation));

          if (!context.mounted) return;
          context.showStyledSnackbar(
            message: t.selectionActions.highlightedVerses(reference: verseSelection.format()).toText(),
            duration: Duration(seconds: 8),
            action: StyledTextAction(
              label: t.common.edit.toText(),
              onPressed: () => AnnotationSheet.edit(rootContext, annotation: annotation),
            ),
          );
        }(),
        _ => throw UnimplementedError(),
      };

  VerseSelectionAction? toVerseSelectionAction() => switch (this) {
    study => .study,
    annotate => .annotate,
    share => .share,
    copy => .copy,
    _ => null,
  };

  StudyAction? toStudyAction() => switch (this) {
    compare => .compare,
    interlinear => .interlinear,
    commentary => .commentary,
    crossReferences => .crossReferences,
    linkedResources => .linkedResources,
    _ => null,
  };

  bool _isAnnotated({User? user, VerseSelection? verseSelection}) =>
      verseSelection != null && user != null && user.isVerseSelectionAnnotated(verseSelection);
}

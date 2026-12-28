import 'package:bible/models/annotation.dart';
import 'package:bible/models/reference/region_type.dart';
import 'package:bible/models/text_selection_action.dart';
import 'package:bible/models/user/user.dart';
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

enum TextSelectionShortcut {
  annotate,
  highlight,
  interlinear,
  search,
  copy;

  String title({User? user, BibleTextSelection? textSelection}) =>
      toTextSelectionAction()?.title() ??
      switch (this) {
        highlight =>
          _isAnnotated(user: user, textSelection: textSelection)
              ? t.selectionActions.removeAnnotations
              : t.selectionActions.highlight,
        _ => throw UnimplementedError(),
      };

  String description({User? user, BibleTextSelection? textSelection}) =>
      toTextSelectionAction()?.description() ??
      switch (this) {
        highlight =>
          _isAnnotated(user: user, textSelection: textSelection)
              ? t.selectionActions.removeTextAnnotationsDescription(region: RegionType.text.formatThis())
              : t.selectionActions.highlightTextDescription(region: RegionType.text.formatThis()),
        _ => throw UnimplementedError(),
      };

  Widget buildIcon(BuildContext context, {User? user, BibleTextSelection? textSelection}) =>
      toTextSelectionAction()?.icon.mapIfNonNull(Icon.new) ??
      switch (this) {
        highlight =>
          _isAnnotated(user: user, textSelection: textSelection)
              ? Icon(Symbols.ink_eraser)
              : user == null
              ? Icon(Symbols.highlighter_size_3)
              : HighlightStyleIcon(style: user.lastHighlightStyle),
        _ => throw UnimplementedError(),
      };

  Future<void> onPressed(
    BuildContext context, {
    required BibleTextSelection textSelection,
    required Function() onDeselect,
    required Function(VerseSelection) onNavigateToVerseSelection,
  }) =>
      toTextSelectionAction()?.onPressed(
        context,
        textSelection: textSelection,
        onDeselect: onDeselect,
        onNavigateToVerseSelection: onNavigateToVerseSelection,
      ) ??
      switch (this) {
        highlight => () async {
          final rootContext = context.rootContext;
          onDeselect();

          final user = ref.read(userProvider);
          if (user.isTextSelectionAnnotated(textSelection)) {
            ref.updateUser((user) => user.withRemovedTextSelectionAnnotations(textSelection));
            return;
          }

          final annotation = Annotation(
            id: Uuid().v4(),
            createdAt: .now(),
            style: user.lastHighlightStyle,
            notebookId: user.lastNotebookId,
            planDay: ref.read(viewedBiblePlanDayProvider),
            selection: AnnotationSelection.text(textSelection: textSelection),
          );
          ref.updateUser((user) => user.withAnnotation(annotation));

          if (!context.mounted) return;
          context.showStyledSnackbar(
            message: t.selectionActions.highlightedText(reference: textSelection.toVerseSelection().format()).toText(),
            duration: Duration(seconds: 8),
            action: StyledTextAction(
              label: t.common.edit.toText(),
              onPressed: () => AnnotationSheet.edit(rootContext, annotation: annotation),
            ),
          );
        }(),
        _ => throw UnimplementedError(),
      };

  TextSelectionAction? toTextSelectionAction() => switch (this) {
    annotate => .annotate,
    interlinear => .interlinear,
    search => .search,
    copy => .copy,
    _ => null,
  };

  bool _isAnnotated({User? user, BibleTextSelection? textSelection}) =>
      textSelection != null && user != null && user.isTextSelectionAnnotated(textSelection);
}

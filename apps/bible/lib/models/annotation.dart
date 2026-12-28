import 'dart:convert';

import 'package:bible/models/bible_plan.dart';
import 'package:bible/models/color_enum.dart';
import 'package:bible/models/highlight_style.dart';
import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:lux/i18n.dart';
import 'package:lux/lux.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:utils_core/utils_core.dart';
import 'package:uuid/uuid.dart';

part 'annotation.freezed.dart';
part 'annotation.g.dart';

@freezed
sealed class Annotation with _$Annotation {
  static final noteIcon = Symbols.note_stack;

  const Annotation._();

  const factory Annotation({
    @JsonKey(readValue: _readId) required String id,
    @JsonKey(readValue: _readAnnotationSelection) required AnnotationSelection selection,
    @Default(HighlightStyle.fallback) @JsonKey(readValue: _readHighlightStyle) HighlightStyle style,
    @Default('') String note,
    String? notebookId,
    BiblePlanDayId? planDay,
    required DateTime createdAt,
  }) = _Annotation;

  factory Annotation.fromJson(Map<String, dynamic> json) => _$AnnotationFromJson(json);

  ColorEnum get color => style.color;

  (AnnotationSelection, HighlightStyle, String) get contentKey => (selection, style, note);

  bool get hasMarker => note.isNotEmpty || style.icon != null || style.type == .transparent;

  bool get hasHighlight => style.type != .transparent;

  IconData get markerIcon => style.icon?.icon ?? noteIcon;

  VerseSelection? get verseSelection => selection.as<VersesAnnotationSelection>()?.verseSelection;
  BibleTextSelection? get textSelection => selection.as<TextAnnotationSelection>()?.textSelection;

  String formatLocation() => switch (selection) {
    VersesAnnotationSelection s => s.verseSelection.format(),
    TextAnnotationSelection s => t.selectionActions.textInReference(
      reference: s.textSelection.toVerseSelection().format(),
    ),
  };
}

@freezed
sealed class AnnotationSelection with _$AnnotationSelection, ComparableOperators<AnnotationSelection> {
  const AnnotationSelection._();

  const factory AnnotationSelection.verses({required VerseSelection verseSelection}) = VersesAnnotationSelection;
  const factory AnnotationSelection.text({required BibleTextSelection textSelection}) = TextAnnotationSelection;

  factory AnnotationSelection.fromJson(Map<String, dynamic> json) => _$AnnotationSelectionFromJson(json);

  Reference get startingReference => switch (this) {
    VersesAnnotationSelection(:final verseSelection) => verseSelection.references.first,
    TextAnnotationSelection(:final textSelection) => textSelection.toVerseSelection().references.first,
  };

  List<Reference> get allReferences => switch (this) {
    VersesAnnotationSelection(:final verseSelection) => verseSelection.references,
    TextAnnotationSelection(:final textSelection) => textSelection.toVerseSelection().references,
  };

  VerseSelection toVerseSelection() => .fromReferences(allReferences);

  @override
  int compareTo(AnnotationSelection other) => startingReference.compareTo(other.startingReference);
}

// Derived from the content for annotations saved before IDs, so every copy of the same data gets the same IDs.
Object _readId(Map data, String key) => data[key] ?? Uuid().v5(Namespace.oid.value, jsonEncode(data));

Map<String, dynamic> _readAnnotationSelection(Map data, String key) {
  final selection = data['selection'];
  if (selection != null) {
    return selection;
  }

  final verseSelections = data['verseSelections'];
  if (verseSelections is List && verseSelections.isNotEmpty) {
    return AnnotationSelection.verses(verseSelection: VerseSelection.fromJson(verseSelections.first)).toJson();
  }

  final textSelections = data['textSelections'];
  if (textSelections is List && textSelections.isNotEmpty) {
    return AnnotationSelection.text(textSelection: BibleTextSelection.fromJson(textSelections.first)).toJson();
  }

  throw ArgumentError('Invalid Annotation parsing: $data');
}

Map<String, dynamic> _readHighlightStyle(Map data, String key) {
  final rawColor = data['color'];
  if (rawColor != null) {
    final color = ColorEnum.values.byName(rawColor);
    return HighlightStyle(color: color, type: .highlight).toJson();
  }

  return data[key];
}

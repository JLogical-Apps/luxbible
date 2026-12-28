// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'annotation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Annotation _$AnnotationFromJson(Map<String, dynamic> json) => _Annotation(
  id: _readId(json, 'id') as String,
  selection: AnnotationSelection.fromJson(
    _readAnnotationSelection(json, 'selection') as Map<String, dynamic>,
  ),
  style: _readHighlightStyle(json, 'style') == null
      ? HighlightStyle.fallback
      : HighlightStyle.fromJson(
          _readHighlightStyle(json, 'style') as Map<String, dynamic>,
        ),
  note: json['note'] as String? ?? '',
  notebookId: json['notebookId'] as String?,
  planDay: json['planDay'] == null
      ? null
      : BiblePlanDayId.fromJson(json['planDay'] as Map<String, dynamic>),
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$AnnotationToJson(_Annotation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'selection': instance.selection.toJson(),
      'style': instance.style.toJson(),
      'note': instance.note,
      'notebookId': instance.notebookId,
      'planDay': instance.planDay?.toJson(),
      'createdAt': instance.createdAt.toIso8601String(),
    };

VersesAnnotationSelection _$VersesAnnotationSelectionFromJson(
  Map<String, dynamic> json,
) => VersesAnnotationSelection(
  verseSelection: VerseSelection.fromJson(json['verseSelection'] as String),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$VersesAnnotationSelectionToJson(
  VersesAnnotationSelection instance,
) => <String, dynamic>{
  'verseSelection': instance.verseSelection.toJson(),
  'runtimeType': instance.$type,
};

TextAnnotationSelection _$TextAnnotationSelectionFromJson(
  Map<String, dynamic> json,
) => TextAnnotationSelection(
  textSelection: BibleTextSelection.fromJson(
    json['textSelection'] as Map<String, dynamic>,
  ),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$TextAnnotationSelectionToJson(
  TextAnnotationSelection instance,
) => <String, dynamic>{
  'textSelection': instance.textSelection.toJson(),
  'runtimeType': instance.$type,
};

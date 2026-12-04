// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'copy_configuration.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CopyConfiguration _$CopyConfigurationFromJson(Map<String, dynamic> json) =>
    _CopyConfiguration(
      includesReference: json['includesReference'] as bool? ?? true,
      includesTranslation: json['includesTranslation'] as bool? ?? true,
    );

Map<String, dynamic> _$CopyConfigurationToJson(_CopyConfiguration instance) =>
    <String, dynamic>{
      'includesReference': instance.includesReference,
      'includesTranslation': instance.includesTranslation,
    };

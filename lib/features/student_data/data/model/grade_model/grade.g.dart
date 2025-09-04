// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grade.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Grades _$GradesFromJson(Map<String, dynamic> json) => Grades(
  id: json['id'] as String,
  arabicName: json['name_ar'] as String,
  englishName: json['name_en'] as String,
  createdAt: DateTime.parse(json['created_at'] as String),
  index: (json['order_index'] as num).toInt(),
);

Map<String, dynamic> _$GradesToJson(Grades instance) => <String, dynamic>{
  'id': instance.id,
  'name_ar': instance.arabicName,
  'name_en': instance.englishName,
  'created_at': instance.createdAt.toIso8601String(),
  'order_index': instance.index,
};

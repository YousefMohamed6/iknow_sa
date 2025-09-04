// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Subjects _$SubjectsFromJson(Map<String, dynamic> json) => Subjects(
  id: json['id'] as String,
  gradeId: json['grade_id'] as String,
  imageUrl: json['image_url'] as String,
  arabicName: json['name_ar'] as String,
  englishName: json['name_en'] as String,
);

Map<String, dynamic> _$SubjectsToJson(Subjects instance) => <String, dynamic>{
  'id': instance.id,
  'grade_id': instance.gradeId,
  'image_url': instance.imageUrl,
  'name_ar': instance.arabicName,
  'name_en': instance.englishName,
};

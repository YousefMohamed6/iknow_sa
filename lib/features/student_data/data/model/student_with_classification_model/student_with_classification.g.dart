// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_with_classification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StudentWithClassification _$StudentWithClassificationFromJson(
  Map<String, dynamic> json,
) => StudentWithClassification(
  data: Students.fromJson(json['student'] as Map<String, dynamic>),
  classificationLabel: json['success_label'] as String?,
  classificationImage: json['success_label_image'] as String?,
);

Map<String, dynamic> _$StudentWithClassificationToJson(
  StudentWithClassification instance,
) => <String, dynamic>{
  'student': instance.data,
  'success_label': instance.classificationLabel,
  'success_label_image': instance.classificationImage,
};

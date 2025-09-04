// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scheduled_exams.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Scheduled_Exams _$Scheduled_ExamsFromJson(Map<String, dynamic> json) =>
    Scheduled_Exams(
      id: json['id'] as String,
      studentId: json['student_id'] as String,
      parentId: json['parent_id'] as String,
      examDate: json['exam_date'] == null
          ? null
          : DateTime.parse(json['exam_date'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$Scheduled_ExamsToJson(Scheduled_Exams instance) =>
    <String, dynamic>{
      'id': instance.id,
      'student_id': instance.studentId,
      'parent_id': instance.parentId,
      'exam_date': instance.examDate?.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

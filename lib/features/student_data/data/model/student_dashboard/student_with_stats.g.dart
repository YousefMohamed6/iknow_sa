// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_with_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StudentWithStats _$StudentWithStatsFromJson(Map<String, dynamic> json) =>
    StudentWithStats(
      data: Students.fromJson(json['student'] as Map<String, dynamic>),
      studentRank: (json['rank_in_grade'] as num?)?.toInt(),
      totalStudentsInGrade: (json['total_students_in_grade'] as num?)?.toInt(),
      lastTestDate: json['last_test_date'] == null
          ? null
          : DateTime.parse(json['last_test_date'] as String),
      studentRate: (json['success_rate'] as num?)?.toDouble(),
      classificationLabel: json['success_label'] as String?,
      classificationImage: json['success_label_image'] as String?,
    );

Map<String, dynamic> _$StudentWithStatsToJson(StudentWithStats instance) =>
    <String, dynamic>{
      'student': instance.data,
      'rank_in_grade': instance.studentRank,
      'total_students_in_grade': instance.totalStudentsInGrade,
      'last_test_date': instance.lastTestDate?.toIso8601String(),
      'success_rate': instance.studentRate,
      'success_label': instance.classificationLabel,
      'success_label_image': instance.classificationImage,
    };

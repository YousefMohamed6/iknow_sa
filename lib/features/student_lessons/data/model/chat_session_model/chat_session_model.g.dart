// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_session_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatSessionModel _$ChatSessionModelFromJson(Map<String, dynamic> json) =>
    ChatSessionModel(
      studentId: json['user_id'] as String,
      unitId: json['book_id'] as String,
      pageNumber: (json['page_number'] as num?)?.toInt(),
      question: json['question'] as String,
      subjectId: json['subject_id'] as String,
      subjectName: json['subject_name'] as String,
      gradeId: json['grade_id'] as String,
      gradeName: json['grade_name'] as String,
    );

Map<String, dynamic> _$ChatSessionModelToJson(ChatSessionModel instance) =>
    <String, dynamic>{
      'user_id': instance.studentId,
      'book_id': instance.unitId,
      'page_number': instance.pageNumber,
      'question': instance.question,
      'subject_id': instance.subjectId,
      'subject_name': instance.subjectName,
      'grade_id': instance.gradeId,
      'grade_name': instance.gradeName,
    };

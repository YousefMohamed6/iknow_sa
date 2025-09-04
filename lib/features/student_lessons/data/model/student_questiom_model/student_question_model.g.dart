// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_question_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StudentQuestion _$StudentQuestionFromJson(Map<String, dynamic> json) =>
    StudentQuestion(
      studentId: json['user_id'] as String,
      sessionId: json['session_id'] as String,
      question: json['question'] as String,
    );

Map<String, dynamic> _$StudentQuestionToJson(StudentQuestion instance) =>
    <String, dynamic>{
      'user_id': instance.studentId,
      'session_id': instance.sessionId,
      'question': instance.question,
    };

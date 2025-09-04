// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_answer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Student_Answers _$Student_AnswersFromJson(Map<String, dynamic> json) =>
    Student_Answers(
      id: json['id'] as String,
      questionId: json['question_id'] as String,
      questionSetId: json['question_set_id'] as String,
      studentId: json['student_id'] as String,
      selectedAnswer: json['selected_answer'] as String?,
      correctAnswer: json['correct_answer'] as String,
      isCorrect: json['is_correct'] as bool?,
    );

Map<String, dynamic> _$Student_AnswersToJson(Student_Answers instance) =>
    <String, dynamic>{
      'id': instance.id,
      'question_id': instance.questionId,
      'question_set_id': instance.questionSetId,
      'student_id': instance.studentId,
      'selected_answer': instance.selectedAnswer,
      'correct_answer': instance.correctAnswer,
      'is_correct': instance.isCorrect,
    };

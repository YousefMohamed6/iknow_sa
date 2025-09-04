// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'answer_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AnswerModel _$AnswerModelFromJson(Map<String, dynamic> json) => AnswerModel(
  studentId: json['p_student_id'] as String,
  questionId: json['p_question_id'] as String,
  selectedAnswer: json['p_selected_answer'] as String?,
);

Map<String, dynamic> _$AnswerModelToJson(AnswerModel instance) =>
    <String, dynamic>{
      'p_student_id': instance.studentId,
      'p_question_id': instance.questionId,
      'p_selected_answer': instance.selectedAnswer,
    };

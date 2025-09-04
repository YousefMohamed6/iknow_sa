// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_answer_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AssistantAnswer _$AssistantAnswerFromJson(Map<String, dynamic> json) =>
    AssistantAnswer(
      answer: json['answer'] as String,
      sessionId: json['session_id'] as String,
    );

Map<String, dynamic> _$AssistantAnswerToJson(AssistantAnswer instance) =>
    <String, dynamic>{
      'answer': instance.answer,
      'session_id': instance.sessionId,
    };

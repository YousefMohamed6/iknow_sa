// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_evaluations.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Message_Evaluations _$Message_EvaluationsFromJson(Map<String, dynamic> json) =>
    Message_Evaluations(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      messageText: json['message_text'] as String,
      evaluation: json['evaluation'] as String,
      sessionId: json['session_id'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      feedback: json['feedback'] as String,
    );

Map<String, dynamic> _$Message_EvaluationsToJson(
  Message_Evaluations instance,
) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'message_text': instance.messageText,
  'evaluation': instance.evaluation,
  'session_id': instance.sessionId,
  'created_at': instance.createdAt.toIso8601String(),
  'feedback': instance.feedback,
};

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/core/model/json_model.dart';

part 'message_evaluations.g.dart';

@JsonSerializable()
class Message_Evaluations implements JsonModel {
  @override
  final String id;
  @JsonKey(name: 'user_id')
  final String userId;
  @JsonKey(name: 'message_text')
  final String messageText;
  final String evaluation;
  @JsonKey(name: 'session_id')
  final String sessionId;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  final String feedback;

  factory Message_Evaluations.fromJson(Map<String, dynamic> json) =>
      _$Message_EvaluationsFromJson(json);

  Message_Evaluations({
    required this.id,
    required this.userId,
    required this.messageText,
    required this.evaluation,
    required this.sessionId,
    required this.createdAt,
    required this.feedback,
  });

  @override
  Map<String, dynamic> toJson() => _$Message_EvaluationsToJson(this);
}

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/core/enums/chat_role.dart';
import 'package:iknow/features/student_lessons/data/model/chat_sessions/chat.dart';

part 'ai_answer_model.g.dart';

@JsonSerializable()
class AssistantAnswer {
  final String answer;
  @JsonKey(name: 'session_id')
  final String sessionId;

  AssistantAnswer({
    required this.answer,
    required this.sessionId,
  });

  factory AssistantAnswer.fromJson(Map<String, dynamic> json) =>
      _$AssistantAnswerFromJson(json);

  Map<String, dynamic> toJson() => _$AssistantAnswerToJson(this);
  Chat toChat() => Chat(role: ChatRole.ai, content: answer);
}

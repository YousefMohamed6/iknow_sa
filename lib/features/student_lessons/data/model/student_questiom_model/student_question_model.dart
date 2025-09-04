import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/core/enums/chat_role.dart';
import 'package:iknow/features/student_lessons/data/model/chat_sessions/chat.dart';

part 'student_question_model.g.dart';

@JsonSerializable()
class StudentQuestion {
  @JsonKey(name: 'user_id')
  final String studentId;
  @JsonKey(name: 'session_id')
  final String sessionId;
  final String question;

  StudentQuestion({
    required this.studentId,
    required this.sessionId,
    required this.question,
  });

  factory StudentQuestion.fromJson(Map<String, dynamic> json) =>
      _$StudentQuestionFromJson(json);

  Map<String, dynamic> toJson() => _$StudentQuestionToJson(this);
  Chat toChat() => Chat(role: ChatRole.student, content: question);
}

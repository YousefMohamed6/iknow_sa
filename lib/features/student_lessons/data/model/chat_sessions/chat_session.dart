import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/core/model/json_model.dart';
import 'package:iknow/features/student_lessons/data/model/chat_sessions/chat.dart';

part 'chat_session.g.dart';

@JsonSerializable()
class Chat_Sessions implements JsonModel {
  @override
  @JsonKey(name: 'session_id')
  final String id;
  @JsonKey(name: 'user_id')
  final String userId;
  @JsonKey(name: 'book_id')
  final String bookId;
  @JsonKey(name: 'page_number')
  final int? pageNumber;
  @JsonKey(name: 'subject_id')
  final String subjectId;
  @JsonKey(name: 'grade_id')
  final String gradeId;
  @JsonKey(name: 'full_chat')
  List<Chat> fullChat;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @JsonKey(name: 'updated_at')
  DateTime updatedAt;

  Chat_Sessions({
    required this.id,
    required this.userId,
    required this.bookId,
     this.pageNumber,
    required this.subjectId,
    required this.gradeId,
    required this.fullChat,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Chat_Sessions.fromJson(Map<String, dynamic> json) =>
      _$Chat_SessionsFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$Chat_SessionsToJson(this);
}

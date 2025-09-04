import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/features/student_lessons/data/model/chat_sessions/chat.dart';

part 'chat_model.g.dart';

@JsonSerializable()
class ChatEntity {
  final String name;
  final String lastMessage;
  final DateTime lastMessageTime;
  List<Chat> fullChat;

  ChatEntity({
    required this.name,
    required this.lastMessage,
    required this.lastMessageTime,
    required this.fullChat,
  });

  factory ChatEntity.fromJson(Map<String, dynamic> json) =>
      _$ChatEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ChatEntityToJson(this);
}

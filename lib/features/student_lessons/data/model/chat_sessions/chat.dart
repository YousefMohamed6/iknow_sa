import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/core/enums/chat_role.dart';

part 'chat.g.dart';

@JsonSerializable()
class Chat {
  final ChatRole role;
  final String content;

  Chat({required this.role, required this.content});

  factory Chat.fromJson(Map<String, dynamic> json) => _$ChatFromJson(json);

  Map<String, dynamic> toJson() => _$ChatToJson(this);
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatEntity _$ChatEntityFromJson(Map<String, dynamic> json) => ChatEntity(
  name: json['name'] as String,
  lastMessage: json['lastMessage'] as String,
  lastMessageTime: DateTime.parse(json['lastMessageTime'] as String),
  fullChat: (json['fullChat'] as List<dynamic>)
      .map((e) => Chat.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ChatEntityToJson(ChatEntity instance) =>
    <String, dynamic>{
      'name': instance.name,
      'lastMessage': instance.lastMessage,
      'lastMessageTime': instance.lastMessageTime.toIso8601String(),
      'fullChat': instance.fullChat,
    };

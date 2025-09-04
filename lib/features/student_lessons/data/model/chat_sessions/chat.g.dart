// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Chat _$ChatFromJson(Map<String, dynamic> json) => Chat(
  role: $enumDecode(_$ChatRoleEnumMap, json['role']),
  content: json['content'] as String,
);

Map<String, dynamic> _$ChatToJson(Chat instance) => <String, dynamic>{
  'role': _$ChatRoleEnumMap[instance.role]!,
  'content': instance.content,
};

const _$ChatRoleEnumMap = {ChatRole.ai: 'ai', ChatRole.student: 'student'};

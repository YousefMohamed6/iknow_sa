// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AudioMessageModel _$AudioMessageModelFromJson(Map<String, dynamic> json) =>
    AudioMessageModel(
      id: json['id'] as String,
      fromUser: json['fromUser'] as bool,
      audioBase64: json['audioBase64'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      type:
          $enumDecodeNullable(_$MessageTypeEnumMap, json['type']) ??
          MessageType.audio,
    );

Map<String, dynamic> _$AudioMessageModelToJson(AudioMessageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'audioBase64': instance.audioBase64,
      'fromUser': instance.fromUser,
      'createdAt': instance.createdAt.toIso8601String(),
      'type': _$MessageTypeEnumMap[instance.type]!,
    };

const _$MessageTypeEnumMap = {
  MessageType.text: 'text',
  MessageType.image: 'image',
  MessageType.audio: 'audio',
};

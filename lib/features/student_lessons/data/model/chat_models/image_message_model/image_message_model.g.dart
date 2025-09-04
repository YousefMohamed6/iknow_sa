// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'image_message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ImageMessageModel _$ImageMessageModelFromJson(Map<String, dynamic> json) =>
    ImageMessageModel(
      id: json['id'] as String,
      fromUser: json['fromUser'] as bool,
      imageBase64: json['imageBase64'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      type:
          $enumDecodeNullable(_$MessageTypeEnumMap, json['type']) ??
          MessageType.image,
    );

Map<String, dynamic> _$ImageMessageModelToJson(ImageMessageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'imageBase64': instance.imageBase64,
      'fromUser': instance.fromUser,
      'createdAt': instance.createdAt.toIso8601String(),
      'type': _$MessageTypeEnumMap[instance.type]!,
    };

const _$MessageTypeEnumMap = {
  MessageType.text: 'text',
  MessageType.image: 'image',
  MessageType.audio: 'audio',
};

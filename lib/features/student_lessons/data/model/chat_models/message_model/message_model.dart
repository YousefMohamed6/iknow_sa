import 'package:iknow/core/enums/message_type.dart';
import 'package:iknow/features/student_lessons/data/model/chat_models/audio_message_model/audio_message_model.dart';
import 'package:iknow/features/student_lessons/data/model/chat_models/image_message_model/image_message_model.dart';
import 'package:iknow/features/student_lessons/data/model/chat_models/text_message_model/text_message_model.dart';

abstract interface class IMessageModel {
  final String id;
  final bool fromUser;
  final DateTime createdAt;
  final MessageType type;
  IMessageModel(
    this.createdAt,
    this.type,
    this.id,
    this.fromUser,
  );
  factory IMessageModel.fromJson(Map<String, dynamic> json) {
    final Map<String, MessageType> messageTypeEnumMap = {
      MessageType.text.name: MessageType.text,
      MessageType.image.name: MessageType.image,
      MessageType.audio.name: MessageType.audio,
    };
    final messageType = messageTypeEnumMap[json["type"]];
    switch (messageType) {
      case MessageType.text:
        return TextMessageModel.fromJson(json);
      case MessageType.audio:
        return AudioMessageModel.fromJson(json);
      case MessageType.image:
        return ImageMessageModel.fromJson(json);
      default:
        throw Exception('unknown message type');
    }
  }
  Map<String, dynamic> toJson();
}

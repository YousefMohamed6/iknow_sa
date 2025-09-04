import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/core/enums/message_type.dart';
import 'package:iknow/features/student_lessons/data/model/chat_models/message_model/message_model.dart';

part 'audio_message_model.g.dart';

@JsonSerializable()
class AudioMessageModel implements IMessageModel {
  @override
  final String id;
  final String audioBase64;
  @override
  final bool fromUser;
  @override
  final DateTime createdAt;
  @override
  AudioMessageModel({
    required this.id,
    required this.fromUser,
    required this.audioBase64,
    required this.createdAt,
    this.type = MessageType.audio,
  });

  @override
  factory AudioMessageModel.fromJson(Map<String, dynamic> json) =>
      _$AudioMessageModelFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$AudioMessageModelToJson(this);
  @override
  final MessageType type;
}

import 'package:iknow/core/enums/message_type.dart';
import 'package:iknow/features/student_lessons/data/model/chat_models/message_model/message_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'text_message_model.g.dart';

@JsonSerializable()
class TextMessageModel implements IMessageModel {
  @override
  final String id;
  final String message;
  @override
  final bool fromUser;
  @override
  final DateTime createdAt;

  TextMessageModel({
    required this.id,
    required this.message,
    required this.createdAt,
    required this.fromUser,
    this.type = MessageType.text,
  });

  @override
  factory TextMessageModel.fromJson(Map<String, dynamic> json) =>
      _$TextMessageModelFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$TextMessageModelToJson(this);
  @override
  final MessageType type;
}

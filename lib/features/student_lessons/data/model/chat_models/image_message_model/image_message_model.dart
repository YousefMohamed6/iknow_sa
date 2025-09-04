import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/core/enums/message_type.dart';
import 'package:iknow/features/student_lessons/data/model/chat_models/message_model/message_model.dart';

part 'image_message_model.g.dart';

@JsonSerializable()
class ImageMessageModel implements IMessageModel {
  @override
  final String id;

  final String imageBase64;
  @override
  final bool fromUser;
  @override
  final DateTime createdAt;
  @override
  ImageMessageModel({
    required this.id,
    required this.fromUser,
    required this.imageBase64,
    required this.createdAt,
    this.type = MessageType.image,
  });

  @override
  Map<String, dynamic> toJson() => _$ImageMessageModelToJson(this);
  @override
  factory ImageMessageModel.fromJson(Map<String, dynamic> json) =>
      _$ImageMessageModelFromJson(json);
  @override
  final MessageType type;
}

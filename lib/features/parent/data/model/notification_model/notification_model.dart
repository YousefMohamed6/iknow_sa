import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/core/model/json_model.dart';

part 'notification_model.g.dart';

@JsonSerializable()
class Notifications implements JsonModel {
  @override
  final String id;
  final String title;
  final String body;
  @JsonKey(name: "recipient_id")
  final String recipientId;
  @JsonKey(name: "recipient_type")
  final String recipientType;
  @JsonKey(name: "is_read")
  bool isRead;
  @JsonKey(name: "created_at")
  final DateTime createdAt;

  Notifications({
    required this.id,
    required this.title,
    required this.body,
    required this.recipientId,
    required this.recipientType,
    required this.isRead,
    required this.createdAt,
  });

  factory Notifications.fromJson(Map<String, dynamic> json) =>
      _$NotificationsFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$NotificationsToJson(this);
}

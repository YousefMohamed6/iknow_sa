// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Notifications _$NotificationsFromJson(Map<String, dynamic> json) =>
    Notifications(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      recipientId: json['recipient_id'] as String,
      recipientType: json['recipient_type'] as String,
      isRead: json['is_read'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$NotificationsToJson(Notifications instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'body': instance.body,
      'recipient_id': instance.recipientId,
      'recipient_type': instance.recipientType,
      'is_read': instance.isRead,
      'created_at': instance.createdAt.toIso8601String(),
    };

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parent.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Parents _$ParentsFromJson(Map<String, dynamic> json) => Parents(
  id: json['id'] as String,
  userId: json['firebase_uid'] as String,
  fullName: json['full_name'] as String,
  email: json['email'] as String,
  phone: json['phone'] as String,
  photoUrl: json['profile_image_url'] as String,
  deviceToken: json['device_token'] as String,
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$ParentsToJson(Parents instance) => <String, dynamic>{
  'id': instance.id,
  'firebase_uid': instance.userId,
  'full_name': instance.fullName,
  'email': instance.email,
  'phone': instance.phone,
  'profile_image_url': instance.photoUrl,
  'device_token': instance.deviceToken,
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
};

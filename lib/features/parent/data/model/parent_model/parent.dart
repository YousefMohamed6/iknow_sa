import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/core/model/json_model.dart';

part 'parent.g.dart';

@JsonSerializable()
class Parents implements JsonModel {
  @override
  final String id;
  @JsonKey(name: 'firebase_uid')
  final String userId;
  @JsonKey(name: 'full_name')
  final String fullName;
  final String email;
  final String phone;
  @JsonKey(name: 'profile_image_url')
  String photoUrl;
  @JsonKey(name: 'device_token')
  final String deviceToken;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;
  Parents({
    required this.id,
    required this.userId,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.photoUrl,
    required this.deviceToken,
    required this.createdAt,
    required this.updatedAt,
  });
  factory Parents.fromJson(Map<String, dynamic> json) =>
      _$ParentsFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$ParentsToJson(this);
}

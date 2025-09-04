// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_subscription.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifySubscription _$VerifySubscriptionFromJson(Map<String, dynamic> json) =>
    VerifySubscription(
      receipt: json['receipt'] as String,
      parentId: json['parent_id'] as String,
    );

Map<String, dynamic> _$VerifySubscriptionToJson(VerifySubscription instance) =>
    <String, dynamic>{
      'receipt': instance.receipt,
      'parent_id': instance.parentId,
    };

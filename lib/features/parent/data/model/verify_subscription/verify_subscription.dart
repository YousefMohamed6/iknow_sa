import 'package:freezed_annotation/freezed_annotation.dart';

part 'verify_subscription.g.dart';

@JsonSerializable()
class VerifySubscription {
  final String receipt;
  @JsonKey(name: 'parent_id')
  final String parentId;
  VerifySubscription({
    required this.receipt,
    required this.parentId,
  });
  factory VerifySubscription.fromJson(Map<String, dynamic> json) =>
      _$VerifySubscriptionFromJson(json);

  Map<String, dynamic> toJson() => _$VerifySubscriptionToJson(this);
}

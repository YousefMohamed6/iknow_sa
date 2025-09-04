import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/core/model/json_model.dart';

part 'subscriptions.g.dart';

@JsonSerializable()
class Subscriptions implements JsonModel {
  @override
  final String id;
  @JsonKey(name: 'parent_id')
  final String? parentId;
  @JsonKey(name: 'plan_id')
  final String planId;
  @JsonKey(name: 'purchase_id')
  final String? purchaseId;
  @JsonKey(name: 'start_date')
  final DateTime startDate;
  @JsonKey(name: 'end_date')
  final DateTime endDate;
  @JsonKey(name: 'is_active')
  bool isActive;
  @JsonKey(name: 'is_trial')
  final bool isTrial;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;
  @JsonKey(name: 'platform')
  final String? platform;

  Subscriptions({
    required this.id,
    required this.parentId,
    required this.startDate,
    required this.endDate,
    required this.isActive,
    required this.isTrial,
    required this.createdAt,
    required this.updatedAt,
    required this.platform,
    required this.planId,
    this.purchaseId,
  });
  factory Subscriptions.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionsFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$SubscriptionsToJson(this);
}

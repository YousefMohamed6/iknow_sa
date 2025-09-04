import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/core/model/json_model.dart';

part 'plan_model.g.dart';

@JsonSerializable()
class Plans implements JsonModel {
  @override
  final String id;
  @JsonKey(name: 'product_id')
  final String productId;
  @JsonKey(name: 'name_ar')
  final String arabicName;
  @JsonKey(name: 'name_en')
  final String englishName;
  final double price;
  @JsonKey(name: 'max_students')
  final int maxStudents;
  @JsonKey(name: 'features_ar')
  final List<String> arabicFeatures;
  @JsonKey(name: 'features_en')
  final List<String> englishFeatures;
  @JsonKey(name: 'is_featured')
  final bool isFeatured;
  @JsonKey(name: 'duration_in_days')
  final int durationInDays;
  @JsonKey(name: 'duration_in_months')
  final int durationInMonths;

  Plans({
    required this.id,
    required this.productId,
    required this.arabicName,
    required this.englishName,
    required this.price,
    required this.maxStudents,
    required this.arabicFeatures,
    required this.englishFeatures,
    required this.isFeatured,
    required this.durationInDays,
    required this.durationInMonths,
  });

  factory Plans.fromJson(Map<String, dynamic> json) => _$PlansFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$PlansToJson(this);
}

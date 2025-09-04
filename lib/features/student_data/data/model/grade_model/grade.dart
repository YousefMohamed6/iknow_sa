import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/core/model/json_model.dart';

part 'grade.g.dart';

@JsonSerializable()
class Grades implements JsonModel {
  @override
  final String id;
  @JsonKey(name: 'name_ar')
  final String arabicName;
  @JsonKey(name: 'name_en')
  final String englishName;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @JsonKey(name: 'order_index')
  final int index;

  Grades({
    required this.id,
    required this.arabicName,
    required this.englishName,
    required this.createdAt,
    required this.index,
  });

  factory Grades.fromJson(Map<String, dynamic> json) => _$GradesFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$GradesToJson(this);
}

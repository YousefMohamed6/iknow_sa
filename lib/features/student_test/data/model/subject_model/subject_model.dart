import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/core/model/json_model.dart';

part 'subject_model.g.dart';

@JsonSerializable()
class Subjects implements JsonModel {
  @override
  final String id;
  @JsonKey(name: 'grade_id')
  final String gradeId;
  @JsonKey(name: 'image_url')
  final String imageUrl;
  @JsonKey(name: 'name_ar')
  final String arabicName;
  @JsonKey(name: 'name_en')
  final String englishName;

  const Subjects({
    required this.id,
    required this.gradeId,
    required this.imageUrl,
    required this.arabicName,
    required this.englishName,
  });

  factory Subjects.fromJson(Map<String, dynamic> json) =>
      _$SubjectsFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SubjectsToJson(this);
}

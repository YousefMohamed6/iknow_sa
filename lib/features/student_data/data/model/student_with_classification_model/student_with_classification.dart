import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/features/student_data/data/model/student_model/student.dart';

part 'student_with_classification.g.dart';

@JsonSerializable()
class StudentWithClassification {
  @JsonKey(name: 'student')
  Students data;
  @JsonKey(name: 'success_label')
  final String? classificationLabel;
  @JsonKey(name: 'success_label_image')
  final String? classificationImage;

  factory StudentWithClassification.fromJson(Map<String, dynamic> json) =>
      _$StudentWithClassificationFromJson(json);

  StudentWithClassification({
    required this.data,
    required this.classificationLabel,
    required this.classificationImage,
  });

  Map<String, dynamic> toJson() => _$StudentWithClassificationToJson(this);
}

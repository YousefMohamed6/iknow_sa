import 'package:iknow/core/model/json_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'scheduled_exams.g.dart';

@JsonSerializable()
class Scheduled_Exams implements JsonModel {
  @override
  final String id;
  @JsonKey(name: 'student_id')
  final String studentId;
  @JsonKey(name: 'parent_id')
  final String parentId;
  @JsonKey(name: 'exam_date')
  DateTime? examDate;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  Scheduled_Exams({
    required this.id,
    required this.studentId,
    required this.parentId,
    required this.examDate,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Scheduled_Exams.fromJson(Map<String, dynamic> json) =>
      _$Scheduled_ExamsFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$Scheduled_ExamsToJson(this);
}

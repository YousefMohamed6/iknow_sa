import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/features/student_data/data/model/student_model/student.dart';

part 'student_with_stats.g.dart';

@JsonSerializable()
class StudentWithStats {
  @JsonKey(name: 'student')
  Students data;
  @JsonKey(name: 'rank_in_grade')
  final int? studentRank;
  @JsonKey(name: 'total_students_in_grade')
  final int? totalStudentsInGrade;
  @JsonKey(name: 'last_test_date')
  final DateTime? lastTestDate;
  @JsonKey(name: 'success_rate')
  final double? studentRate;
  @JsonKey(name: 'success_label')
  final String? classificationLabel;
  @JsonKey(name: 'success_label_image')
  final String? classificationImage;

  StudentWithStats({
    required this.data,
    this.studentRank,
    this.totalStudentsInGrade,
    this.lastTestDate,
    this.studentRate,
    this.classificationLabel,
    this.classificationImage,
  });
  factory StudentWithStats.fromJson(Map<String, dynamic> json) =>
      _$StudentWithStatsFromJson(json);

  Map<String, dynamic> toJson() => _$StudentWithStatsToJson(this);
}

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/core/model/json_model.dart';

part 'student_tests.g.dart';

@JsonSerializable()
class Student_Tests implements JsonModel {
  @override
  final String id;
  @JsonKey(name: 'student_id')
  final String studentId;
  @JsonKey(name: 'book_id')
  final String? bookId;
  @JsonKey(name: 'total_questions')
  final int? totalQuestions;
  @JsonKey(name: 'correct_answers')
  final int? correctAnswers;
  @JsonKey(name: 'incorrect_answers')
  final int? incorrectAnswers;
  @JsonKey(name: 'skipped_questions')
  final int? skippedQuestions;
  @JsonKey(name: 'started_at')
  final DateTime startedAt;
  @JsonKey(name: 'completed_at')
  final DateTime? completedAt;
  @JsonKey(name: 'question_set_id')
  final String questionSetId;
  @JsonKey(name: 'is_completed')
  final bool isCompleted;
  @JsonKey(name: 'is_with_gift')
  final bool isWithGift;
  @JsonKey(name: 'is_right_gift')
  final bool isRightGift;

  factory Student_Tests.fromJson(Map<String, dynamic> json) =>
      _$Student_TestsFromJson(json);

  Student_Tests({
    required this.id,
    required this.studentId,
    required this.bookId,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.incorrectAnswers,
    required this.skippedQuestions,
    required this.startedAt,
    required this.completedAt,
    required this.questionSetId,
    required this.isCompleted,
    this.isWithGift = false,
    this.isRightGift = false,
  });
  static String get tableName => 'student_tests';
  @override
  Map<String, dynamic> toJson() => _$Student_TestsToJson(this);
}

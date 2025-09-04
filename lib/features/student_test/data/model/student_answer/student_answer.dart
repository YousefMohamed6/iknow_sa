import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/core/model/json_model.dart';

part 'student_answer.g.dart';

@JsonSerializable()
class Student_Answers implements JsonModel {
  @override
  final String id;
  @JsonKey(name: 'question_id')
  final String questionId;
  @JsonKey(name: 'question_set_id')
  final String questionSetId;
  @JsonKey(name: 'student_id')
  final String studentId;
  @JsonKey(name: 'selected_answer')
  final String? selectedAnswer;
  @JsonKey(name: 'correct_answer')
  final String correctAnswer;
  @JsonKey(name: 'is_correct')
  final bool? isCorrect;

  Student_Answers({
    required this.id,
    required this.questionId,
    required this.questionSetId,
    required this.studentId,
    required this.selectedAnswer,
    required this.correctAnswer,
    required this.isCorrect,
  });
  factory Student_Answers.fromJson(Map<String, dynamic> json) =>
      _$Student_AnswersFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$Student_AnswersToJson(this);
  static String get tableName => "student_answers";
}

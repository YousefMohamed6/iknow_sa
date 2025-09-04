import 'package:freezed_annotation/freezed_annotation.dart';

part 'answer_model.g.dart';

@JsonSerializable()
class AnswerModel {
  @JsonKey(name: 'p_student_id')
  final String studentId;
  @JsonKey(name: 'p_question_id')
  final String questionId;
  @JsonKey(name: 'p_selected_answer')
  final String? selectedAnswer;

  AnswerModel({
    required this.studentId,
    required this.questionId,
    required this.selectedAnswer,
  });

  factory AnswerModel.fromJson(Map<String, dynamic> json) =>
      _$AnswerModelFromJson(json);

  Map<String, dynamic> toJson() => _$AnswerModelToJson(this);
}

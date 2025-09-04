import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/core/enums/quetion_type.dart';
import 'package:iknow/features/student_test/data/model/ai_generated_questions.dart';

part 'multiple_choise_model.g.dart';

@JsonSerializable()
class MultipleChoiseModel implements Ai_Generated_Questions {
  @override
  final String id;
  @override
  @JsonKey(name: 'question_text')
  final String questionText;
  @override
  final List<String> options;
  @override
  @JsonKey(name: 'question_type')
  final QuetionType quetionType;
  @override
  @JsonKey(name: 'correct_answer')
  final String correctAnswer;
  @JsonKey(name: 'question_set_id')
  final String questionSetId;
  MultipleChoiseModel({
    required this.options,
    required this.correctAnswer,
    required this.questionText,
    required this.quetionType,
    required this.questionSetId,
    required this.id,
  });
  factory MultipleChoiseModel.fromJson(Map<String, dynamic> json) =>
      _$MultipleChoiseModelFromJson(json);

  Map<String, dynamic> toJson() => _$MultipleChoiseModelToJson(this);
}

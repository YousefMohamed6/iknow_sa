import 'package:iknow/core/enums/quetion_type.dart';
import 'package:iknow/features/student_test/data/model/multiple_choise/multiple_choise_model.dart';

abstract interface class Ai_Generated_Questions {
  final String id;
  final String questionText;
  final List<String> options;
  final String correctAnswer;
  final QuetionType quetionType;
  Ai_Generated_Questions(
    this.id,
    this.questionText,
    this.options,
    this.correctAnswer,
    this.quetionType,
  );
  factory Ai_Generated_Questions.fromJson(Map<String, dynamic> json) {
    Map types = {
      "mcq": QuetionType.mcq,
      "trueOrFalse": QuetionType.trueOrFalse,
      "multipleChoiceWithImage": QuetionType.multipleChoiceWithImage,
      "completion": QuetionType.completion
    };
    final quetionType = types[json["question_type"]];
    switch (quetionType) {
      case QuetionType.mcq:
        return MultipleChoiseModel.fromJson(json);
      // case "trueOrFalse":
      //   return TrueOrFalse.fromJson(json);
      // case "multipleChoiceWithImage":
      //   return MultipleChoiceWithImage.fromJson(json);
      // case "completion":
      //   return Completion.fromJson(json);
      default:
        throw UnimplementedError();
    }
  }
}

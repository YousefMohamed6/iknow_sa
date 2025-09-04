// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'multiple_choise_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MultipleChoiseModel _$MultipleChoiseModelFromJson(Map<String, dynamic> json) =>
    MultipleChoiseModel(
      options: (json['options'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      correctAnswer: json['correct_answer'] as String,
      questionText: json['question_text'] as String,
      quetionType: $enumDecode(_$QuetionTypeEnumMap, json['question_type']),
      questionSetId: json['question_set_id'] as String,
      id: json['id'] as String,
    );

Map<String, dynamic> _$MultipleChoiseModelToJson(
  MultipleChoiseModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'question_text': instance.questionText,
  'options': instance.options,
  'question_type': _$QuetionTypeEnumMap[instance.quetionType]!,
  'correct_answer': instance.correctAnswer,
  'question_set_id': instance.questionSetId,
};

const _$QuetionTypeEnumMap = {
  QuetionType.mcq: 'mcq',
  QuetionType.trueOrFalse: 'trueOrFalse',
  QuetionType.multipleChoiceWithImage: 'multipleChoiceWithImage',
  QuetionType.completion: 'completion',
};

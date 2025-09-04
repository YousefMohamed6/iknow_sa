// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'test_score.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TestScore _$TestScoreFromJson(Map<String, dynamic> json) => TestScore(
  total: (json['total'] as num).toInt(),
  correct: (json['correct'] as num).toInt(),
  wrong: (json['wrong'] as num).toInt(),
  skipped: (json['skipped'] as num).toInt(),
  questionSetId: json['questionSetId'] as String,
);

Map<String, dynamic> _$TestScoreToJson(TestScore instance) => <String, dynamic>{
  'total': instance.total,
  'correct': instance.correct,
  'wrong': instance.wrong,
  'skipped': instance.skipped,
  'questionSetId': instance.questionSetId,
};

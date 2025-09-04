import 'package:freezed_annotation/freezed_annotation.dart';

part 'test_score.g.dart';

@JsonSerializable()
class TestScore {
  final int total;
  final int correct;
  final int wrong;
  final int skipped;
  final String questionSetId;

  TestScore({
    required this.total,
    required this.correct,
    required this.wrong,
    required this.skipped,
    required this.questionSetId,
  });
  factory TestScore.fromJson(Map<String, dynamic> json) =>
      _$TestScoreFromJson(json);

  Map<String, dynamic> toJson() => _$TestScoreToJson(this);
}

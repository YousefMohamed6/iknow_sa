import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/core/model/json_model.dart';

part 'question_sets.g.dart';

@JsonSerializable()
class Question_Sets implements JsonModel {
  @override
  final String id;
  final String title;
  @JsonKey(name: 'book_id')
  final String bookId;

  Question_Sets({required this.id, required this.title, required this.bookId});
  factory Question_Sets.fromJson(Map<String, dynamic> json) =>
      _$Question_SetsFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$Question_SetsToJson(this);
}

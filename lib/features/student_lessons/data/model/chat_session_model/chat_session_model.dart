import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_session_model.g.dart';

@JsonSerializable()
class ChatSessionModel {
  @JsonKey(name: 'user_id')
  final String studentId;
  @JsonKey(name: 'book_id')
  final String unitId;
  @JsonKey(name: 'page_number')
  final int? pageNumber;
  final String question;
  @JsonKey(name: 'subject_id')
  final String subjectId;
  @JsonKey(name: 'subject_name')
  final String subjectName;
  @JsonKey(name: 'grade_id')
  final String gradeId;
  @JsonKey(name: 'grade_name')
  final String gradeName;

  ChatSessionModel({
    required this.studentId,
    required this.unitId,
    this.pageNumber,
    required this.question,
    required this.subjectId,
    required this.subjectName,
    required this.gradeId,
    required this.gradeName,
  });
  factory ChatSessionModel.fromJson(Map<String, dynamic> json) =>
      _$ChatSessionModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChatSessionModelToJson(this);
}

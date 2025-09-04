import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/core/enums/student/school_term.dart';
import 'package:iknow/core/model/json_model.dart';

part 'student.g.dart';

@JsonSerializable()
class Students implements JsonModel {
  @override
  final String id;
  @JsonKey(name: 'full_name')
  final String fullName;
  @JsonKey(name: 'username')
  final String userName;
  @JsonKey(name: 'grade')
  final String gradeId;
  final SchoolTerm term;
  final int age;
  @JsonKey(name: 'password_hash')
  final String passwordHash;
  @JsonKey(name: 'parent_firebase_uid')
  final String parentId;
  @JsonKey(name: 'avatar_url')
  String photoUrl;
  @JsonKey(name: 'total_points')
  final int totalPoints;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  factory Students.fromJson(Map<String, dynamic> json) =>
      _$StudentsFromJson(json);

  Students({
    required this.id,
    required this.fullName,
    required this.userName,
    required this.gradeId,
    required this.term,
    required this.age,
    required this.totalPoints,
    required this.passwordHash,
    required this.parentId,
    required this.photoUrl,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  Map<String, dynamic> toJson() => _$StudentsToJson(this);
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Students _$StudentsFromJson(Map<String, dynamic> json) => Students(
  id: json['id'] as String,
  fullName: json['full_name'] as String,
  userName: json['username'] as String,
  gradeId: json['grade'] as String,
  term: $enumDecode(_$SchoolTermEnumMap, json['term']),
  age: (json['age'] as num).toInt(),
  totalPoints: (json['total_points'] as num).toInt(),
  passwordHash: json['password_hash'] as String,
  parentId: json['parent_firebase_uid'] as String,
  photoUrl: json['avatar_url'] as String,
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$StudentsToJson(Students instance) => <String, dynamic>{
  'id': instance.id,
  'full_name': instance.fullName,
  'username': instance.userName,
  'grade': instance.gradeId,
  'term': _$SchoolTermEnumMap[instance.term]!,
  'age': instance.age,
  'password_hash': instance.passwordHash,
  'parent_firebase_uid': instance.parentId,
  'avatar_url': instance.photoUrl,
  'total_points': instance.totalPoints,
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
};

const _$SchoolTermEnumMap = {
  SchoolTerm.first: 'first',
  SchoolTerm.second: 'second',
  SchoolTerm.third: 'third',
};

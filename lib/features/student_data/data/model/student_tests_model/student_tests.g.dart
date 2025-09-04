// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_tests.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Student_Tests _$Student_TestsFromJson(Map<String, dynamic> json) =>
    Student_Tests(
      id: json['id'] as String,
      studentId: json['student_id'] as String,
      bookId: json['book_id'] as String?,
      totalQuestions: (json['total_questions'] as num?)?.toInt(),
      correctAnswers: (json['correct_answers'] as num?)?.toInt(),
      incorrectAnswers: (json['incorrect_answers'] as num?)?.toInt(),
      skippedQuestions: (json['skipped_questions'] as num?)?.toInt(),
      startedAt: DateTime.parse(json['started_at'] as String),
      completedAt: json['completed_at'] == null
          ? null
          : DateTime.parse(json['completed_at'] as String),
      questionSetId: json['question_set_id'] as String,
      isCompleted: json['is_completed'] as bool,
      isWithGift: json['is_with_gift'] as bool? ?? false,
      isRightGift: json['is_right_gift'] as bool? ?? false,
    );

Map<String, dynamic> _$Student_TestsToJson(Student_Tests instance) =>
    <String, dynamic>{
      'id': instance.id,
      'student_id': instance.studentId,
      'book_id': instance.bookId,
      'total_questions': instance.totalQuestions,
      'correct_answers': instance.correctAnswers,
      'incorrect_answers': instance.incorrectAnswers,
      'skipped_questions': instance.skippedQuestions,
      'started_at': instance.startedAt.toIso8601String(),
      'completed_at': instance.completedAt?.toIso8601String(),
      'question_set_id': instance.questionSetId,
      'is_completed': instance.isCompleted,
      'is_with_gift': instance.isWithGift,
      'is_right_gift': instance.isRightGift,
    };

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Chat_Sessions _$Chat_SessionsFromJson(Map<String, dynamic> json) =>
    Chat_Sessions(
      id: json['session_id'] as String,
      userId: json['user_id'] as String,
      bookId: json['book_id'] as String,
      pageNumber: (json['page_number'] as num?)?.toInt(),
      subjectId: json['subject_id'] as String,
      gradeId: json['grade_id'] as String,
      fullChat: (json['full_chat'] as List<dynamic>)
          .map((e) => Chat.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$Chat_SessionsToJson(Chat_Sessions instance) =>
    <String, dynamic>{
      'session_id': instance.id,
      'user_id': instance.userId,
      'book_id': instance.bookId,
      'page_number': instance.pageNumber,
      'subject_id': instance.subjectId,
      'grade_id': instance.gradeId,
      'full_chat': instance.fullChat,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

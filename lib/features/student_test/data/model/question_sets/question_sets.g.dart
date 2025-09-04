// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_sets.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Question_Sets _$Question_SetsFromJson(Map<String, dynamic> json) =>
    Question_Sets(
      id: json['id'] as String,
      title: json['title'] as String,
      bookId: json['book_id'] as String,
    );

Map<String, dynamic> _$Question_SetsToJson(Question_Sets instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'book_id': instance.bookId,
    };

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Books _$BooksFromJson(Map<String, dynamic> json) => Books(
  id: json['id'] as String,
  subjectId: json['subject_id'] as String,
  pdfUrl: json['pdf_url'] as String,
  startPage: (json['start_page'] as num).toInt(),
  endPage: (json['end_page'] as num).toInt(),
  arabicTitle: json['title_ar'] as String,
  englishTitle: json['title_en'] as String,
  unitOrder: (json['unit_order'] as num).toInt(),
);

Map<String, dynamic> _$BooksToJson(Books instance) => <String, dynamic>{
  'id': instance.id,
  'subject_id': instance.subjectId,
  'pdf_url': instance.pdfUrl,
  'start_page': instance.startPage,
  'end_page': instance.endPage,
  'unit_order': instance.unitOrder,
  'title_ar': instance.arabicTitle,
  'title_en': instance.englishTitle,
};

import 'package:freezed_annotation/freezed_annotation.dart';

part 'book_model.g.dart';

@JsonSerializable()
class Books {
  final String id;
  @JsonKey(name: 'subject_id')
  final String subjectId;
  @JsonKey(name: 'pdf_url')
  final String pdfUrl;
  @JsonKey(name: 'start_page')
  final int startPage;
  @JsonKey(name: 'end_page')
  final int endPage;
  @JsonKey(name: 'unit_order')
  final int unitOrder;
  @JsonKey(name: 'title_ar')
  final String arabicTitle;
  @JsonKey(name: 'title_en')
  final String englishTitle;

  Books({
    required this.id,
    required this.subjectId,
    required this.pdfUrl,
    required this.startPage,
    required this.endPage,
    required this.arabicTitle,
    required this.englishTitle,
    required this.unitOrder,
  });
  factory Books.fromJson(Map<String, dynamic> json) => _$BooksFromJson(json);
  Map<String, dynamic> toJson() => _$BooksToJson(this);
}

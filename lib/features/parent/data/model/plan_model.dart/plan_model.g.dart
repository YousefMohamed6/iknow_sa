// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Plans _$PlansFromJson(Map<String, dynamic> json) => Plans(
  id: json['id'] as String,
  productId: json['product_id'] as String,
  arabicName: json['name_ar'] as String,
  englishName: json['name_en'] as String,
  price: (json['price'] as num).toDouble(),
  maxStudents: (json['max_students'] as num).toInt(),
  arabicFeatures: (json['features_ar'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  englishFeatures: (json['features_en'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  isFeatured: json['is_featured'] as bool,
  durationInDays: (json['duration_in_days'] as num).toInt(),
  durationInMonths: (json['duration_in_months'] as num).toInt(),
);

Map<String, dynamic> _$PlansToJson(Plans instance) => <String, dynamic>{
  'id': instance.id,
  'product_id': instance.productId,
  'name_ar': instance.arabicName,
  'name_en': instance.englishName,
  'price': instance.price,
  'max_students': instance.maxStudents,
  'features_ar': instance.arabicFeatures,
  'features_en': instance.englishFeatures,
  'is_featured': instance.isFeatured,
  'duration_in_days': instance.durationInDays,
  'duration_in_months': instance.durationInMonths,
};

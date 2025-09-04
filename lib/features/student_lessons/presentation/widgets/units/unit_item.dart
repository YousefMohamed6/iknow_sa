import 'package:flutter/material.dart';
import 'package:iknow/core/extentions/to_arabic_numbers.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/features/student_lessons/data/model/unit_model/book_model.dart';
import 'package:iknow/generated/app_localizations.dart';

class UnitItem extends StatelessWidget {
  const UnitItem({super.key, required this.unit, required this.onTap});
  final Books unit;
  final Function(Books unit) onTap;

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final appLocalizations = AppLocalizations.of(context)!;
    return ListTile(
      leading: Image.asset(AppImages.checkMark),
      title: Text(
        isArabic ? unit.arabicTitle : unit.englishTitle,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      subtitle: Text(
        '${appLocalizations.pages} ${unit.startPage.toString().toArabicNumbers()} / ${unit.endPage.toString().toArabicNumbers()} ',
        style: Theme.of(context).textTheme.bodySmall,
      ),
      onTap: () async => await onTap(unit),
    );
  }
}

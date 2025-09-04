import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:iknow/core/utils/constants/app_router.dart';

extension ArabicNumberExtension on String {
  String toArabicNumbers() {
    final context = AppRouter.navigationKey.currentContext!;
    final locale = Localizations.localeOf(context).languageCode;
    if (locale != 'ar') return this;
    final englishToArabicDigits = {
      '0': '٠',
      '1': '١',
      '2': '٢',
      '3': '٣',
      '4': '٤',
      '5': '٥',
      '6': '٦',
      '7': '٧',
      '8': '٨',
      '9': '٩',
    };
    return split('').map((char) {
      return englishToArabicDigits[char] ?? char;
    }).join();
  }
}

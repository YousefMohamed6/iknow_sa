import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/utils/constants/app_validator.dart';
import 'package:iknow/core/widgets/custom_text_field_with_lable.dart';
import 'package:iknow/generated/app_localizations.dart';

class FullNameTextField extends StatelessWidget {
  const FullNameTextField({
    super.key,
    required this.fullNameTextController,
  });

  final TextEditingController fullNameTextController;
  @override
  Widget build(BuildContext context) {
    return CustomTextFieldWithLable(
      lableText: AppLocalizations.of(context)!.fullName,
      controller: fullNameTextController,
      prefixIcon: Icon(
        Icons.person_outline,
        size: 20.w,
      ),
      hintText: AppLocalizations.of(context)!.enterFullName,
      validator: (value) {
        bool isValid = AppValidator.isValidName(value!);
        if (!isValid) {
          return AppLocalizations.of(context)!.fullNameError;
        } else {
          return null;
        }
      },
    );
  }
}

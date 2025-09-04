import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/widgets/custom_text_field_with_lable.dart';
import 'package:iknow/generated/app_localizations.dart';

class UserNameTextField extends StatelessWidget {
  const UserNameTextField({
    super.key,
    required this.userNameTextController,
  });

  final TextEditingController userNameTextController;
  @override
  Widget build(BuildContext context) {
    return CustomTextFieldWithLable(
      lableText: AppLocalizations.of(context)!.userName,
      controller: userNameTextController,
      prefixIcon: Icon(
        Icons.person_outline,
        size: 20.w,
      ),
      hintText: AppLocalizations.of(context)!.userNameError,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return AppLocalizations.of(context)!.userNameError;
        } else {
          return null;
        }
      },
    );
  }
}

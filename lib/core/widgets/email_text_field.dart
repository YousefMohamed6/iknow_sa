import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/utils/constants/app_validator.dart';
import 'package:iknow/core/widgets/custom_text_field_with_lable.dart';
import 'package:iknow/l10n.dart';

class EmailTextField extends StatelessWidget {
  const EmailTextField({super.key, required this.emailTextController});
  final TextEditingController emailTextController;
  @override
  Widget build(BuildContext context) {
    return CustomTextFieldWithLable(
      lableText: AppLocalizations.of(context)!.email,
      hintText: AppLocalizations.of(context)!.enterEmail,
      controller: emailTextController,
      prefixIcon: Icon(
        Icons.email_outlined,
        size: 20.w,
      ),
      keyboardType: TextInputType.emailAddress,
      validator: (email) {
        bool isValid = AppValidator.isValidEmail(email!);
        if (!isValid) {
          return AppLocalizations.of(context)!.emailError;
        } else {
          return null;
        }
      },
    );
  }
}

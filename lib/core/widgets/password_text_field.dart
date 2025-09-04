import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/utils/constants/app_validator.dart';
import 'package:iknow/core/widgets/custom_text_field_with_lable.dart';
import 'package:iknow/generated/app_localizations.dart';

class PasswordTextField extends StatelessWidget {
  const PasswordTextField({
    super.key,
    required this.passwordTextController,
    required this.obscurePassword,
    required this.toggleObscure,
  });
  final TextEditingController passwordTextController;
  final bool obscurePassword;
  final VoidCallback toggleObscure;
  @override
  Widget build(BuildContext context) {
    return CustomTextFieldWithLable(
      lableText: AppLocalizations.of(context)!.password,
      hintText: AppLocalizations.of(context)!.enterPassword,
      controller: passwordTextController,
      obscureText: obscurePassword,
      keyboardType: TextInputType.visiblePassword,
      prefixIcon: Icon(
        Icons.lock_outline,
        size: 20.w,
      ),
      suffixIcon: IconButton(
        onPressed: toggleObscure,
        icon: Icon(
          obscurePassword
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined,
          size: 20.w,
        ),
      ),
      validator: (password) {
        bool isValid = AppValidator.isValidPassword(password!);
        if (!isValid) {
          return AppLocalizations.of(context)!.passwordError;
        } else {
          return null;
        }
      },
    );
  }
}

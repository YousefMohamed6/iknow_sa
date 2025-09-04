import 'package:flutter/material.dart';
import 'package:iknow/core/utils/constants/app_validator.dart';
import 'package:iknow/core/widgets/custom_text_field_with_lable.dart';
import 'package:iknow/features/auth/presentation/manager/update_password_manager.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:provider/provider.dart';

class ConfirmPasswordTextField extends StatelessWidget {
  const ConfirmPasswordTextField({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<UpdatePasswordManager>();
    return CustomTextFieldWithLable(
      lableText: AppLocalizations.of(context)!.confimPassword,
      hintText: AppLocalizations.of(context)!.enterConfimPassword,
      controller: authProvider.cofimPasswordTextController,
      obscureText: authProvider.obscurePassword,
      keyboardType: TextInputType.visiblePassword,
      prefixIcon: Icon(
        Icons.lock_outline,
      ),
      validator: (value) {
        final bool isValid = AppValidator.isMatchedPassword(
          password: authProvider.passwordTextController.text,
          confirmPassword: value!,
        );
        if (!isValid) {
          return AppLocalizations.of(context)!.matchPassword;
        }
        return null;
      },
      suffixIcon: IconButton(
        onPressed: authProvider.togglePassword,
        icon: Icon(
          authProvider.obscurePassword
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined,
        ),
      ),
    );
  }
}

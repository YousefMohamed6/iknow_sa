import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/widgets/custom_back_button.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/core/widgets/password_text_field.dart';
import 'package:iknow/features/auth/presentation/manager/update_password_manager.dart';
import 'package:iknow/features/auth/presentation/widgets/confirm_password_text_field.dart';
import 'package:iknow/features/auth/presentation/widgets/custom_title.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:provider/provider.dart';

class UpdatePasswordView extends StatelessWidget {
  const UpdatePasswordView({super.key});
  static const routeName = '/update-password';
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UpdatePasswordManager>();
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [CustomBackButton()],
      ),
      body: SafeArea(
        child: Form(
          key: provider.formKey,
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
            children: [
              SizedBox(height: 72.h),
              CustomTitle(
                title: AppLocalizations.of(context)!.changePassword,
                subtitle: AppLocalizations.of(context)!.chanegPasswordMessage,
              ),
              SizedBox(height: 36.h),
              PasswordTextField(
                passwordTextController: provider.passwordTextController,
                obscurePassword: provider.obscurePassword,
                toggleObscure: provider.togglePassword,
              ),
              SizedBox(height: 16.h),
              ConfirmPasswordTextField(),
              SizedBox(height: 36.h),
              CustomButton(
                text: AppLocalizations.of(context)!.confirm,
                onPressed: () async {
                  await provider.updatePassword();
                },
              ),
              CustomButton(
                text: AppLocalizations.of(context)!.skipChangePassword,
                textColor: Theme.of(context).colorScheme.onSecondary,
                buttonColor: Theme.of(context).colorScheme.secondary,
                onPressed: () => context.pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

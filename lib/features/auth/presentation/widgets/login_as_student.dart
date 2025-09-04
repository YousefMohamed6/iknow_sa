import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/core/widgets/password_text_field.dart';
import 'package:iknow/core/widgets/user_name_text_field.dart';
import 'package:iknow/features/auth/presentation/manager/login_manager.dart';
import 'package:iknow/generated/app_localizations.dart';

class LoginAsStudent extends StatelessWidget {
  const LoginAsStudent({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<LoginManager>();
    return Form(
      key: provider.studentFormKey,
      child: Column(
        children: [
          UserNameTextField(
            userNameTextController: provider.userNameTextController,
          ),
          SizedBox(height: 16.h),
          PasswordTextField(
            passwordTextController: provider.passwordTextController,
            obscurePassword: context.watch<LoginManager>().obscurePassword,
            toggleObscure: provider.togglePassword,
          ),
          SizedBox(height: 32.h),
          ValueListenableBuilder(
            valueListenable: provider.isStudentLoading,
            builder: (context, value, child) {
              return IndexedStack(
                index: value ? 0 : 1,
                children: [
                  Center(child: const CircularProgressIndicator()),
                  CustomButton(
                    text: AppLocalizations.of(context)!.login,
                    onPressed: provider.loginWithEmail,
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

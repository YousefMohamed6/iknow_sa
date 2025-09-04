import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/core/widgets/email_text_field.dart';
import 'package:iknow/core/widgets/password_text_field.dart';
import 'package:iknow/features/auth/presentation/manager/login_manager.dart';
import 'package:iknow/features/auth/presentation/views/forget_password_view.dart';
import 'package:iknow/features/auth/presentation/views/sign_up_view.dart';
import 'package:iknow/features/auth/presentation/widgets/custom_auth_button.dart';
import 'package:iknow/features/auth/presentation/widgets/custom_row.dart';
import 'package:iknow/generated/app_localizations.dart';

class LoginAsParent extends StatelessWidget {
  const LoginAsParent({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.read<LoginManager>();
    return Form(
      key: provider.parentFormKey,
      child: Column(
        children: [
          EmailTextField(emailTextController: provider.emailTextController),
          SizedBox(height: 16.h),
          PasswordTextField(
            passwordTextController: provider.passwordTextController,
            obscurePassword: context.watch<LoginManager>().obscurePassword,
            toggleObscure: provider.togglePassword,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () =>
                    context.pushNamed(ForgetPasswordView.routeName),
                child: Text(
                  AppLocalizations.of(context)!.forgotPassword,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(),
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          ValueListenableBuilder(
            valueListenable: provider.isParentLoading,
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
          CustomButton(
            text: AppLocalizations.of(context)!.loginWithPhoneNumber,
            textColor: Theme.of(context).colorScheme.onSecondary,
            buttonColor: Theme.of(context).colorScheme.secondary,
            onPressed: provider.loginWithPhone,
          ),
          CustomRow(
            lable: AppLocalizations.of(context)!.dontHaveAccount,
            textButton: AppLocalizations.of(context)!.createAccount,
            onPressed: () => context.goNamed(SignUpView.routeName),
          ),
          SizedBox(height: 24.h),
          Text(
            AppLocalizations.of(context)!.or,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          SizedBox(height: 4.h),
          IndexedStack(
            index: Platform.isAndroid ? 0 : 1,
            children: [
              ValueListenableBuilder(
                valueListenable: provider.isFacebookLoading,
                builder: (context, value, child) {
                  return IndexedStack(
                    index: value ? 0 : 1,
                    children: [
                      Center(child: const CircularProgressIndicator()),
                      CustomAuthButton(
                        text: AppLocalizations.of(context)!.loginWithFacebook,
                        onPressed: provider.loginWithFacebook,
                        iconPath: AppImages.facebookLogo,
                      ),
                    ],
                  );
                },
              ),
              ValueListenableBuilder(
                valueListenable: provider.isAppleLoading,
                builder: (context, value, child) {
                  return IndexedStack(
                    index: value ? 0 : 1,
                    children: [
                      Center(child: const CircularProgressIndicator()),
                      CustomAuthButton(
                        text: AppLocalizations.of(context)!.loginWithApple,
                        onPressed: provider.loginWithApple,
                        iconPath: AppImages.appleLogo,
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
          ValueListenableBuilder(
            valueListenable: provider.isGoogleLoading,
            builder: (context, value, child) {
              return IndexedStack(
                index: value ? 0 : 1,
                children: [
                  Center(child: const CircularProgressIndicator()),
                  CustomAuthButton(
                    text: AppLocalizations.of(context)!.loginWithGoogle,
                    onPressed: provider.loginWithGoogle,
                    iconPath: AppImages.googleLogo,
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

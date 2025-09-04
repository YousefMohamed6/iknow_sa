import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/core/widgets/email_text_field.dart';
import 'package:iknow/core/widgets/full_name_text_field.dart';
import 'package:iknow/core/widgets/password_text_field.dart';
import 'package:iknow/core/widgets/phone_text_field.dart';
import 'package:iknow/features/auth/presentation/manager/sign_up_manager.dart';
import 'package:iknow/features/auth/presentation/views/login_view.dart';
import 'package:iknow/features/auth/presentation/widgets/custom_row.dart';
import 'package:iknow/features/auth/presentation/widgets/custom_title.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:provider/provider.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});
  static const routeName = '/signUp';
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SignUpManager>();
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: provider.formKey,
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
            children: [
              SizedBox(height: 8.h),
              CustomTitle(
                title: AppLocalizations.of(context)!.welcome,
                subtitle: AppLocalizations.of(context)!.signUpToContinue,
              ),
              SizedBox(height: 32.h),
              FullNameTextField(
                fullNameTextController: provider.fullNameTextController,
              ),
              SizedBox(height: 16.h),
              EmailTextField(emailTextController: provider.emailTextController),
              SizedBox(height: 16.h),
              PhoneTextField(
                phoneTextController: provider.phoneTextController,
                selectedCode: provider.phoneCode,
                onSelect: provider.selectPhoneCode,
              ),
              SizedBox(height: 16.h),
              PasswordTextField(
                passwordTextController: provider.passwordTextController,
                obscurePassword: provider.obscurePassword,
                toggleObscure: provider.togglePassword,
              ),
              SizedBox(height: 16.h),
              ValueListenableBuilder(
                valueListenable: provider.isLoading,
                builder: (context, value, child) {
                  return IndexedStack(
                    index: value ? 0 : 1,
                    children: [
                      const Center(child: CircularProgressIndicator()),
                      CustomButton(
                        text: AppLocalizations.of(context)!.signUp,
                        onPressed: provider.signUp,
                      ),
                    ],
                  );
                },
              ),
              CustomRow(
                lable: AppLocalizations.of(context)!.haveAccount,
                textButton: AppLocalizations.of(context)!.loginNow,
                onPressed: () => context.goNamed(LoginView.routeName),
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}

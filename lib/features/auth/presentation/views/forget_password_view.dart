import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/core/widgets/email_text_field.dart';
import 'package:iknow/core/widgets/phone_text_field.dart';
import 'package:iknow/features/auth/presentation/manager/forget_password_manager.dart';
import 'package:iknow/features/auth/presentation/widgets/custom_select_button.dart';
import 'package:iknow/features/auth/presentation/widgets/custom_title.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:provider/provider.dart';

class ForgetPasswordView extends StatelessWidget {
  const ForgetPasswordView({super.key});
  static const routeName = '/forget-password';
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final provider = Provider.of<ForgetPasswordManager>(context);
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
          children: [
            SizedBox(height: 8.h),
            CustomTitle(
              title: AppLocalizations.of(context)!.forgotPassword,
              subtitle: AppLocalizations.of(
                context,
              )!.forgetPasswordInstructions,
            ),
            SizedBox(height: 32.h),
            CustomSelectButtons(
              isFirstSelected: Provider.of<ForgetPasswordManager>(
                context,
              ).isEmail,
              fristButtonText: AppLocalizations.of(context)!.email,
              secondButtonText: AppLocalizations.of(context)!.phone,
              firstIcon: Icons.email,
              secondIcon: Icons.phone,
            ),
            SizedBox(height: 32.h),
            ValueListenableBuilder<bool>(
              valueListenable: Provider.of<ForgetPasswordManager>(
                context,
              ).isEmail,
              builder: (context, value, child) {
                return IndexedStack(
                  index: value ? 0 : 1,
                  children: [
                    Form(
                      key: provider.emailFormKey,
                      child: EmailTextField(
                        emailTextController: Provider.of<ForgetPasswordManager>(
                          context,
                        ).emailTextController,
                      ),
                    ),
                    Form(
                      key: provider.phoneFormKey,
                      child: PhoneTextField(
                        phoneTextController: Provider.of<ForgetPasswordManager>(
                          context,
                        ).phoneTextController,
                        selectedCode: Provider.of<ForgetPasswordManager>(
                          context,
                        ).phoneCode,
                        onSelect: Provider.of<ForgetPasswordManager>(
                          context,
                        ).selectPhoneCode,
                      ),
                    ),
                  ],
                );
              },
            ),
            SizedBox(height: 48.h),
            ValueListenableBuilder(
              valueListenable: Provider.of<ForgetPasswordManager>(
                context,
              ).isLoading,
              builder: (context, value, child) {
                return IndexedStack(
                  index: value ? 0 : 1,
                  children: [
                    const Center(child: CircularProgressIndicator()),
                    CustomButton(
                      text: AppLocalizations.of(context)!.continue_button,
                      onPressed: Provider.of<ForgetPasswordManager>(
                        context,
                      ).forgetPassword,
                    ),
                  ],
                );
              },
            ),
            CustomButton(
              text: AppLocalizations.of(context)!.cancel,
              textColor: Theme.of(context).colorScheme.onSecondary,
              buttonColor: Theme.of(context).colorScheme.secondary,
              onPressed: () => context.pop(),
            ),
          ],
        ),
      ),
    );
  }
}

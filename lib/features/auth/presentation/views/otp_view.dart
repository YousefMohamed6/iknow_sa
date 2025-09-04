import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/extentions/format_phone.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/features/auth/data/model/otp_data.dart';
import 'package:iknow/features/auth/presentation/manager/otp_manager.dart';
import 'package:iknow/features/auth/presentation/widgets/custom_otp_field.dart';
import 'package:iknow/features/auth/presentation/widgets/custom_title.dart';
import 'package:iknow/features/auth/presentation/widgets/resend_code.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:provider/provider.dart';

class OTPView extends StatelessWidget {
  const OTPView({super.key, required this.onSuccess});
  final Future<void> Function(AuthCredential credential) onSuccess;
  static const routeName = '/otp';
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final appLocalizations = AppLocalizations.of(context)!;
    final provider = context.watch<OTPManager>();
    final data = GoRouterState.of(context).uri.queryParameters;
    final otp = OTPData.fromJson(data);
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: provider.formKey,
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
            children: [
              SizedBox(height: 8.h),
              CustomTitle(
                title: appLocalizations.confirm_otp,
                subtitle: otp.phoneNumber.maskPhone(
                  phone: otp.phoneNumber,
                  phoneCode: otp.phoneCode,
                ),
              ),
              SizedBox(height: 32.h),
              Directionality(
                textDirection: TextDirection.ltr,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomOtpField(controller: provider.f1),
                    CustomOtpField(controller: provider.f2),
                    CustomOtpField(controller: provider.f3),
                    CustomOtpField(controller: provider.f4),
                    CustomOtpField(controller: provider.f5),
                    CustomOtpField(controller: provider.f6, isLastField: true),
                  ],
                ),
              ),
              SizedBox(height: 16.h),
              ReSendCode(),
              SizedBox(height: 32.h),
              ValueListenableBuilder(
                valueListenable: provider.isLoading,
                builder: (context, value, child) {
                  return IndexedStack(
                    index: provider.isLoading.value ? 0 : 1,
                    children: [
                      const Center(child: CircularProgressIndicator()),
                      CustomButton(
                        text: appLocalizations.confirm,
                        onPressed: () => provider.verifyOtp(
                          onSuccess: onSuccess,
                          onError: () async {
                            otp.isSignUp
                                ? await FirebaseAuth.instance.currentUser
                                      ?.delete()
                                : null;
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
              CustomButton(
                text: appLocalizations.back,
                onPressed: () {
                  context.pop();
                },
                textColor: Theme.of(context).colorScheme.onSecondary,
                buttonColor: Theme.of(context).colorScheme.secondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

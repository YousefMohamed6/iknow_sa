import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/core/widgets/phone_text_field.dart';
import 'package:iknow/features/auth/presentation/manager/login_manager.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:provider/provider.dart';

class LoginWithPhoneBottomSheet extends StatelessWidget {
  const LoginWithPhoneBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LoginManager>();
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16.w,
        right: 16.w,
        top: 16.h,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PhoneTextField(
            onSelect: provider.selectPhoneCode,
            selectedCode: provider.phoneCode,
            phoneTextController: provider.phoneTextController,
          ),
          SizedBox(height: 16.h),
          CustomButton(
            text: AppLocalizations.of(context)!.login,
            onPressed: () {
              context.pop();
              provider.navigateToVerifyPhone();
            },
          ),
        ],
      ),
    );
  }
}

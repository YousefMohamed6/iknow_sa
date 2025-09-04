import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/features/auth/presentation/manager/login_manager.dart';
import 'package:iknow/features/auth/presentation/widgets/custom_select_button.dart';
import 'package:iknow/features/auth/presentation/widgets/custom_title.dart';
import 'package:iknow/features/auth/presentation/widgets/login_as_parent.dart';
import 'package:iknow/features/auth/presentation/widgets/login_as_student.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:provider/provider.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});
  static const routeName = '/login';
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
          children: [
            CustomTitle(
              title: AppLocalizations.of(context)!.welcomeBack,
              subtitle: AppLocalizations.of(context)!.signInToContinue,
            ),
            SizedBox(height: 16.h),
            CustomSelectButtons(
              isFirstSelected: Provider.of<LoginManager>(context).isParent,
              fristButtonText: AppLocalizations.of(context)!.loginWithParent,
              secondButtonText: AppLocalizations.of(context)!.loginWithSon,
            ),
            SizedBox(height: 16.h),
            ValueListenableBuilder<bool>(
              valueListenable: Provider.of<LoginManager>(context).isParent,
              builder: (context, value, child) {
                return IndexedStack(
                  index: value ? 0 : 1,
                  children: const [
                    LoginAsParent(),
                    LoginAsStudent(),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/features/splash/presentation/views/splash_view.dart';
import 'package:iknow/generated/app_localizations.dart';

class CustomErrorWidget extends StatelessWidget {
  const CustomErrorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Material(
      color: Colors.white,
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(AppImages.errorIcon, color: Colors.black),
              SizedBox(height: 16.h),
              Text(
                AppLocalizations.of(context)!.somethingWentWrong,
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8.h),
              CustomButton(
                text: AppLocalizations.of(context)!.restart,
                onPressed: () => context.goNamed(SplashScreen.routeName),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

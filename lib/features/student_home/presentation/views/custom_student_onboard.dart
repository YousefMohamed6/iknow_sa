import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/features/onBoard/presentation/widgets/onboard_item.dart';
import 'package:iknow/generated/app_localizations.dart';

class CustomStudentOnboard extends StatelessWidget {
  const CustomStudentOnboard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subTitle,
    required this.buttonText,
    required this.onPressed,
    required this.onSkip,
  });
  final String imagePath;
  final String title;
  final String subTitle;
  final String buttonText;
  final VoidCallback onPressed;
  final VoidCallback onSkip;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
          child: Column(
            children: [
              Expanded(
                child: OnBoardItem(
                  imagePath: imagePath,
                  title: title,
                  subTitle: subTitle,
                ),
              ),
              CustomButton(
                text: buttonText,
                onPressed: onPressed,
              ),
              SizedBox(height: 8.h),
              CustomButton(
                text: AppLocalizations.of(context)!.skip,
                buttonColor: Theme.of(context).colorScheme.secondary,
                textColor: Theme.of(context).colorScheme.onSecondary,
                onPressed: onSkip,
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}

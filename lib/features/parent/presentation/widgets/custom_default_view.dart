import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/widgets/custom_button.dart';

class CustomDefaultView extends StatelessWidget {
  const CustomDefaultView({
    super.key,
    required this.title,
    required this.message,
    required this.imagePath,
    required this.onAddPressed,
    required this.onSkipPressed,
    required this.firstButtonText,
    required this.secondButtonText,
    this.icon,
  });
  final String title;
  final String message;
  final String firstButtonText;
  final String secondButtonText;
  final String imagePath;
  final VoidCallback onAddPressed;
  final VoidCallback onSkipPressed;
  final IconData? icon;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Padding(
      padding: EdgeInsets.all(size.width * 0.05),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(imagePath, height: size.height * 0.25),
          SizedBox(height: 16.h),
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 8.h),
          Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w300),
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  prefixIcon: icon,
                  text: firstButtonText,
                  onPressed: onAddPressed,
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: CustomButton(
                  text: secondButtonText,
                  textColor: Theme.of(context).colorScheme.onSecondary,
                  buttonColor: Theme.of(context).colorScheme.secondary,
                  onPressed: onSkipPressed,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

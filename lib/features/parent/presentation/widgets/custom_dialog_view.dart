import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/widgets/custom_button.dart';

class CustomDialogView extends StatelessWidget {
  const CustomDialogView({
    super.key,
    required this.title,
    required this.message,
    required this.imagePath,
    required this.onPressed,
    required this.buttonText,
    this.closeIcon,
  });
  final String title;
  final String message;
  final String imagePath;
  final String buttonText;
  final VoidCallback onPressed;
  final Widget? closeIcon;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
          children: [
            closeIcon ?? CloseIcon(),
            SizedBox(height: 16.h),
            Image.asset(imagePath, height: size.height * 0.5),
            SizedBox(height: 16.h),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontSize: 18.sp,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: Colors.white),
            ),
            SizedBox(height: 36.h),
            CustomButton(
              text: buttonText,
              textColor: Theme.of(context).colorScheme.onSecondary,
              buttonColor: Theme.of(context).colorScheme.secondary,
              onPressed: onPressed,
            ),
          ],
        ),
      ),
    );
  }
}

class CloseIcon extends StatelessWidget {
  const CloseIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: InkWell(
        onTap: () => context.pop(),
        child: Container(
          width: 40.w,
          height: 40.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 1),
          ),
          child: Icon(Icons.close, color: Colors.white, size: 32.w),
        ),
      ),
    );
  }
}

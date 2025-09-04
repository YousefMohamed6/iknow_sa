import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/generated/app_localizations.dart';

class CustomBackButton extends StatelessWidget {
  const CustomBackButton({super.key, this.onTap, this.text, this.textColor});
  final void Function()? onTap;
  final String? text;
  final Color? textColor;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => context.pop(),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
        margin: EdgeInsetsDirectional.only(end: 8.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4.r),
          border: Border.all(
            color: textColor ??
                Theme.of(context).colorScheme.onSecondary.withOpacity(0.25),
          ),
        ),
        child: Row(
          children: [
            Text(
              text ?? AppLocalizations.of(context)!.back,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: textColor,
                  ),
            ),
            SizedBox(width: 4.w),
            Icon(
              Icons.arrow_forward_ios_outlined,
              size: 12.sp,
              color: textColor,
            ),
          ],
        ),
      ),
    );
  }
}

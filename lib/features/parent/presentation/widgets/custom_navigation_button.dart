import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomNavigatorButton extends StatelessWidget {
  const CustomNavigatorButton({
    super.key,
    this.onPressed,
    required this.title,
    this.icon,
    this.buttonColor,
    this.textColor,
    this.verticalPadding,
  });
  final String title;
  final VoidCallback? onPressed;
  final Widget? icon;
  final Color? buttonColor;
  final Color? textColor;
  final double? verticalPadding;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        margin: EdgeInsetsDirectional.only(
          start: 4.w,
        ),
        padding: EdgeInsets.symmetric(
          vertical: verticalPadding ?? 12.h,
          horizontal: 16.w,
        ),
        decoration: BoxDecoration(
          color: buttonColor,
          border: Border.all(
            color: Theme.of(context).colorScheme.onSecondary.withOpacity(0.25),
          ),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
            ),
            const Spacer(),
            icon ??
                Icon(
                  Icons.arrow_forward_ios,
                  color: Theme.of(context).colorScheme.onSecondary,
                ),
          ],
        ),
      ),
    );
  }
}

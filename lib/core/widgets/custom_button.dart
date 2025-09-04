import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.buttonColor,
    this.textColor,
    required this.onPressed,
    this.prefixIcon,
    this.iconColor,
    this.borderColor,
    this.suffixIcon,
    this.suffixIconColor,
  });
  final String text;
  final Color? textColor;
  final Color? buttonColor;
  final void Function() onPressed;
  final IconData? prefixIcon;
  final Color? iconColor;
  final Color? borderColor;
  final IconData? suffixIcon;
  final Color? suffixIconColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8.h),
        padding: EdgeInsets.all(8.h),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: borderColor ?? Colors.transparent),
          borderRadius: BorderRadius.circular(8.r),
          color: buttonColor ?? Theme.of(context).primaryColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (prefixIcon != null)
              Icon(prefixIcon, color: iconColor, size: 20.w),
            if (prefixIcon != null) SizedBox(width: 4.w),
            Flexible(
              child: Text(
                text,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                softWrap: true,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: textColor ?? Theme.of(context).colorScheme.onPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (suffixIcon != null) SizedBox(width: 4.w),
            if (suffixIcon != null)
              Icon(suffixIcon, color: suffixIconColor, size: 20.w),
          ],
        ),
      ),
    );
  }
}

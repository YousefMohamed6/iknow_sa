import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/widgets/custom_text_field.dart';

class CustomTextFieldWithLable extends StatelessWidget {
  const CustomTextFieldWithLable({
    super.key,
    required this.controller,
    this.validator,
    required this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText,
    required this.lableText,
    this.keyboardType,
  });
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final String hintText;
  final String lableText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool? obscureText;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          lableText,
          textAlign: TextAlign.start,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        SizedBox(height: 8.h),
        CustomTextField(
          keyboardType: keyboardType,
          controller: controller,
          validator: validator,
          hintText: hintText,
          obscureText: obscureText,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
        ),
      ],
    );
  }
}

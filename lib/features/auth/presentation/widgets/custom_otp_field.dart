import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomOtpField extends StatelessWidget {
  const CustomOtpField({
    super.key,
    this.isLastField = false,
    required this.controller,
  });
  final TextEditingController controller;
  final bool isLastField;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48.h,
      width: 48.w,
      child: TextField(
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        inputFormatters: [
          LengthLimitingTextInputFormatter(1),
          FilteringTextInputFormatter.digitsOnly,
        ],
        decoration: InputDecoration(
          hintText: '.',
          hintStyle: Theme.of(context).textTheme.titleSmall!.copyWith(
                fontSize: 16.sp,
              ),
        ),
        controller: controller,
        onTapOutside: (event) => FocusScope.of(context).unfocus(),
        onChanged: (value) {
          if (isLastField) {
            return;
          }
          if (value.isNotEmpty) FocusScope.of(context).nextFocus();
        },
      ),
    );
  }
}

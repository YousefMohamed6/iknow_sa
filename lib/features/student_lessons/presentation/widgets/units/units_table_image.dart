import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/utils/constants/app_images.dart';

class UnitsTableImage extends StatelessWidget {
  const UnitsTableImage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(),
        image: DecorationImage(
          image: AssetImage(AppImages.contentTable),
          fit: BoxFit.fitWidth,
        ),
      ),
      child: SizedBox(
        height: size.height * 0.25,
        width: double.infinity,
      ),
    );
  }
}

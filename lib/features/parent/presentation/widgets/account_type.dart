import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/utils/constants/app_colors.dart';

class AccontType extends StatelessWidget {
  const AccontType({
    super.key,
    required this.type,
    required this.isTrial,
    required this.iconPath,
  });
  final String type;
  final bool isTrial;
  final String iconPath;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      margin: EdgeInsetsDirectional.only(end: 8.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: isTrial
              ? AppColors.trialAccountColor
              : AppColors.subscribtionAccountColor,
        ),
      ),
      child: Row(
        children: [
          Text(
            type,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isTrial
                      ? AppColors.trialAccountColor
                      : AppColors.subscribtionAccountColor,
                ),
          ),
          SizedBox(width: 4.w),
          Image.asset(
            iconPath,
          )
        ],
      ),
    );
  }
}

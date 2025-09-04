import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/features/student_test/presentation/manager/student_test_cubit.dart';
import 'package:iknow/generated/app_localizations.dart';

class SkipQuetionButton extends StatelessWidget {
  const SkipQuetionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.read<StudentTestCubit>().skipQuestion(),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
        margin: EdgeInsetsDirectional.only(end: 8.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4.r),
          border: Border.all(
            color: Theme.of(context).colorScheme.onSecondary.withOpacity(0.25),
          ),
        ),
        child: Row(
          children: [
            Text(
              AppLocalizations.of(context)!.skip,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
            SizedBox(width: 4.w),
            Icon(
              Icons.arrow_forward_ios_outlined,
              color: Theme.of(context).colorScheme.primary,
              size: 12.sp,
            ),
          ],
        ),
      ),
    );
  }
}

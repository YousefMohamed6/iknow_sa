import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_colors.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/features/student_data/presentation/manager/student_data_cubit.dart';
import 'package:iknow/l10n.dart';

class DelayExamDialog extends StatelessWidget {
  const DelayExamDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final cubit = context.read<StudentDataCubit>();
    final days = cubit.scheduledeExamStudent!.examDate!.difference(DateTime.now()).inDays + 1;
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return AlertDialog(
      alignment: Alignment.center,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            minRadius: 36.r,
            backgroundColor: isDarkMode
                ? Theme.of(context).colorScheme.primary
                : Colors.transparent,
            child: Icon(
              Icons.calendar_month_outlined,
              size: 48.w,
              color: isDarkMode
                  ? Theme.of(context).colorScheme.secondary
                  : AppColors.titleColor,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            "${appLocalizations.weWillDelay} $days ${appLocalizations.day} ${appLocalizations.automatic}",
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppColors.titleColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 16.h),
          CustomButton(
            text: appLocalizations.ok,
            onPressed: () {
              context.pop();
              context.read<StudentDataCubit>().delayNextTest();
              context.pop();
            },
          ),
          CustomButton(
            text: appLocalizations.cancel,
            onPressed: context.pop,
            buttonColor: Theme.of(context).colorScheme.secondary,
            textColor: Theme.of(context).colorScheme.onSecondary,
          ),
        ],
      ),
    );
  }
}

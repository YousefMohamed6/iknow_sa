import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_colors.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/features/parent/presentation/views/parent_home_view.dart';
import 'package:iknow/l10n.dart';

class SuccessDialog extends StatelessWidget {
  const SuccessDialog({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return AlertDialog(
      alignment: Alignment.center,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            minRadius: 24.r,
            backgroundColor: isDarkMode
                ? Theme.of(context).colorScheme.primary
                : AppColors.successColor,
            child: Icon(Icons.check, size: 32.w),
          ),
          SizedBox(height: 16.h),
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: AppColors.titleColor),
          ),
          SizedBox(height: 16.h),
          CustomButton(
            text: AppLocalizations.of(context)!.home,
            onPressed: () {
              context.pop();
              context.goNamed(ParentHomeView.routeName);
            },
            prefixIcon: Icons.home,
          ),
          CustomButton(
            text: AppLocalizations.of(context)!.close,
            onPressed: context.pop,
            buttonColor: Theme.of(context).colorScheme.secondary,
            textColor: Theme.of(context).colorScheme.onSecondary,
          ),
        ],
      ),
    );
  }
}

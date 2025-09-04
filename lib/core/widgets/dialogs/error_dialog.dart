import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_colors.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/generated/app_localizations.dart';

class ErrorDialog extends StatelessWidget {
  const ErrorDialog({super.key, required this.onRetry});
  final Function onRetry;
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
                : Colors.transparent,
            child: Icon(
              Icons.close,
              size: 48.w,
              color: isDarkMode
                  ? Theme.of(context).colorScheme.secondary
                  : AppColors.errorColor,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            AppLocalizations.of(context)!.tryAgainError,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: AppColors.titleColor),
          ),
          SizedBox(height: 16.h),
          CustomButton(
            text: AppLocalizations.of(context)!.tryAgain,
            onPressed: () {
              context.pop();
              onRetry();
            },
            prefixIcon: Icons.refresh,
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

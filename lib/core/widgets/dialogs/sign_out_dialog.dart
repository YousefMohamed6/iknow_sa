import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_colors.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/features/auth/presentation/views/login_view.dart';
import 'package:iknow/features/parent/presentation/manager/settings/setting_bloc.dart';
import 'package:iknow/l10n.dart';

class SignOutDialog extends StatelessWidget {
  const SignOutDialog({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return AlertDialog(
      alignment: Alignment.center,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            minRadius: 28.r,
            backgroundColor: isDarkMode
                ? Theme.of(context).colorScheme.primary
                : Colors.transparent,
            child: Icon(
              Icons.logout,
              size: isDarkMode ? 36.h : 48.h,
              color: isDarkMode
                  ? Theme.of(context).colorScheme.secondary
                  : AppColors.titleColor,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            AppLocalizations.of(context)!.signOutMessage,
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(color: AppColors.titleColor),
          ),
          SizedBox(height: 16.h),
          CustomButton(
            text: AppLocalizations.of(context)!.ok,
            buttonColor: isDarkMode
                ? Theme.of(context).colorScheme.primary
                : AppColors.errorColor,
            onPressed: () {
              context.pop();
              context.read<SettingsBloc>().add(SignOut());
              context.goNamed(LoginView.routeName);
            },
          ),
          CustomButton(
            text: AppLocalizations.of(context)!.cancel,
            onPressed: context.pop,
            buttonColor: Theme.of(context).colorScheme.secondary,
            textColor: Theme.of(context).colorScheme.onSecondary,
          ),
        ],
      ),
    );
  }
}

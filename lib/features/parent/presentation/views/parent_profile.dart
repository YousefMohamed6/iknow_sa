import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/services/in_app_purchase.dart';
import 'package:iknow/core/utils/constants/app_colors.dart';
import 'package:iknow/core/utils/constants/app_values.dart';
import 'package:iknow/core/widgets/dialogs/delete_account_dialog.dart';
import 'package:iknow/core/widgets/dialogs/sign_out_dialog.dart';
import 'package:iknow/features/auth/presentation/views/login_view.dart';
import 'package:iknow/features/auth/presentation/views/update_password_view.dart';
import 'package:iknow/features/parent/presentation/manager/parent/parent_cubit.dart';
import 'package:iknow/features/parent/presentation/manager/settings/setting_bloc.dart';
import 'package:iknow/features/parent/presentation/views/edit_parent_profile.dart';
import 'package:iknow/features/parent/presentation/views/subscription/subscription_deadline_view.dart';
import 'package:iknow/features/parent/presentation/widgets/change_language.dart';
import 'package:iknow/features/parent/presentation/widgets/custom_navigation_button.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

class ParentProfile extends StatelessWidget {
  const ParentProfile({super.key});
  static const routeName = '/parent-profile';
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double sizeBoxHeight = 16.h;
    final appLocalizations = AppLocalizations.of(context)!;
    final settingBloc = context.watch<SettingsBloc>();
    final cubit = context.read<ParentCubit>();
    return BlocListener<ParentCubit, ParentState>(
      listener: (context, state) {
        if (state is DeleteAccount<bool> && state.data) {
          context.goNamed(LoginView.routeName);
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
            children: [
              Text(
                appLocalizations.accountSettings,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              SizedBox(height: sizeBoxHeight),
              CustomNavigatorButton(
                title: appLocalizations.editPersonalInfo,
                onPressed: () {
                  cubit.initEditParent();
                  context.pushNamed(EditParentProfile.routeName);
                },
              ),
              SizedBox(height: sizeBoxHeight),
              CustomNavigatorButton(
                title: appLocalizations.changeAccountPassword,
                onPressed: () =>
                    context.pushNamed(UpdatePasswordView.routeName),
              ),
              SizedBox(height: sizeBoxHeight),
              CustomNavigatorButton(
                title: appLocalizations.restorePurchases,
                onPressed: () async {
                  await InAppPurchaseService.instance.restorePurchases();
                },
              ),
              SizedBox(height: sizeBoxHeight),
              CustomNavigatorButton(
                title: appLocalizations.subscripeNow,
                onPressed: () =>
                    context.pushNamed(SubscriptionDeadlineView.routeName),
              ),
              SizedBox(height: sizeBoxHeight),
              CustomNavigatorButton(
                title: appLocalizations.deleteAccount,
                icon: Icon(
                  Icons.delete,
                  color: Theme.of(context).colorScheme.onSecondary,
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => BlocProvider.value(
                      value: cubit,
                      child: const DeleteAccountDialog(),
                    ),
                  );
                },
              ),
              //============================================================
              SizedBox(height: sizeBoxHeight),
              Text(
                appLocalizations.generalSettings,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              SizedBox(height: sizeBoxHeight),
              ChangeLanguage(),
              SizedBox(height: sizeBoxHeight),
              CustomNavigatorButton(
                title: appLocalizations.notifications,
                verticalPadding: 4.w,
                icon: Transform.scale(
                  scale: 0.75.w,
                  child: Switch(
                    value: settingBloc.isShowNotification,
                    padding: EdgeInsets.zero,
                    onChanged: (value) => settingBloc.add(UpdateNotification()),
                  ),
                ),
              ),
              SizedBox(height: sizeBoxHeight),
              CustomNavigatorButton(
                title: appLocalizations.theme,
                verticalPadding: 4.w,
                icon: Transform.scale(
                  scale: 0.75.w,
                  child: Switch(
                    value: settingBloc.isDarkMode,
                    padding: EdgeInsets.zero,
                    onChanged: (value) => settingBloc.add(UpdateTheme()),
                  ),
                ),
              ),
              SizedBox(height: sizeBoxHeight),
              CustomNavigatorButton(
                title: appLocalizations.termsAndConditions,
                onPressed: () async {
                  final url = Uri.parse(AppValues.termsAndConditions);
                  await launchUrl(url);
                },
              ),
              SizedBox(height: sizeBoxHeight),
              CustomNavigatorButton(
                title: appLocalizations.privacyPolicy,
                onPressed: () async {
                  final url = Uri.parse(AppValues.privacyPolicy);
                  await launchUrl(url);
                },
              ),
              SizedBox(height: 16.h),
              CustomNavigatorButton(
                title: appLocalizations.signOut,
                buttonColor: Theme.of(context).brightness == Brightness.dark
                    ? Theme.of(context).primaryColor
                    : AppColors.errorColor,
                textColor: Theme.of(context).colorScheme.onPrimary,
                icon: Icon(
                  Icons.logout,
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
                onPressed: () => showDialog(
                  context: context,
                  builder: (_) => SignOutDialog(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

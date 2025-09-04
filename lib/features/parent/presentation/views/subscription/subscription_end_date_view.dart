import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/widgets/custom_back_button.dart';
import 'package:iknow/features/auth/presentation/views/login_view.dart';
import 'package:iknow/features/parent/presentation/views/subscription/subscription_view.dart';
import 'package:iknow/features/parent/presentation/widgets/custom_dialog_view.dart';
import 'package:iknow/generated/app_localizations.dart';

class SubscriptionEndView extends StatelessWidget {
  const SubscriptionEndView({super.key});
  static const routeName = '/subscriptions/end';

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    return CustomDialogView(
      closeIcon: CustomBackButton(
        text: appLocalizations.signOut,
        textColor: Colors.white,
        onTap: () {
          FirebaseAuth.instance.signOut();
          context.goNamed(LoginView.routeName);
        },
      ),
      title: appLocalizations.trialExpired,
      message: AppLocalizations.of(context)!.trialExpiredMessage,
      imagePath: AppImages.sandClock,
      buttonText: AppLocalizations.of(context)!.continuePayment,
      onPressed: () {
        context.goNamed(SubscriptionView.routeName);
      },
    );
  }
}

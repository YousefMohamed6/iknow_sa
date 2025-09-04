import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/extentions/to_arabic_numbers.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/features/parent/presentation/manager/parent/parent_cubit.dart';
import 'package:iknow/features/parent/presentation/views/subscription/subscription_view.dart';
import 'package:iknow/features/parent/presentation/widgets/custom_dialog_view.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:provider/provider.dart';

class SubscriptionDeadlineView extends StatelessWidget {
  const SubscriptionDeadlineView({super.key});
  static const routeName = '/subscriptions/deadline';

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final cubit = context.watch<ParentCubit>();
    final expirationDate = cubit.subscription?.endDate;
    final now = DateTime.now();
    String title =
        "${appLocalizations.subscribeExpiryDate} ${(expirationDate?.difference(now).inDays ?? 0 + 1).toString().toArabicNumbers()} ${appLocalizations.day}";
    return CustomDialogView(
      title: title,
      message: AppLocalizations.of(context)!.subscribeExpiryDateMessage,
      imagePath: AppImages.sandClock,
      buttonText: AppLocalizations.of(context)!.continuePayment,
      onPressed: () async {
        context.pushNamed(SubscriptionView.routeName);
      },
    );
  }
}

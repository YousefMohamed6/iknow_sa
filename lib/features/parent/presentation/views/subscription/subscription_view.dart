import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/services/in_app_purchase.dart';
import 'package:iknow/core/widgets/custom_back_button.dart';
import 'package:iknow/core/widgets/empty_widget.dart';
import 'package:iknow/features/parent/data/model/plan_model.dart/plan_model.dart';
import 'package:iknow/features/parent/presentation/manager/parent/parent_cubit.dart';
import 'package:iknow/features/parent/presentation/views/parent_home_view.dart';
import 'package:iknow/features/parent/presentation/widgets/subscription_item.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

class SubscriptionView extends StatefulWidget {
  const SubscriptionView({super.key});
  static const String routeName = '/subscriptions';

  @override
  State<SubscriptionView> createState() => _SubscriptionViewState();
}

class _SubscriptionViewState extends State<SubscriptionView> {
  @override
  void initState() {
    super.initState();
    context.read<ParentCubit>().fetchPlans();
    InAppPurchaseService.instance.listenToPurchaseUpdates();
  }

  @override
  void dispose() {
    InAppPurchaseService.instance.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<int> currentPage = ValueNotifier(0);
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [CustomBackButton()],
      ),
      body: BlocConsumer<ParentCubit, ParentState>(
        buildWhen: (previous, current) =>
            current is Loading<List<Plans>> ||
            current is Success<List<Plans>> ||
            current is Error<List<Plans>>,
        listener: (context, state) {
          if (state is Success<PurchaseDetails>) {
            context.goNamed(ParentHomeView.routeName);
          }
        },
        builder: (context, state) {
          if (state is Loading<List<Plans>>) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is Success<List<Plans>>) {
            final List<Plans> plans = state.data;
            final int? months = plans.isNotEmpty
                ? plans.first.durationInMonths
                : null;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  AppLocalizations.of(context)!.subscribeInApp,
                  style: theme.textTheme.titleLarge,
                ),
                SizedBox(height: 16.h),
                Text(
                  months != null
                      ? AppLocalizations.of(context)!.subscribeInAppMessage
                            .replaceAll("3", months.toString())
                      : AppLocalizations.of(context)!.subscribeInAppMessage,
                  style: theme.textTheme.titleSmall,
                  softWrap: true,
                ),
                SizedBox(height: 16.h),
                Flexible(
                  child: SizedBox(
                    height: size.height * 0.75,
                    width: size.width,
                    child: PageView.builder(
                      itemCount: plans.length,
                      itemBuilder: (context, index) =>
                          SubscriptionItem(plans: plans[index]),
                      onPageChanged: (index) {
                        currentPage.value = index;
                      },
                    ),
                  ),
                ),
                SizedBox(height: 24.h),
                ValueListenableBuilder(
                  valueListenable: currentPage,
                  builder: (context, value, child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        3,
                        (index) => AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          margin: EdgeInsets.symmetric(horizontal: 4),
                          width: currentPage.value == index ? 20 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: currentPage.value == index
                                ? theme.colorScheme.primary
                                : Colors.grey,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height: 16.h),
                Text(
                  AppLocalizations.of(context)!.subscribeHint,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleSmall,
                ),
                SizedBox(height: 16.h),
              ],
            );
          }
          return EmptyWidget(
            title: AppLocalizations.of(context)!.noPlans,
            message: AppLocalizations.of(context)!.noPlansMessage,
          );
        },
      ),
    );
  }
}

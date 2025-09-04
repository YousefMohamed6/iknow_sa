import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/widgets/custom_parent_appbar_title.dart';
import 'package:iknow/features/parent/data/model/subscriptions/subscriptions.dart';
import 'package:iknow/features/parent/presentation/manager/parent/parent_cubit.dart';
import 'package:iknow/features/parent/presentation/views/notification_view.dart';
import 'package:iknow/features/parent/presentation/views/parent_profile.dart';
import 'package:iknow/features/parent/presentation/views/subscription/subscription_deadline_view.dart';
import 'package:iknow/features/parent/presentation/views/subscription/subscription_end_date_view.dart';
import 'package:iknow/features/parent/presentation/widgets/account_type.dart';
import 'package:iknow/features/parent/presentation/widgets/bottom_navigation_bar.dart';
import 'package:iknow/features/student_data/presentation/views/student_view.dart';
import 'package:iknow/generated/app_localizations.dart';

class ParentHomeView extends StatefulWidget {
  const ParentHomeView({super.key});
  static const routeName = '/parent/home';

  @override
  State<ParentHomeView> createState() => _ParentHomeViewState();
}

class _ParentHomeViewState extends State<ParentHomeView> {
  @override
  void initState() {
    super.initState();
    context.read<ParentCubit>().initState();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<ParentCubit>(context);
    return BlocConsumer<ParentCubit, ParentState>(
      listener: (context, state) {
        if (state is Success<Subscriptions> && !state.data.isActive) {
          context.goNamed(SubscriptionEndView.routeName);
        }
        if (state is Success<Subscriptions> && state.data.isTrial) {
          context.pushNamed(SubscriptionDeadlineView.routeName);
        }
      },
      buildWhen: (previous, current) => current is Success<int>,
      builder: (context, state) => Scaffold(
        appBar: cubit.currentIndex == 2
            ? null
            : AppBar(title: ParentAppBarTitle(), actions: [ParentAccout()]),
        bottomNavigationBar: CustomBottomNavigationBar(),
        body: IndexedStack(
          index: cubit.currentIndex,
          children: [StudentView(), NotificationView(), ParentProfile()],
        ),
      ),
    );
  }
}

class ParentAccout extends StatelessWidget {
  const ParentAccout({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<ParentCubit>();
    return AccontType(
      type: (cubit.subscription?.isTrial ?? true)
          ? AppLocalizations.of(context)!.trialAccount
          : AppLocalizations.of(context)!.subscribedAccount,
      isTrial: cubit.subscription?.isTrial ?? true,
      iconPath: (cubit.subscription?.isTrial ?? true)
          ? AppImages.trialAccountIcon
          : AppImages.subscribedAccountIcon,
    );
  }
}

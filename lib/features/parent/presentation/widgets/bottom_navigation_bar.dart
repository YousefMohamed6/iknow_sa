import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/features/parent/presentation/manager/parent/parent_cubit.dart';
import 'package:iknow/l10n.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  const CustomBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ParentCubit, ParentState>(
      buildWhen: (previous, current) => current is Success<int>,
      builder: (context, state) {
        return BottomNavigationBar(
          iconSize: 20.w,
          currentIndex: context.read<ParentCubit>().currentIndex,
          onTap: (index) {
            context.read<ParentCubit>().changeIndex(index);
          },
          items: [
            BottomNavigationBarItem(
              icon: Image.asset(
                AppImages.disableHomeIcon,
                width: 20.w,
                height: 20.h,
                fit: BoxFit.fill,
                color: Colors.black87,
              ),
              activeIcon: Image.asset(
                AppImages.activeHomeIcon,
                width: 20.w,
                height: 20.h,
                fit: BoxFit.fill,
                color: Theme.of(context).primaryColor,
              ),
              label: AppLocalizations.of(context)!.home,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.notifications_none),
              activeIcon: Icon(Icons.notifications),
              label: AppLocalizations.of(context)!.notifications,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: AppLocalizations.of(context)!.profile,
            ),
          ],
        );
      },
    );
  }
}

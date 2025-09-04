import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/utils/constants/app_colors.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/features/parent/data/model/notification_model/notification_model.dart';
import 'package:iknow/features/parent/presentation/manager/parent/parent_cubit.dart';

class NotificationItem extends StatelessWidget {
  const NotificationItem({super.key, required this.notification});
  final Notifications notification;
  @override
  Widget build(BuildContext context) {
    bool isSelected = false;
    return BlocBuilder<ParentCubit, ParentState>(
      buildWhen: (previous, current) => current is Success<Notifications>,
      builder: (context, state) {
        if (state is Success<Notifications>) {
          isSelected = state.data.id == notification.id;
        }
        return ListTile(
          onTap: () async {
            await context.read<ParentCubit>().updateNotification(notification);
          },
          leading: Image.asset(
            !notification.isRead
                ? AppImages.notification
                : isSelected
                    ? AppImages.selectedNotification
                    : AppImages.unSelectedNotification,
          ),
          title: Text(
            notification.title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isSelected ? Colors.white : AppColors.titleColor,
                ),
          ),
          subtitle: Padding(
            padding: EdgeInsets.only(top: 8.h),
            child: Text(
              notification.body,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: isSelected ? Colors.white : null,
                  ),
            ),
          ),
          selected: isSelected,
          selectedTileColor: Theme.of(context).primaryColor,
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/widgets/custom_container.dart';
import 'package:iknow/features/parent/presentation/manager/parent/parent_cubit.dart';
import 'package:iknow/features/parent/presentation/widgets/notification/empty_notification.dart';
import 'package:iknow/features/parent/presentation/widgets/notification/notification_item.dart';
import 'package:iknow/generated/app_localizations.dart';

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});
  static const String routeName = '/notification';
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: StreamBuilder(
        stream: context.read<ParentCubit>().fetchAllNotification.execute(
              parentId: context.read<ParentCubit>().parent?.id ?? '',
            ),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.data?.isNotEmpty ?? false) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
              child: Column(
                children: [
                  SizedBox(height: 16.h),
                  CustomContainer(
                    title:
                        AppLocalizations.of(context)!.notificationWillBeDeleted,
                  ),
                  SizedBox(height: 16.h),
                  Expanded(
                    child: ListView.builder(
                      itemCount: snapshot.data?.length ?? 0,
                      itemBuilder: (context, index) => NotificationItem(
                        notification: snapshot.data![index],
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
          return const EmptyNotificationView();
        },
      ),
    );
  }
}

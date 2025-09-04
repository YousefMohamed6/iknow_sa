import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/widgets/custom_network_image.dart';
import 'package:iknow/features/parent/presentation/manager/parent/parent_cubit.dart';
import 'package:iknow/generated/app_localizations.dart';

class ParentAppBarTitle extends StatelessWidget {
  const ParentAppBarTitle({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<ParentCubit>();
    final appLocalizations = AppLocalizations.of(context)!;
    String welcomeHome =
        "${appLocalizations.welcomeHome} ${cubit.parent?.fullName ?? ""} ${appLocalizations.imoji}";
    return Row(
      children: [
        Flexible(
          child: CustomNetworkImage(
            imageUrl:
                cubit.parent?.photoUrl ??
                FirebaseAuth.instance.currentUser?.photoURL ??
                "",
            width: 36.w,
            height: 36.h,
            
          ),
        ),
        SizedBox(width: 4.w),
        Flexible(
          flex: 5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                welcomeHome,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 4.h),
              Text(
                AppLocalizations.of(context)!.welcomeHomeMessage,
                overflow: TextOverflow.ellipsis,
                softWrap: true,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(fontSize: 8.sp),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

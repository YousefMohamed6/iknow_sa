import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/widgets/custom_network_image.dart';
import 'package:iknow/features/student_data/data/model/student_model/student.dart';
import 'package:iknow/generated/app_localizations.dart';

class StudentAppBarTitle extends StatelessWidget {
  const StudentAppBarTitle({super.key, this.student, required this.textColor});
  final Students? student;
  final Color textColor;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final appLocalizations = AppLocalizations.of(context)!;
    String welcomeHome =
        "${appLocalizations.welcomeHome} ${student?.fullName ?? ""} ${appLocalizations.imoji}";
    return Row(
      children: [
        Flexible(
          child: CustomNetworkImage(
            imageUrl: student?.photoUrl ?? "",
            width: size.width * 0.1,
            height: size.height * 0.1,
          ),
        ),
        SizedBox(width: 8.w),
        Flexible(
          flex: 5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                welcomeHome,
                overflow: TextOverflow.ellipsis,
                softWrap: true,
                textAlign: TextAlign.start,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 12.sp,
                  color: textColor,
                ),
              ),
              Text(
                AppLocalizations.of(context)!.studentAppBarMessage,
                overflow: TextOverflow.ellipsis,
                softWrap: true,
                textAlign: TextAlign.start,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 8.sp,
                  color: textColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

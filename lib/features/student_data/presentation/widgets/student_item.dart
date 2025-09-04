import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/data/local_data_source/cache_service.dart';
import 'package:iknow/core/data/local_data_source/secure_storage_service.dart';
import 'package:iknow/core/enums/user_role.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/features/student_data/data/model/student_with_classification_model/student_with_classification.dart';
import 'package:iknow/features/student_data/presentation/manager/student_data_cubit.dart';
import 'package:iknow/features/student_home/presentation/views/student_home_view.dart';
import 'package:iknow/generated/app_localizations.dart';

class StudentItem extends StatelessWidget {
  const StudentItem({super.key, required this.student});
  final StudentWithClassification student;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final appLocalizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return GestureDetector(
      onLongPress: () async {
        await SecureStorageService.instance.writeSecureData(
          key: AppKeys.kStudentId,
          value: student.data.id,
        );
        CacheService.saveString(
          AppKeys.kUserRole,
          UserRole.student.name,
        );
        context.pushNamed(StudentHomeView.routeName);
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8.h),
        padding: EdgeInsets.all(16.h),
        width: size.width * 0.75,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black12),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: CachedNetworkImage(
                imageUrl: student.data.photoUrl,
                width: size.width,
                fit: BoxFit.fill,
                placeholder: (context, url) => const Center(
                  child: CircularProgressIndicator(),
                ),
                errorWidget: (context, url, error) => Image.asset(
                  AppImages.iconHolder,
                  fit: BoxFit.fill,
                  width: size.width,
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  student.data.fullName,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  child: Text(
                    student.classificationLabel ?? appLocalizations.persitent,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Text(
              student.data.userName,
              style: theme.textTheme.bodyMedium?.copyWith(),
            ),
            SizedBox(height: 8.h),
            InkWell(
              onTap: () {
                context
                    .read<StudentDataCubit>()
                    .viewStudentProfile(studentId: student.data.id);
              },
              child: Container(
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    color: Colors.black12,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      appLocalizations.viewStudentProfile,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: theme.colorScheme.onSecondary,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

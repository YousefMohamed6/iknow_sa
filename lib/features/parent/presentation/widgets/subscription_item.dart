import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/extentions/to_arabic_numbers.dart';
import 'package:iknow/core/utils/constants/app_colors.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/features/parent/data/model/plan_model.dart/plan_model.dart';
import 'package:iknow/features/parent/presentation/manager/parent/parent_cubit.dart';
import 'package:iknow/features/parent/presentation/widgets/description_row.dart';
import 'package:iknow/generated/app_localizations.dart';

class SubscriptionItem extends StatelessWidget {
  const SubscriptionItem({super.key, required this.plans});
  final Plans plans;
  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final bool isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final theme = Theme.of(context);
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 24.w),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: Theme.of(context).colorScheme.onSecondary.withOpacity(0.2),
        ),
        color: plans.isFeatured
            ? theme.colorScheme.primary.withOpacity(0.25)
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              PlanName(
                planName: isArabic ? plans.arabicName : plans.englishName,
                planSubTitle:
                    "${appLocalizations.until} ${plans.maxStudents.toString().toArabicNumbers()} ${appLocalizations.students}",
              ),
              if (plans.isFeatured) FeaturedContainer(),
            ],
          ),
          Price(
            isFeatured: plans.isFeatured,
            price: plans.price.toInt(),
            months: plans.durationInMonths,
          ),
          SubscriptionFeatures(
            features: isArabic ? plans.arabicFeatures : plans.englishFeatures,
          ),
          BlocBuilder<ParentCubit, ParentState>(
            builder: (context, state) {
              if (state is Loading<Plans>) {
                return Center(
                  child: CircularProgressIndicator(
                    color: theme.colorScheme.primary,
                  ),
                );
              }
              return CustomButton(
                text: appLocalizations.startNow,
                onPressed: () async {
                  final cubit = context.read<ParentCubit>();
                  await cubit.subscribe(plans);
                },
                buttonColor: plans.isFeatured
                    ? null
                    : theme.colorScheme.onPrimary,
                borderColor: plans.isFeatured
                    ? null
                    : theme.colorScheme.primary,
                textColor: plans.isFeatured ? null : theme.colorScheme.primary,
              );
            },
          ),
        ],
      ),
    );
  }
}

class PlanName extends StatelessWidget {
  const PlanName({
    super.key,
    required this.planName,
    required this.planSubTitle,
  });
  final String planName;
  final String planSubTitle;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          planName,
          textAlign: TextAlign.start,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 18.sp,
            color: isDark ? theme.colorScheme.primary : AppColors.titleColor,
          ),
        ),
        Text(
          planSubTitle,
          textAlign: TextAlign.start,
          style: theme.textTheme.titleMedium,
        ),
      ],
    );
  }
}

class FeaturedContainer extends StatelessWidget {
  const FeaturedContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Container(
      padding: EdgeInsets.all(12.h),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Text(
        appLocalizations.featured,
        style: theme.textTheme.bodySmall?.copyWith(
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }
}

class Price extends StatelessWidget {
  const Price({
    super.key,
    required this.isFeatured,
    required this.price,
    required this.months,
  });
  final bool isFeatured;
  final int price;
  final int months;
  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Row(
      children: [
        Text(
          price.toString().toArabicNumbers(),
          textAlign: TextAlign.start,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 48.sp,
            color: isFeatured ? Colors.black : theme.colorScheme.primary,
          ),
        ),
        SizedBox(width: 8.w),
        Image.asset(
          AppImages.saudiRiyalSmbol,
          width: 24.w,
          height: 24.h,
          fit: BoxFit.contain,
        ),
        SizedBox(width: 8.w),
        Text(
          "/ ${months.toString().toArabicNumbers()} ${appLocalizations.months}",
          textAlign: TextAlign.start,
          style: theme.textTheme.titleSmall,
        ),
      ],
    );
  }
}

class SubscriptionFeatures extends StatelessWidget {
  const SubscriptionFeatures({super.key, required this.features});

  final List<String> features;
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      itemCount: features.length,
      itemBuilder: (_, index) {
        return DescriptionRow(text: features[index]);
      },
      separatorBuilder: (_, __) => SizedBox(height: 8.w),
    );
  }
}

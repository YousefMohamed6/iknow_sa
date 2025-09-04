import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/utils/constants/app_colors.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class ChartWidget extends StatelessWidget {
  const ChartWidget({
    super.key,
    required this.percentage,
    this.title,
    this.radius,
  });

  final double percentage;
  final String? title;
  final double? radius;
  @override
  Widget build(BuildContext context) {
    int percentValue = (percentage * 100).round();
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.chartBackgroundColor.withOpacity(0.1),
      ),
      child: CircularPercentIndicator(
        radius: radius ?? 100.h,
        lineWidth: 12.w,
        animation: true,
        percent: percentage.toDouble().clamp(0.0, 1.0),
        circularStrokeCap: CircularStrokeCap.round,
        progressColor: AppColors.progressColor,
        center: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title ?? AppLocalizations.of(context)!.testResult,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.titleColor,
                  ),
            ),
            SizedBox(height: 4.h),
            Text(
              "$percentValue%",
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ],
        ),
      ),
    );
  }
}

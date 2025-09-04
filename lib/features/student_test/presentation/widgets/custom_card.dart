import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/widgets/custom_network_image.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.onPressed,
    this.color,
    this.isSelected = false,
  });
  final String imageUrl;
  final String name;
  final VoidCallback onPressed;
  final Color? color;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Card(
        color: color,
        child: Column(
          children: [
            SizedBox(height: 16.h),
            CustomNetworkImage(
              imageUrl: imageUrl,
              width: 64.w,
              height: 64.h,
            ),
            SizedBox(height: 8.h),
            Text(
              name,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: isSelected ? Colors.white : Colors.black87,
                  ),
            ),
            SizedBox(height: 8.h),
          ],
        ),
      ),
    );
  }
}

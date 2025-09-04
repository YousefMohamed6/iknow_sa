import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StudentSelectCard extends StatelessWidget {
  const StudentSelectCard({
    super.key,
    required this.imagePath,
    required this.name,
    required this.onPressed,
    this.color,
    this.isSelected = false,
  });
  final String imagePath;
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
            Image.asset(
              imagePath,
              width: 64.w,
              height: 64.h,
              fit: BoxFit.contain,
            ),
            SizedBox(height: 16.h),
            Text(
              name,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: isSelected ? Colors.white : Colors.black87,
                  ),
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }
}

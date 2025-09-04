import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomMenuButton extends StatelessWidget {
  const CustomMenuButton({
    super.key,
    required this.title,
    required this.items,
    required this.onSelected,
    required this.value,
  });
  final String title;
  final String value;
  final List<PopupMenuItem> items;
  final void Function(dynamic) onSelected;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
        PopupMenuButton(
          itemBuilder: (_) => items,
          onSelected: (value) {
            FocusManager.instance.primaryFocus?.unfocus();
            onSelected(value!);
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(
                color: Colors.black12,
              ),
            ),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            child: Row(
              children: [
                Text(
                  value,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const Spacer(),
                Icon(
                  Icons.keyboard_arrow_down_outlined,
                  color: Theme.of(context).colorScheme.onSecondary,
                  size: 20.w,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

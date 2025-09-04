import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/widgets/custom_button.dart';

class CustomSelectButtons extends StatelessWidget {
  const CustomSelectButtons({
    super.key,
    required this.isFirstSelected,
    required this.fristButtonText,
    required this.secondButtonText,
    this.firstIcon,
    this.secondIcon,
  });
  final ValueNotifier<bool> isFirstSelected;
  final String fristButtonText;
  final String secondButtonText;
  final IconData? firstIcon;
  final IconData? secondIcon;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
        valueListenable: isFirstSelected,
        builder: (context, value, child) {
          return Row(
            children: [
              Expanded(
                child: CustomButton(
                  text: fristButtonText,
                  prefixIcon: firstIcon,
                  iconColor: isFirstSelected.value ? null : Colors.black12,
                  textColor: isFirstSelected.value
                      ? Theme.of(context).colorScheme.onPrimary
                      : Theme.of(context)
                          .colorScheme
                          .onSecondary
                          .withOpacity(0.5),
                  buttonColor: isFirstSelected.value
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.secondary,
                  onPressed: () => isFirstSelected.value = true,
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: CustomButton(
                  text: secondButtonText,
                  prefixIcon: secondIcon,
                  iconColor: isFirstSelected.value ? Colors.black38 : null,
                  textColor: isFirstSelected.value
                      ? Theme.of(context)
                          .colorScheme
                          .onSecondary
                          .withOpacity(0.5)
                      : Theme.of(context).colorScheme.onPrimary,
                  buttonColor: isFirstSelected.value
                      ? Theme.of(context).colorScheme.secondary
                      : Theme.of(context).colorScheme.primary,
                  onPressed: () => isFirstSelected.value = false,
                ),
              ),
            ],
          );
        });
  }
}

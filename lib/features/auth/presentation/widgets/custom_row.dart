import 'package:flutter/material.dart';

class CustomRow extends StatelessWidget {
  const CustomRow({
    super.key,
    required this.lable,
    required this.textButton,
    required this.onPressed,
  });
  final String lable;
  final String textButton;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          lable,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSecondary.withOpacity(0.5),
          ),
        ),
        TextButton(
          onPressed: onPressed,
          style: Theme.of(context).textButtonTheme.style,
          child: Text(
            textButton,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}

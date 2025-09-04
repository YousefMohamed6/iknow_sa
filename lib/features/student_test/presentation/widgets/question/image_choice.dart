import 'package:flutter/material.dart';

class ImageChoice extends StatelessWidget {
  const ImageChoice({
    super.key,
    required this.choiceImage,
    required this.isSelected,
    required this.onTap,
  });
  final String choiceImage;
  final bool isSelected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8.0),
        margin: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Colors.black : Colors.black12,
          ),
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Image.asset(
          choiceImage,
        ),
      ),
    );
  }
}

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/widgets/custom_network_image.dart';

class CustomPickImageWidget extends StatelessWidget {
  const CustomPickImageWidget({
    super.key,
    this.onTap,
    this.imageUrl,
    this.imageFile,
  });
  final VoidCallback? onTap;
  final String? imageUrl;
  final File? imageFile;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: onTap,
      child: imageFile != null
          ? Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  fit: BoxFit.fill,
                  image: FileImage(imageFile!),
                ),
              ),
              child: SizedBox(
                width: size.width * 0.16,
                height: size.height * 0.16,
              ),
            )
          : imageUrl != null && imageUrl!.isNotEmpty
          ? CustomNetworkImage(
              imageUrl: imageUrl!,
              width: size.width * 0.25,
              height: size.height * 0.15,
            )
          : Center(
              child: ClipOval(
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Image.asset(
                      AppImages.iconHolder,
                      height: size.height * 0.15,
                      width: size.width * 0.35,
                      fit: BoxFit.cover,
                    ),
                    Image.asset(AppImages.iconCamera, fit: BoxFit.cover),
                  ],
                ),
              ),
            ),
    );
  }
}

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/utils/constants/app_images.dart';

class CustomNetworkImage extends StatelessWidget {
  const CustomNetworkImage({
    super.key,
    required this.imageUrl,
    this.height,
    this.width,
  });
  final String imageUrl;
  final double? height;
  final double? width;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isValid = Uri.tryParse(imageUrl)?.hasAbsolutePath == true;
    if (!isValid) {
      return Image.asset(
        AppImages.iconHolder,
        height: height ?? 30.h,
        width: width ?? 34.w,
      );
    }
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        image: DecorationImage(
          image: CachedNetworkImageProvider(imageUrl),
          fit: BoxFit.fill,
        ),
      ),
      child: SizedBox(
        height: height ?? size.height * 0.1,
        width: width ?? size.width * 0.1,
      ),
    );
  }
}

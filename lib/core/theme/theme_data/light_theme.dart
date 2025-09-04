import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/theme/app_colors/light_mode_colors.dart';
import 'package:iknow/core/utils/constants/app_colors.dart';
import 'package:iknow/core/utils/constants/app_fonts.dart';

ThemeData get lightTheme => ThemeData(
  fontFamily: AppFonts.ibmPlex,
  colorScheme: ColorScheme(
    brightness: Brightness.light,
    primary: LightModeColors.primaryColor,
    onPrimary: LightModeColors.onPrimaryColor,
    secondary: LightModeColors.secondaryColor,
    onSecondary: LightModeColors.onSecondaryColor,
    error: LightModeColors.errorColor,
    onError: LightModeColors.onErrorColor,
    surface: LightModeColors.surfaceColor,
    onSurface: LightModeColors.onSurfaceColor,
  ),
  primaryColor: LightModeColors.primaryColor,
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: LightModeColors.primaryColor,
    iconSize: 24.w,
    sizeConstraints: BoxConstraints(minHeight: 48.h, minWidth: 48.w),
  ),
  appBarTheme: AppBarTheme(
    toolbarHeight: 50.h,
    iconTheme: IconThemeData(color: LightModeColors.onSecondaryColor),
  ),
  textTheme: TextTheme(
    bodyLarge: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
    bodyMedium: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
    bodySmall: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500),
    titleLarge: TextStyle(
      fontSize: 20.sp,
      color: AppColors.titleColor,
      fontWeight: FontWeight.bold,
    ),
    titleMedium: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
    titleSmall: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500),
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    type: BottomNavigationBarType.fixed,
    enableFeedback: false,
    backgroundColor: LightModeColors.secondaryColor,
    selectedItemColor: LightModeColors.primaryColor,
    unselectedItemColor: LightModeColors.onSecondaryColor,
    selectedIconTheme: IconThemeData(color: LightModeColors.primaryColor),
    unselectedIconTheme: IconThemeData(color: LightModeColors.onSecondaryColor),
    selectedLabelStyle: TextStyle(
      fontSize: 12.sp,
      color: LightModeColors.primaryColor,
    ),
    unselectedLabelStyle: TextStyle(
      fontSize: 12.sp,
      color: LightModeColors.secondaryColor,
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: AppColors.titleColor,
      enableFeedback: true,
      textStyle: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.sp),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.r),
      borderSide: BorderSide(
        color: LightModeColors.onSecondaryColor.withOpacity(0.25),
      ),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.r),
      borderSide: BorderSide(
        color: LightModeColors.onSecondaryColor.withOpacity(0.25),
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.r),
      borderSide: BorderSide(
        color: LightModeColors.onSecondaryColor.withOpacity(0.25),
      ),
    ),
    errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r)),
    contentPadding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 8.h),
    prefixIconColor: LightModeColors.onSecondaryColor.withOpacity(0.3),
    suffixIconColor: LightModeColors.onSecondaryColor.withOpacity(0.3),
    labelStyle: TextStyle(
      fontSize: 12.sp,
      color: LightModeColors.onSecondaryColor,
    ),
    hintStyle: TextStyle(
      fontSize: 12.sp,
      color: LightModeColors.onSecondaryColor.withOpacity(0.3),
    ),
  ),
  iconTheme: IconThemeData(color: LightModeColors.onPrimaryColor, size: 16.w),
);

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/theme/app_colors/dark_mode_colors.dart';
import 'package:iknow/core/utils/constants/app_fonts.dart';

ThemeData get darkTheme => ThemeData(
  fontFamily: AppFonts.ibmPlex,
  colorScheme: ColorScheme(
    brightness: Brightness.light,
    primary: DarkModeColors.primaryColor,
    onPrimary: DarkModeColors.onPrimaryColor,
    secondary: DarkModeColors.secondaryColor,
    onSecondary: DarkModeColors.onSecondaryColor,
    error: DarkModeColors.errorColor,
    onError: DarkModeColors.onErrorColor,
    surface: DarkModeColors.surfaceColor,
    onSurface: DarkModeColors.onSurfaceColor,
  ),
  primaryColor: DarkModeColors.primaryColor,
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: DarkModeColors.primaryColor,
    iconSize: 24.w,
    sizeConstraints: BoxConstraints(minHeight: 48.h, minWidth: 48.w),
  ),
  appBarTheme: AppBarTheme(
    toolbarHeight: 50.h,
    iconTheme: IconThemeData(color: DarkModeColors.onSecondaryColor),
  ),
  textTheme: TextTheme(
    bodyLarge: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
    bodyMedium: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
    bodySmall: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500),
    titleLarge: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
    titleMedium: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
    titleSmall: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500),
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    type: BottomNavigationBarType.fixed,
    enableFeedback: false,
    backgroundColor: DarkModeColors.secondaryColor,
    selectedItemColor: DarkModeColors.primaryColor,
    unselectedItemColor: DarkModeColors.onSecondaryColor,
    selectedIconTheme: IconThemeData(color: DarkModeColors.primaryColor),
    unselectedIconTheme: IconThemeData(color: DarkModeColors.onSecondaryColor),
    selectedLabelStyle: TextStyle(
      fontSize: 12.sp,
      color: DarkModeColors.primaryColor,
    ),
    unselectedLabelStyle: TextStyle(
      fontSize: 12.sp,
      color: DarkModeColors.secondaryColor,
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      enableFeedback: true,
      textStyle: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.sp),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.r),
      borderSide: BorderSide(
        color: DarkModeColors.onSecondaryColor.withOpacity(0.25),
      ),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.r),
      borderSide: BorderSide(
        color: DarkModeColors.onSecondaryColor.withOpacity(0.25),
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.r),
      borderSide: BorderSide(
        color: DarkModeColors.onSecondaryColor.withOpacity(0.25),
      ),
    ),
    errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r)),
    contentPadding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 8.h),
    prefixIconColor: DarkModeColors.onSecondaryColor.withOpacity(0.3),
    suffixIconColor: DarkModeColors.onSecondaryColor.withOpacity(0.3),
    labelStyle: TextStyle(
      fontSize: 12.sp,
      color: DarkModeColors.onSecondaryColor,
    ),
    hintStyle: TextStyle(
      fontSize: 12.sp,
      color: DarkModeColors.onSecondaryColor.withOpacity(0.3),
    ),
  ),
  iconTheme: IconThemeData(color: DarkModeColors.onPrimaryColor, size: 16.w),
);

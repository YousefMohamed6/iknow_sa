import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/utils/constants/app_fonts.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class InternetConnectivity extends StatelessWidget {
  final Widget child;
  final Widget? noInternetWidget;
  final VoidCallback? onRetry;
  final Duration checkInterval;
  const InternetConnectivity({
    super.key,
    required this.child,
    this.noInternetWidget,
    this.onRetry,
    this.checkInterval = const Duration(seconds: 1),
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<InternetStatus>(
      stream: InternetConnection().onStatusChange,
      builder: (_, snapshot) {
        final connectivityResult = snapshot.data;
        if (InternetStatus.disconnected == connectivityResult) {
          return IgnorePointer(
            child: Stack(
              alignment: Alignment.center,
              children: [
                child,
                CustomNoInternetWidget(
                  size: MediaQuery.of(context).size,
                  title: AppLocalizations.of(context)?.noInternet ?? '',
                  subTitle:
                      AppLocalizations.of(context)?.noInternetMessage ?? '',
                ),
              ],
            ),
          );
        }
        return child;
      },
    );
  }
}

class CustomNoInternetWidget extends StatelessWidget {
  const CustomNoInternetWidget({
    super.key,
    required this.size,
    required this.title,
    required this.subTitle,
  });
  final Size size;
  final String title;
  final String subTitle;
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white38,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(),
            Icon(
              Icons.wifi_rounded,
              size: size.width * 0.5,
            ),
            Text(
              title,
              style: TextStyle(
                // color: AppColors.titleColor,
                fontFamily: AppFonts.ibmPlex,
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              subTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppFonts.ibmPlex,
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

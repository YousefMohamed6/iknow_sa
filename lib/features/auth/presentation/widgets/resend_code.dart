import 'dart:async';

import 'package:flutter/material.dart';
import 'package:iknow/core/utils/constants/app_colors.dart';
import 'package:iknow/core/utils/constants/app_values.dart';
import 'package:iknow/features/auth/presentation/manager/otp_manager.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:provider/provider.dart';

class ReSendCode extends StatefulWidget {
  const ReSendCode({super.key});

  @override
  State<ReSendCode> createState() => _ReSendCodeState();
}

class _ReSendCodeState extends State<ReSendCode> {
  int _seconds = AppValues.timeOut;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _seconds = AppValues.timeOut;
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_seconds > 0) {
        setState(() {
          _seconds--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "00:${_seconds < 10 ? "0$_seconds" : _seconds}",
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
        TextButton(
          onPressed: () async {
            await context.read<OTPManager>().resendOtp();
            _startTimer();
          },
          style: Theme.of(context).textButtonTheme.style,
          child: Text(
            _seconds == 0 ? AppLocalizations.of(context)!.resend : '',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.titleColor,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
      ],
    );
  }
}

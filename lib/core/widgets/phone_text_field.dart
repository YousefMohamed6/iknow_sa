import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/utils/constants/app_validator.dart';
import 'package:iknow/core/widgets/custom_text_field.dart';
import 'package:iknow/features/auth/presentation/widgets/phone_code_picker.dart';
import 'package:iknow/generated/app_localizations.dart';

class PhoneTextField extends StatelessWidget {
  const PhoneTextField({
    super.key,
    required this.onSelect,
    required this.selectedCode,
    required this.phoneTextController,
  });
  final void Function(Country) onSelect;
  final String selectedCode;
  final TextEditingController phoneTextController;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.phone,
          textAlign: TextAlign.start,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        SizedBox(height: 4.h),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            PhoneCodePicker(onSelect: onSelect, selectedCode: selectedCode),
            Expanded(
              child: CustomTextField(
                keyboardType: TextInputType.phone,
                controller: phoneTextController,
                hintText: AppLocalizations.of(context)!.enterPhone,
                validator: (value) {
                  if (value?.isEmpty ?? true) return null;
                  bool isValid = AppValidator.isValidPhone(
                    selectedCode + phoneTextController.text,
                  );
                  if (!isValid) {
                    return AppLocalizations.of(context)!.phoneError;
                  } else {
                    return null;
                  }
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}

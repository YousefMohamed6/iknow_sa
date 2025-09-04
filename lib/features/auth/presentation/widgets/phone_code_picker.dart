import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PhoneCodePicker extends StatefulWidget {
  const PhoneCodePicker({
    super.key,
    required this.onSelect,
    required this.selectedCode,
  });
  final void Function(Country) onSelect;
  final String selectedCode;

  @override
  State<PhoneCodePicker> createState() => _PhoneCodePickerState();
}

class _PhoneCodePickerState extends State<PhoneCodePicker> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showCountryPicker(
          context: context,
          useSafeArea: true,
          showPhoneCode: true,
          favorite: [
            'SA',
            'AE',
            'EG',
            'QA',
            'KW',
            'OM',
            'BH',
            'YE',
            'IQ',
            'JO',
            'LB',
            'SY',
          ],
          onSelect: widget.onSelect,
          countryListTheme: CountryListThemeData(
            inputDecoration: InputDecoration(
              border: OutlineInputBorder(),
            ),
            bottomSheetWidth: double.infinity,
          ),
        );
      },
      child: Container(
        margin: EdgeInsetsDirectional.only(end: 8.w),
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black12),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Text(
          widget.selectedCode,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ),
    );
  }
}

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/extentions/to_arabic_numbers.dart';
import 'package:iknow/core/services/in_app_purchase.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/utils/constants/app_values.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/features/parent/presentation/views/parent_home_view.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:intl/intl.dart';

class SuccessReceipt extends StatefulWidget {
  const SuccessReceipt({super.key, required this.purchaseDetails});
  static const routeName = '/parent/succes-receipt';
  final PurchaseDetails purchaseDetails;

  @override
  State<SuccessReceipt> createState() => _SuccessReceiptState();
}

class _SuccessReceiptState extends State<SuccessReceipt> {
  ValueNotifier<bool> isLoading = ValueNotifier(true);
  ProductDetails? productDetails;
  @override
  void initState() {
    super.initState();
    fetchProductDetails().then((value) => setState(() {}));
  }

  Future<void> fetchProductDetails() async {
    try {
      productDetails = (await InAppPurchaseService.instance.getProductDetails(
        widget.purchaseDetails.productID,
      ));
      isLoading.value = false;
    } on Exception catch (_) {
      isLoading.value = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(bottom: 16.h, left: 24.w, right: 24.w),
        child: SizedBox(
          height: 56.h,
          child: CustomButton(
            buttonColor: Theme.of(context).colorScheme.onPrimary,
            iconColor: Theme.of(context).colorScheme.onSecondary,
            textColor: Theme.of(context).colorScheme.onSecondary,
            prefixIcon: Icons.home_outlined,
            text: AppLocalizations.of(context)!.mainPage,
            onPressed: () => context.goNamed(ParentHomeView.routeName),
          ),
        ),
      ),
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: ValueListenableBuilder(
        valueListenable: isLoading,
        builder: (context, value, child) {
          return IndexedStack(
            index: isLoading.value ? 0 : 1,
            children: [
              Center(child: CircularProgressIndicator()),
              Container(
                padding: const EdgeInsets.all(48.0),
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage(AppImages.receipt)),
                ),
                alignment: Alignment.center,
                child: Column(
                  children: [
                    Expanded(flex: 1, child: SizedBox()),
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.green, width: 2),
                      ),
                      child: Icon(Icons.check, color: Colors.green, size: 64.w),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      AppLocalizations.of(context)!.paymentSuccess,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 64.h),
                    ReceiptRow(
                      name: AppLocalizations.of(context)!.referenceNumber,
                      value: widget.purchaseDetails.purchaseID
                          .toString()
                          .toArabicNumbers(),
                    ),
                    SizedBox(height: 16.h),
                    ReceiptRow(
                      name: AppLocalizations.of(context)!.data,
                      value: DateFormat(AppValues.dateFormat).format(
                        Platform.isIOS
                            ? DateTime.tryParse(
                                    widget.purchaseDetails.transactionDate ??
                                        '',
                                  ) ??
                                  DateTime.now()
                            : DateTime.fromMillisecondsSinceEpoch(
                                int.parse(
                                  widget.purchaseDetails.transactionDate ?? '0',
                                ),
                              ),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    ReceiptRow(
                      name: AppLocalizations.of(context)!.time,
                      value: DateFormat(AppValues.timeFormat).format(
                        Platform.isIOS
                            ? DateTime.tryParse(
                                    widget.purchaseDetails.transactionDate ??
                                        '',
                                  ) ??
                                  DateTime.now()
                            : DateTime.fromMillisecondsSinceEpoch(
                                int.parse(
                                  widget.purchaseDetails.transactionDate ?? '0',
                                ),
                              ),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      children: [
                        Text(
                          AppLocalizations.of(context)!.total,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Spacer(),
                        Text(
                          productDetails?.price.toArabicNumbers() ?? '',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                    Expanded(flex: 2, child: SizedBox()),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class ReceiptRow extends StatelessWidget {
  const ReceiptRow({super.key, required this.name, required this.value});
  final String name;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(name, style: Theme.of(context).textTheme.titleMedium),
        Spacer(),
        SizedBox(width: 8.w),
        Text(value, style: Theme.of(context).textTheme.titleMedium),
      ],
    );
  }
}

import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/data/local_data_source/secure_storage_service.dart';
import 'package:iknow/core/data/remote_data_source/database_functions.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/core/utils/constants/app_router.dart';
import 'package:iknow/core/utils/helper/show_message.dart';
import 'package:iknow/features/parent/data/model/verify_subscription/verify_subscription.dart';
import 'package:iknow/features/parent/presentation/views/subscription/error_receipt.dart';
import 'package:iknow/features/parent/presentation/views/subscription/succes_receipt.dart';
import 'package:iknow/l10n.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class InAppPurchaseService {
  InAppPurchaseService._privateConstructor();
  static InAppPurchaseService instance =
      InAppPurchaseService._privateConstructor();
  final InAppPurchase _iap = InAppPurchase.instance;
  bool _available = false;
  bool isListening = false;
  String currentProductId = '';
  Set<String> handledPurchaseIds = {};
  StreamSubscription<List<PurchaseDetails>>? subscription;
  Future<void> initialize() async {
    if (Platform.isIOS) {
      InAppPurchaseStoreKitPlatform.registerPlatform();
    }
    _available = await _iap.isAvailable();
  }

  Future<ProductDetails?> getProductDetails(String productId) async {
    currentProductId = productId;
    final Set<String> kProductsIds = {productId};
    final ProductDetailsResponse response = await _iap.queryProductDetails(
      kProductsIds,
    );
    if (response.productDetails.isNotEmpty) {
      return response.productDetails.first;
    }
    return null;
  }

  Future<void> buySubscription(String productId) async {
    if (!_available) return;
    try {
      final ProductDetails? productDetails = await getProductDetails(productId);
      if (productDetails == null) return;
      final PurchaseParam purchaseParam = PurchaseParam(
        productDetails: productDetails,
      );
      await _iap.buyNonConsumable(purchaseParam: purchaseParam);
    } on PlatformException catch (_) {}
  }

  void listenToPurchaseUpdates() async {
    await subscription?.cancel();
    currentProductId = '';
    subscription = _iap.purchaseStream.listen(_onPurchaseUpdate);
  }

  Future<void> _onPurchaseUpdate(List<PurchaseDetails> purchases) async {
    for (final element in purchases) {
      if (element.pendingCompletePurchase) {
        await completePurchase(purchase: element);
      }
      if (element.status == PurchaseStatus.purchased ||
          element.status == PurchaseStatus.restored &&
              element.productID == currentProductId) {
        try {
          final String receipt =
              element.verificationData.serverVerificationData;
          await verifySubscription(receipt: receipt);
          await navigateToRecieptView(details: element);
          currentProductId = '';
        } catch (_) {}
      }
      if (element.status == PurchaseStatus.error) {
        await navigateToRecieptView(details: element, isFail: true);
      }
    }
  }

  Future<void> restorePurchases() async {
    await subscription?.cancel();
    handledPurchaseIds.clear();
    subscription = _iap.purchaseStream.listen(_onRestorePurchaseUpdate);
    await _iap.restorePurchases();
  }

  Future<void> _onRestorePurchaseUpdate(List<PurchaseDetails> purchases) async {
    if (purchases.isEmpty) {
      ToastMessage.show(
        msg: AppLocalizations.of(
          AppRouter.navigationKey.currentContext!,
        )!.purchaseNotFound,
      );
      return;
    }
    for (final element in purchases) {
      if (element.status == PurchaseStatus.restored) {
        final String id = element.productID;
        if (!handledPurchaseIds.contains(id)) {
          handledPurchaseIds.add(id);
          final String receipt =
              element.verificationData.serverVerificationData;
          await verifySubscription(receipt: receipt);
        }
        await navigateToRecieptView(details: element);
      }
    }
    await subscription?.cancel();
  }

  Future<void> completePurchase({required PurchaseDetails purchase}) async {
    await _iap.completePurchase(purchase);
  }

  Future<void> verifySubscription({required String receipt}) async {
    final parentId =
        await SecureStorageService.instance.readSecureData(AppKeys.kParentId) ??
        '';
    final verifyPayload = VerifySubscription(
      parentId: parentId,
      receipt: receipt,
    );
    await Supabase.instance.client.functions.invoke(
      Platform.isIOS
          ? DatabaseFunctions.verifySubscriptionIosFn
          : DatabaseFunctions.verifySubscriptionAndroidFn,
      body: verifyPayload.toJson(),
    );
  }

  Future<void> navigateToRecieptView({
    required PurchaseDetails details,
    bool isFail = false,
  }) async {
    const int maxRetries = 10;
    const Duration delay = Duration(milliseconds: 300);
    for (int i = 0; i < maxRetries; i++) {
      final ctx = AppRouter.navigationKey.currentContext;
      if (ctx != null) {
        ctx.goNamed(
          isFail ? FailReceipt.routeName : SuccessReceipt.routeName,
          extra: details,
        );
        return;
      }
      await Future.delayed(delay);
    }
  }

  void dispose() {
    subscription?.cancel();
  }
}

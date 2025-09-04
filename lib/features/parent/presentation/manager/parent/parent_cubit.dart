import 'dart:io';

import 'package:country_picker/country_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/data/local_data_source/secure_storage_service.dart';
import 'package:iknow/core/exceptions/pick_image_exception.dart';
import 'package:iknow/core/services/firebase_storage_service.dart';
import 'package:iknow/core/services/image_picker_service.dart';
import 'package:iknow/core/services/in_app_purchase.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/core/utils/constants/app_router.dart';
import 'package:iknow/core/widgets/dialogs/error_dialog.dart';
import 'package:iknow/features/auth/data/model/otp_data.dart';
import 'package:iknow/features/auth/presentation/views/otp_view.dart';
import 'package:iknow/features/parent/data/model/notification_model/notification_model.dart';
import 'package:iknow/features/parent/data/model/parent_model/parent.dart';
import 'package:iknow/features/parent/data/model/plan_model.dart/plan_model.dart';
import 'package:iknow/features/parent/data/model/subscriptions/subscriptions.dart';
import 'package:iknow/features/parent/domain/use_cases/delete_account_use_case.dart';
import 'package:iknow/features/parent/domain/use_cases/fetch_all_notification_use_case.dart';
import 'package:iknow/features/parent/domain/use_cases/fetch_parent_data.dart';
import 'package:iknow/features/parent/domain/use_cases/fetch_parent_plan_use_case.dart';
import 'package:iknow/features/parent/domain/use_cases/fetch_plans_use_case.dart';
import 'package:iknow/features/parent/domain/use_cases/fetch_subscription_date_use_case.dart';
import 'package:iknow/features/parent/domain/use_cases/update_notification_use_case.dart';
import 'package:iknow/features/parent/domain/use_cases/update_parent_image_use_case.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:phone_numbers_parser/phone_numbers_parser.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'parent_cubit.freezed.dart';
part 'parent_state.dart';

class ParentCubit extends Cubit<ParentState> {
  final FetchParentData _fetchParentData;
  final ImagePickerService _imagePickerService;
  final FirebaseStorageService _firebaseStorageService;
  final FetchAllNotificationUseCase fetchAllNotification;
  final UpdateNotificationUseCase _updateNotification;
  final UpdateParentDataUseCase _updateParentData;
  final FetchSubscriptionDataUseCase _fetchSubscriptionData;
  final FetchPlansUseCase _fetchPlans;
  final DeleteAccountUseCase _deleteAccountUseCase;
  final FetchParentPlanUseCase _fetchParentPlan;
  ParentCubit(
    this._fetchParentData,
    this._imagePickerService,
    this._firebaseStorageService,
    this._updateParentData,
    this.fetchAllNotification,
    this._updateNotification,
    this._fetchSubscriptionData,
    this._fetchPlans,
    this._deleteAccountUseCase,
    this._fetchParentPlan,
  ) : super(ParentState.initial());
  Parents? parent;
  Subscriptions? subscription;
  final formKey = GlobalKey<FormState>();
  final context = AppRouter.navigationKey.currentContext!;
  AppLocalizations get appLocalizations => AppLocalizations.of(context)!;
  File? imageFile;
  int currentIndex = 0;
  final emailTextController = TextEditingController();
  final fullNameTextController = TextEditingController();
  final phoneTextController = TextEditingController();
  String _countryCode = '966';
  String get phoneCode => "+$_countryCode";
  String get phoneNumber => "+$_countryCode${phoneTextController.text}";
  set phoneCode(String value) {
    _countryCode = value;
  }

  Plans? plan;
  void changeIndex(int index) {
    emit(ParentState<int>.initial());
    currentIndex = index;
    emit(ParentState<int>.success(currentIndex));
  }

  Future<void> pickImageFromGalary() async {
    try {
      emit(ParentState<File>.loading());
      imageFile = await _imagePickerService.pickImageFromGallery();
      emit(ParentState<File>.success(imageFile!));
    } on PickGalleryImageException catch (e) {
      emit(ParentState<PickGalleryImageException>.error(e.toString()));
    } catch (e) {
      emit(ParentState<File>.error(e.toString()));
    }
  }

  Future<void> updateParentImage() async {
    try {
      emit(ParentState.loading());
      await pickImageFromGalary();
      if (imageFile == null) return;
      final imageUrl = await _firebaseStorageService.uploadImageToFirebase(
        file: imageFile!,
        fileName: FirebaseAuth.instance.currentUser?.email ?? '',
      );
      await fetchParentData();
      parent?.photoUrl = imageUrl;
      await _updateParentData.execute(parent: parent!);
      await FirebaseAuth.instance.currentUser?.updatePhotoURL(imageUrl);
      emit(ParentState<String>.success(imageUrl));
    } catch (_) {
      showDialog(
        context: context,
        builder: (_) => ErrorDialog(onRetry: updateParentImage),
      );
    }
  }

  Future<void> initState() async {
    changeIndex(0);
    await fetchParentData();
    await fetchSubscription();
  }

  Future<void> fetchParentData() async {
    try {
      emit(ParentState<Parents>.loading());
      parent = await _fetchParentData.execute();
      await cacheParentId(parent?.id ?? '');
      emit(ParentState<Parents>.success(parent!));
    } catch (e) {
      emit(ParentState<Parents>.error(e.toString()));
    }
  }

  Future<void> cacheParentId(String parentId) async {
    await SecureStorageService.instance.writeSecureData(
      key: AppKeys.kParentId,
      value: parentId,
    );
  }

  Future<void> cacheMaxStudent(int maxStudent) async {
    await SecureStorageService.instance.writeSecureData(
      key: AppKeys.kMaxStudentsLength,
      value: maxStudent.toString(),
    );
  }

  String notificationId = '';
  Future<void> updateNotification(Notifications notification) async {
    try {
      emit(ParentState<Notifications>.loading());
      await _updateNotification.execute(notification: notification);
      notificationId = notification.id;
      emit(ParentState<Notifications>.success(notification));
    } on Exception catch (e) {
      emit(ParentState<Notifications>.error(e.toString()));
    }
  }

  Future<void> fetchSubscription() async {
    try {
      emit(ParentState<Subscriptions>.loading());
      subscription = await _fetchSubscriptionData.execute(
        parentId: parent?.id ?? '',
      );
      plan = await _fetchParentPlan.execute(planId: subscription?.planId ?? '');
      await cacheMaxStudent(plan?.maxStudents ?? 1);
      emit(ParentState<Subscriptions>.success(subscription!));
    } catch (e) {
      emit(ParentState<Subscriptions>.error(e.toString()));
    }
  }

  Future<void> subscribe(Plans product) async {
    try {
      emit(ParentState<Plans>.loading());
      await InAppPurchaseService.instance.buySubscription(product.productId);
      emit(ParentState<Plans>.subscripe(product));
    } on Exception catch (e) {
      emit(ParentState<Plans>.error(e.toString()));
    }
  }

  void initEditParent() {
    fullNameTextController.text = parent?.fullName ?? '';
    emailTextController.text = parent?.email ?? '';
    if (parent?.phone == null || (parent?.phone.isEmpty ?? true)) return;
    final phone = PhoneNumber.parse(parent?.phone ?? '');
    phoneCode = phone.countryCode;
    phoneTextController.text = phone.international.replaceFirst(
      '+${phone.countryCode}',
      '',
    );
  }

  void selectCountry(Country value) {
    emit(ParentState.initial());
    phoneCode = value.phoneCode;
    emit(ParentState<Country>.success(value));
  }

  Parents copyParentWith(Parents parent) {
    return Parents(
      id: parent.id,
      userId: parent.userId,
      fullName: fullNameTextController.text,
      email: parent.email,
      phone: phoneNumber == parent.phone && !phoneNumber.startsWith('0')
          ? parent.phone
          : phoneNumber,
      photoUrl: parent.photoUrl,
      deviceToken: parent.deviceToken,
      createdAt: parent.createdAt,
      updatedAt: DateTime.now(),
    );
  }

  Future<void> _updateParentWithPhone(AuthCredential credential) async {
    await FirebaseAuth.instance.currentUser?.updatePhoneNumber(
      credential as PhoneAuthCredential,
    );
    await _updateParentWithOutPhone();
    context.pop();
  }

  Future<void> _updateParentWithOutPhone() async {
    try {
      emit(ParentState<Parents>.loading());
      String? imageUrl;
      if (imageFile != null) {
        imageUrl = await _firebaseStorageService.uploadImageToFirebase(
          file: imageFile!,
          fileName: parent!.fullName,
        );
      }
      final newParent = copyParentWith(parent!);
      newParent.photoUrl = imageUrl ?? parent!.photoUrl;
      await FirebaseAuth.instance.currentUser?.updatePhotoURL(
        imageUrl ?? parent!.photoUrl,
      );
      await _updateParentData.execute(parent: newParent);
      await FirebaseAuth.instance.currentUser?.updateDisplayName(
        newParent.fullName,
      );
      parent = newParent;
      emit(ParentState<Parents>.success(newParent));
    } on PostgrestException catch (_) {
      showDialog(
        context: context,
        builder: (_) => ErrorDialog(onRetry: updateParent),
      );
    }
  }

  Future<void> updateParent() async {
    if (formKey.currentState?.validate() ?? false) {
      if (parent?.phone == (phoneCode + phoneTextController.text)) {
        await _updateParentWithOutPhone();
      } else {
        context.pushNamed(
          OTPView.routeName,
          queryParameters: OTPData(
            phoneCode: phoneCode,
            phoneNumber: phoneTextController.text,
            isSignUp: false,
          ).toJson(),
          extra: _updateParentWithPhone,
        );
      }
    }
  }

  Future<void> fetchPlans() async {
    try {
      emit(ParentState<List<Plans>>.loading());
      final plans = await _fetchPlans.execute();
      emit(ParentState<List<Plans>>.success(plans));
    } catch (e) {
      emit(ParentState<List<Plans>>.error(e.toString()));
    }
  }

  Future<void> deleteUserAccount() async {
    try {
      emit(ParentState<bool>.loading());
      await _deleteAccountUseCase.execute(parentId: parent?.id ?? '');
      emit(ParentState<bool>.deleteAccount(true));
    } catch (e) {
      emit(ParentState<bool>.error(e.toString()));
    }
  }
}

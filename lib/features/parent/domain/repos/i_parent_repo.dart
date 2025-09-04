import 'package:iknow/features/parent/data/model/notification_model/notification_model.dart';
import 'package:iknow/features/parent/data/model/parent_model/parent.dart';
import 'package:iknow/features/parent/data/model/plan_model.dart/plan_model.dart';
import 'package:iknow/features/parent/data/model/subscriptions/subscriptions.dart';

abstract interface class IParentRepo {
  Future<Parents> getParentData({required String email});
  Future<void> updateParentData({
    required Parents parent,
  });
  Stream<List<Notifications>> getNotificationsStream({
    required String parentId,
  });
  Future<void> updateNotification({
    required Notifications notification,
  });
  Future<Subscriptions> fetchSubscription({
    required String parentId,
  });
  Future<void> updateSubscriptionStatus({
    required Subscriptions subscription,
  });
  Future<List<Plans>> fetchPlans();
  Future<void> subscribe({
    required Subscriptions subscription,
  });
  Future<void> deleteAccount({required String parentId});
  Future<Plans> fetchPlan({required String planId});
}

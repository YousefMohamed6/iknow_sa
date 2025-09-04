import 'dart:async';

import 'package:iknow/core/data/i_connection.dart';
import 'package:iknow/core/data/remote_data_source/database_functions.dart';
import 'package:iknow/core/data/remote_data_source/database_keys.dart';
import 'package:iknow/features/parent/data/model/notification_model/notification_model.dart';
import 'package:iknow/features/parent/data/model/parent_model/parent.dart';
import 'package:iknow/features/parent/data/model/plan_model.dart/plan_model.dart';
import 'package:iknow/features/parent/data/model/subscriptions/subscriptions.dart';
import 'package:iknow/features/parent/domain/repos/i_parent_repo.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ParentRepoImpl implements IParentRepo {
  final IConnection connection;
  final _controller = StreamController<List<Notifications>>.broadcast();
  List<Notifications> _notifications = [];
  ParentRepoImpl({
    required this.connection,
  });

  @override
  Future<void> updateParentData({
    required Parents parent,
  }) async {
    await connection.update<Parents>(parent);
  }

  @override
  Future<Parents> getParentData({required String email}) async {
    final data = await connection.fetch<Parents>(
      column: DatabaseKeys.email,
      value: email,
    );
    return Parents.fromJson(data);
  }

  @override
  Stream<List<Notifications>> getNotificationsStream({
    required String parentId,
  }) {
    _fetchInitial(parentId);
    connection.listen<Notifications>(
      callback: (payload) {
        final json = payload.newRecord;
        final newRecord = Notifications.fromJson(json);
        _handleRealtimeChange(payload.eventType, newRecord, parentId);
      },
      column: DatabaseKeys.recipientId,
      value: parentId,
    );

    return _controller.stream;
  }

  Future<void> _fetchInitial(String parentId) async {
    final data = await connection.fetchList<Notifications>(
        column: DatabaseKeys.recipientId, value: parentId);
    _notifications = data.map((e) => Notifications.fromJson(e)).toList();
    _controller.add(_notifications);
  }

  void _handleRealtimeChange(
    PostgresChangeEvent event,
    Notifications notification,
    String parentId,
  ) {
    switch (event) {
      case PostgresChangeEvent.insert:
        if (notification.recipientId == parentId) {
          _notifications.add(notification);
        }
        break;
      case PostgresChangeEvent.update:
        final index = _notifications.indexWhere((n) => n.id == notification.id);
        if (index != -1 && notification.recipientId == parentId) {
          _notifications[index] = notification;
        }
        break;
      case PostgresChangeEvent.delete:
        _notifications.removeWhere(
            (e) => e.id == notification.id && e.recipientId == parentId);
        break;
      default:
        break;
    }
    _controller.add(List.from(_notifications));
  }

  @override
  Future<void> updateNotification({required Notifications notification}) async {
    await connection.update<Notifications>(notification);
  }

  @override
  Future<Subscriptions> fetchSubscription({required String parentId}) async {
    final data = await Supabase.instance.client.rpc(
      DatabaseFunctions.getActiveSubscriptionFn,
      params: {
        DatabaseKeys.pParentId: parentId,
      },
    ).single();
    return Subscriptions.fromJson(data);
  }

  @override
  Future<void> updateSubscriptionStatus({
    required Subscriptions subscription,
  }) async {
    await connection.update<Subscriptions>(subscription);
  }

  @override
  Future<List<Plans>> fetchPlans() async {
    final response = await connection.fetchAll<Plans>();
    return response.map((e) => Plans.fromJson(e)).toList();
  }

  @override
  Future<void> subscribe({required Subscriptions subscription}) {
    return connection.add<Subscriptions>(subscription);
  }

  @override
  Future<void> deleteAccount({required String parentId}) async {
    await Supabase.instance.client.rpc(
      DatabaseKeys.deleteAccountFn,
      params: {
        DatabaseKeys.deleteAccountParentId: parentId,
      },
    );
  }

  @override
  Future<Plans> fetchPlan({required String planId}) async {
    final data = await connection.fetch<Plans>(
      column: DatabaseKeys.uniqueId,
      value: planId,
    );
    return Plans.fromJson(data);
  }
}

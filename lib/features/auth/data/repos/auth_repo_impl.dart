import 'package:iknow/core/data/i_connection.dart';
import 'package:iknow/core/data/remote_data_source/database_keys.dart';
import 'package:iknow/features/auth/domin/repos/i_auth_repo.dart';
import 'package:iknow/features/parent/data/model/parent_model/parent.dart';
import 'package:iknow/features/parent/data/model/plan_model.dart/plan_model.dart';
import 'package:iknow/features/parent/data/model/subscriptions/subscriptions.dart';
import 'package:iknow/features/student_data/data/model/student_model/student.dart';

class AuthRepoImpl implements IAuthRepo {
  final IConnection _connection;
  AuthRepoImpl({required IConnection connection}) : _connection = connection;
  @override
  Future<void> createUser({required Parents parent}) async {
    await _connection.add<Parents>(parent);
  }

  @override
  Future<Parents?> getUser({
    required String value,
    required String column,
  }) async {
    final response = await _connection.fetch<Parents>(
      column: column,
      value: value,
    );
    if (response.isEmpty) return null;
    return Parents.fromJson(response);
  }

  @override
  Future<Students?> getStudent({required String userName}) async {
    final response = await _connection.fetch<Students>(
      column: DatabaseKeys.userName,
      value: userName,
    );
    if (response.isNotEmpty) return Students.fromJson(response);
    return null;
  }

  @override
  Future<void> startTrial({required Subscriptions subscription}) async {
    await _connection.add<Subscriptions>(subscription);
  }

  @override
  Future<Plans> fetchTrialPlan() async {
    final response = await _connection.fetch<Plans>(
      value: DatabaseKeys.kTrialProductId,
      column: DatabaseKeys.productId,
    );
    return Plans.fromJson(response);
  }

  @override
  Future<void> updateUser({required Parents parent}) async {
    _connection.update<Parents>(parent);
  }
}

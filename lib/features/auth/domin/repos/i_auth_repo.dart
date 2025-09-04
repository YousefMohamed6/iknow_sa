import 'package:iknow/features/parent/data/model/parent_model/parent.dart';
import 'package:iknow/features/parent/data/model/plan_model.dart/plan_model.dart';
import 'package:iknow/features/parent/data/model/subscriptions/subscriptions.dart';
import 'package:iknow/features/student_data/data/model/student_model/student.dart';

abstract interface class IAuthRepo {
  Future<void> createUser({required Parents parent});
  Future<void> startTrial({required Subscriptions subscription});
  Future<Plans> fetchTrialPlan();
  Future<void> updateUser({required Parents parent});
  Future<Parents?> getUser({required String column, required String value});
  Future<Students?> getStudent({required String userName});
}

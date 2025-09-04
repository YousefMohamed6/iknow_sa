import 'package:firebase_auth/firebase_auth.dart';
import 'package:iknow/core/data/i_connection.dart';
import 'package:iknow/core/data/remote_data_source/database_keys.dart';
import 'package:iknow/features/parent/data/model/parent_model/parent.dart';

class FetchParentData {
  final IConnection _connection;
  FetchParentData(this._connection);
  Future<Parents> execute() async {
    final data = await _connection.fetch<Parents>(
        column: DatabaseKeys.email,
        value: FirebaseAuth.instance.currentUser?.email ?? '');
    return Parents.fromJson(data);
  }
}

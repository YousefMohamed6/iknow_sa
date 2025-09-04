import 'package:iknow/core/data/i_connection.dart';
import 'package:iknow/core/model/json_model.dart';

class LocalConnection implements IConnection {
  @override
  Future<void> add<T extends JsonModel>(T object) {
    // TODO: implement add
    throw UnimplementedError();
  }

  @override
  Future<void> delete<T extends JsonModel>(String object) {
    // TODO: implement remove
    throw UnimplementedError();
  }

  @override
  Future<void> update<T extends JsonModel>(T object) {
    // TODO: implement update
    throw UnimplementedError();
  }

  @override
  Future<Map<String, dynamic>> fetch<T>(
      {required String column, required String value}) {
    // TODO: implement fetch
    throw UnimplementedError();
  }

  @override
  Future<List<Map<String, dynamic>>> fetchList<T>({
    required String column,
    required String value,
  }) {
    // TODO: implement fetchAll
    throw UnimplementedError();
  }

  @override
  Future<int> count<T>() {
    // TODO: implement count
    throw UnimplementedError();
  }

  @override
  Future<void> listen<T extends JsonModel>({
    required void Function(dynamic) callback,
    required String column,
    required String value,
  }) {
    // TODO: implement listen
    throw UnimplementedError();
  }

  @override
  Future<List<Map<String, dynamic>>> fetchAll<T>() {
    // TODO: implement fetchAll
    throw UnimplementedError();
  }

  @override
  Future<Map<String, dynamic>> join<T>({
    required String referenceTable,
    required String column,
    required String value,
  }) {
    // TODO: implement join
    throw UnimplementedError();
  }
}

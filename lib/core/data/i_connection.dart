import 'package:iknow/core/model/json_model.dart';

abstract interface class IConnection {
  Future<void> add<T extends JsonModel>(T object);
  Future<List<Map<String, dynamic>>> fetchList<T>({
    required String column,
    required String value,
  });
  Future<List<Map<String, dynamic>>> fetchAll<T>();
  Future<void> update<T extends JsonModel>(T object);
  Future<void> delete<T extends JsonModel>(String id);
  Future<Map<String, dynamic>> fetch<T>({
    required String column,
    required String value,
  });
  Future<Map<String, dynamic>> join<T>({
    required String referenceTable,
    required String column,
    required String value,
  });
  Future<int> count<T>();
  Future<void> listen<T extends JsonModel>({
    required void Function(dynamic) callback,
    required String column,
    required String value,
  });
}

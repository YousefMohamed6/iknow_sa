import 'package:iknow/core/data/remote_data_source/database_keys.dart';
import 'package:iknow/core/data/i_connection.dart';
import 'package:iknow/core/model/json_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class RemoteConnection implements IConnection {
  final _client = Supabase.instance.client;

  @override
  Future<void> add<T extends JsonModel>(T object) async {
    await _client.from(T.toString().toLowerCase()).insert(object.toJson());
  }

  @override
  Future<Map<String, dynamic>> fetch<T>(
      {required String column, required String value}) async {
    try {
      return await _client
          .from(T.toString().toLowerCase())
          .select()
          .eq(column, value)
          .single();
    } on PostgrestException catch (_) {
      return {};
    }
  }

  @override
  Future<List<Map<String, dynamic>>> fetchList<T>({
    required String column,
    required String value,
  }) async {
    try {
      return await _client
          .from(T.toString().toLowerCase())
          .select()
          .eq(column, value);
    } catch (_) {
      return [];
    }
  }

  @override
  Future<void> delete<T extends JsonModel>(String id) async {
    await _client.from(T.toString().toLowerCase()).delete().eq(
          DatabaseKeys.uniqueId,
          id,
        );
  }

  @override
  Future<void> update<T extends JsonModel>(T object) async {
    await _client.from(T.toString().toLowerCase()).update(object.toJson()).eq(
          DatabaseKeys.uniqueId,
          object.id,
        );
  }

  @override
  Future<int> count<T>() async {
    final response =
        await _client.from(T.toString().toLowerCase()).select().count();
    return response.count;
  }

  @override
  Future<void> listen<T extends JsonModel>({
    required void Function(PostgresChangePayload) callback,
    required String column,
    required String value,
  }) async {
    _client
        .channel('${DatabaseKeys.schema}:${T.toString().toLowerCase()}')
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          callback: callback,
          schema: DatabaseKeys.schema,
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: column,
            value: value,
          ),
          table: T.toString().toLowerCase(),
        )
        .subscribe();
  }

  @override
  Future<List<Map<String, dynamic>>> fetchAll<T>() async {
    try {
      return await _client.from(T.toString().toLowerCase()).select();
    } catch (_) {
      return [];
    }
  }

  @override
  Future<Map<String, dynamic>> join<T>({
    required String referenceTable,
    required String column,
    required String value,
  }) async {
    return await _client
        .from(T.toString().toLowerCase())
        .select("$column, $referenceTable!inner($column)")
        .eq(column, value)
        .single();
  }
}

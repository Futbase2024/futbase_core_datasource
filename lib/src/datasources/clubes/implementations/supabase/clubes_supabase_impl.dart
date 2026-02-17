import 'package:supabase_flutter/supabase_flutter.dart';

import '../../clubes_contract.dart';
import '../../clubes_entity.dart';
import 'clubes_supabase_model.dart';
import '../../../../utils/exceptions/exceptions.dart';

/// Supabase implementation of [ClubesDataSource]
class SupabaseClubesDataSource implements ClubesDataSource {

  SupabaseClubesDataSource({SupabaseClient? client})
      : _client = client ?? Supabase.instance.client;
  final SupabaseClient _client;

  @override
  Future<List<ClubesEntity>> getAll() async {
    try {
      final response = await _client
          .from(ClubesSupabaseModel.tableName)
          .select()
          .order('club');
      return ClubesSupabaseModel.fromJsonList(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get all clubes',
        originalError: e,
      );
    }
  }

  @override
  Future<ClubesEntity?> getById(String id) async {
    try {
      final response = await _client
          .from(ClubesSupabaseModel.tableName)
          .select()
          .eq('id', int.parse(id))
          .maybeSingle();
      if (response == null) return null;
      return ClubesSupabaseModel.fromJson(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get club by id: $id',
        originalError: e,
      );
    }
  }

  @override
  Future<ClubesEntity> create(ClubesEntity entity) async {
    try {
      final response = await _client
          .from(ClubesSupabaseModel.tableName)
          .insert(ClubesSupabaseModel.toJson(entity))
          .select()
          .single();
      return ClubesSupabaseModel.fromJson(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to create club',
        originalError: e,
      );
    }
  }

  @override
  Future<ClubesEntity> update(ClubesEntity entity) async {
    try {
      final response = await _client
          .from(ClubesSupabaseModel.tableName)
          .update(ClubesSupabaseModel.toJson(entity))
          .eq('id', int.parse(entity.id))
          .select()
          .single();
      return ClubesSupabaseModel.fromJson(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to update club: ${entity.id}',
        originalError: e,
      );
    }
  }

  @override
  Future<bool> delete(String id) async {
    try {
      await _client
          .from(ClubesSupabaseModel.tableName)
          .delete()
          .eq('id', int.parse(id));
      return true;
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to delete club: $id',
        originalError: e,
      );
    }
  }

  @override
  Stream<List<ClubesEntity>> watchAll() {
    return _client
        .from(ClubesSupabaseModel.tableName)
        .stream(primaryKey: ['id'])
        .order('club')
        .map(ClubesSupabaseModel.fromJsonList);
  }

  @override
  Stream<ClubesEntity?> watchById(String id) {
    return _client
        .from(ClubesSupabaseModel.tableName)
        .stream(primaryKey: ['id'])
        .eq('id', int.parse(id))
        .map((data) =>
            data.isEmpty ? null : ClubesSupabaseModel.fromJson(data.first));
  }

  @override
  Future<int> count() async {
    try {
      final response =
          await _client.from(ClubesSupabaseModel.tableName).select('id');
      return response.length;
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to count clubes',
        originalError: e,
      );
    }
  }

  @override
  Future<bool> exists(String id) async {
    try {
      final response = await _client
          .from(ClubesSupabaseModel.tableName)
          .select('id')
          .eq('id', int.parse(id))
          .maybeSingle();
      return response != null;
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to check if club exists: $id',
        originalError: e,
      );
    }
  }

  @override
  Future<List<ClubesEntity>> getByProvincia(int idprovincia) async {
    try {
      final response = await _client
          .from(ClubesSupabaseModel.tableName)
          .select()
          .eq('idprovincia', idprovincia)
          .order('club');
      return ClubesSupabaseModel.fromJsonList(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get clubes by provincia',
        originalError: e,
      );
    }
  }

  @override
  Future<ClubesEntity?> getByCodigo(String codigo) async {
    try {
      final response = await _client
          .from(ClubesSupabaseModel.tableName)
          .select()
          .eq('codigo', codigo)
          .maybeSingle();
      if (response == null) return null;
      return ClubesSupabaseModel.fromJson(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get club by codigo: $codigo',
        originalError: e,
      );
    }
  }

  @override
  Future<List<ClubesEntity>> searchByNombre(String query) async {
    try {
      final response = await _client
          .from(ClubesSupabaseModel.tableName)
          .select()
          .ilike('club', '%$query%')
          .order('club');
      return ClubesSupabaseModel.fromJsonList(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to search clubes by nombre',
        originalError: e,
      );
    }
  }

  @override
  Future<List<ClubesEntity>> getValidados() async {
    try {
      final response = await _client
          .from(ClubesSupabaseModel.tableName)
          .select()
          .eq('validado', 1)
          .order('club');
      return ClubesSupabaseModel.fromJsonList(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get validated clubes',
        originalError: e,
      );
    }
  }

  @override
  Future<List<ClubesEntity>> getOrderedByNombre() async {
    return getAll();
  }

  @override
  Stream<List<ClubesEntity>> watchOrdered() {
    return watchAll();
  }

  @override
  Future<List<Map<String, dynamic>>> getWithTeamsCount() async {
    try {
      final response = await _client
          .from(ClubesSupabaseModel.tableName)
          .select('id, club, codigo');
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get clubes with teams count',
        originalError: e,
      );
    }
  }
}

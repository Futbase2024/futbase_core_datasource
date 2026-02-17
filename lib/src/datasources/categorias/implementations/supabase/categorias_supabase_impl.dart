import 'package:supabase_flutter/supabase_flutter.dart';

import '../../categorias_contract.dart';
import '../../categorias_entity.dart';
import 'categorias_supabase_model.dart';
import '../../../../utils/exceptions/exceptions.dart';

/// Supabase implementation of [CategoriasDataSource]
class SupabaseCategoriasDataSource implements CategoriasDataSource {

  /// Creates a new [SupabaseCategoriasDataSource]
  SupabaseCategoriasDataSource({SupabaseClient? client})
      : _client = client ?? Supabase.instance.client;
  /// Supabase client instance
  final SupabaseClient _client;

  @override
  Future<List<CategoriasEntity>> getAll() async {
    try {
      final response = await _client
          .from(CategoriasSupabaseModel.tableName)
          .select()
          .order('categoria');
      return CategoriasSupabaseModel.fromJsonList(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get all categorias',
        originalError: e,
      );
    }
  }

  @override
  Future<CategoriasEntity?> getById(String id) async {
    try {
      final response = await _client
          .from(CategoriasSupabaseModel.tableName)
          .select()
          .eq('id', int.parse(id))
          .maybeSingle();
      if (response == null) return null;
      return CategoriasSupabaseModel.fromJson(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get categoria by id: $id',
        originalError: e,
      );
    }
  }

  @override
  Future<CategoriasEntity> create(CategoriasEntity entity) async {
    try {
      final response = await _client
          .from(CategoriasSupabaseModel.tableName)
          .insert(CategoriasSupabaseModel.toJson(entity))
          .select()
          .single();
      return CategoriasSupabaseModel.fromJson(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to create categoria',
        originalError: e,
      );
    }
  }

  @override
  Future<CategoriasEntity> update(CategoriasEntity entity) async {
    try {
      final response = await _client
          .from(CategoriasSupabaseModel.tableName)
          .update(CategoriasSupabaseModel.toJson(entity))
          .eq('id', int.parse(entity.id))
          .select()
          .single();
      return CategoriasSupabaseModel.fromJson(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to update categoria: ${entity.id}',
        originalError: e,
      );
    }
  }

  @override
  Future<bool> delete(String id) async {
    try {
      await _client
          .from(CategoriasSupabaseModel.tableName)
          .delete()
          .eq('id', int.parse(id));
      return true;
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to delete categoria: $id',
        originalError: e,
      );
    }
  }

  @override
  Stream<List<CategoriasEntity>> watchAll() {
    return _client
        .from(CategoriasSupabaseModel.tableName)
        .stream(primaryKey: ['id'])
        .order('categoria')
        .map(CategoriasSupabaseModel.fromJsonList);
  }

  @override
  Stream<CategoriasEntity?> watchById(String id) {
    return _client
        .from(CategoriasSupabaseModel.tableName)
        .stream(primaryKey: ['id'])
        .eq('id', int.parse(id))
        .map((data) =>
            data.isEmpty ? null : CategoriasSupabaseModel.fromJson(data.first));
  }

  @override
  Future<int> count() async {
    try {
      final response = await _client
          .from(CategoriasSupabaseModel.tableName)
          .select('id');
      return response.length;
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to count categorias',
        originalError: e,
      );
    }
  }

  @override
  Future<bool> exists(String id) async {
    try {
      final response = await _client
          .from(CategoriasSupabaseModel.tableName)
          .select('id')
          .eq('id', int.parse(id))
          .maybeSingle();
      return response != null;
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to check if categoria exists: $id',
        originalError: e,
      );
    }
  }

  @override
  Future<List<CategoriasEntity>> getOrderedByAge() async {
    try {
      final response = await _client
          .from(CategoriasSupabaseModel.tableName)
          .select()
          .order('edad1');
      return CategoriasSupabaseModel.fromJsonList(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get categorias ordered by age',
        originalError: e,
      );
    }
  }

  @override
  Future<CategoriasEntity?> getByCategoria(String categoria) async {
    try {
      final response = await _client
          .from(CategoriasSupabaseModel.tableName)
          .select()
          .eq('categoria', categoria)
          .maybeSingle();
      if (response == null) return null;
      return CategoriasSupabaseModel.fromJson(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get categoria by name: $categoria',
        originalError: e,
      );
    }
  }

  @override
  Future<List<CategoriasEntity>> getByAgeRange(
      int minAge, int maxAge) async {
    try {
      final response = await _client
          .from(CategoriasSupabaseModel.tableName)
          .select()
          .gte('edad1', minAge)
          .lte('edad2', maxAge);
      return CategoriasSupabaseModel.fromJsonList(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get categorias by age range',
        originalError: e,
      );
    }
  }

  @override
  Stream<List<CategoriasEntity>> watchOrdered() {
    return _client
        .from(CategoriasSupabaseModel.tableName)
        .stream(primaryKey: ['id'])
        .order('categoria')
        .map(CategoriasSupabaseModel.fromJsonList);
  }
}

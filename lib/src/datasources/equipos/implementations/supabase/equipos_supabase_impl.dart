import 'package:supabase_flutter/supabase_flutter.dart';

import '../../equipos_contract.dart';
import '../../equipos_entity.dart';
import 'equipos_supabase_model.dart';
import '../../../../utils/exceptions/exceptions.dart';

/// Supabase implementation of [EquiposDataSource]
class SupabaseEquiposDataSource implements EquiposDataSource {

  SupabaseEquiposDataSource({SupabaseClient? client})
      : _client = client ?? Supabase.instance.client;
  final SupabaseClient _client;

  @override
  Future<List<EquiposEntity>> getAll() async {
    try {
      final response = await _client
          .from(EquiposSupabaseModel.tableName)
          .select()
          .order('equipo');
      return EquiposSupabaseModel.fromJsonList(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get all equipos',
        originalError: e,
      );
    }
  }

  @override
  Future<EquiposEntity?> getById(String id) async {
    try {
      final response = await _client
          .from(EquiposSupabaseModel.tableName)
          .select()
          .eq('id', int.parse(id))
          .maybeSingle();
      if (response == null) return null;
      return EquiposSupabaseModel.fromJson(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get equipo by id: $id',
        originalError: e,
      );
    }
  }

  @override
  Future<EquiposEntity> create(EquiposEntity entity) async {
    try {
      final response = await _client
          .from(EquiposSupabaseModel.tableName)
          .insert(EquiposSupabaseModel.toJson(entity))
          .select()
          .single();
      return EquiposSupabaseModel.fromJson(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to create equipo',
        originalError: e,
      );
    }
  }

  @override
  Future<EquiposEntity> update(EquiposEntity entity) async {
    try {
      final response = await _client
          .from(EquiposSupabaseModel.tableName)
          .update(EquiposSupabaseModel.toJson(entity))
          .eq('id', int.parse(entity.id))
          .select()
          .single();
      return EquiposSupabaseModel.fromJson(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to update equipo: ${entity.id}',
        originalError: e,
      );
    }
  }

  @override
  Future<bool> delete(String id) async {
    try {
      await _client
          .from(EquiposSupabaseModel.tableName)
          .delete()
          .eq('id', int.parse(id));
      return true;
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to delete equipo: $id',
        originalError: e,
      );
    }
  }

  @override
  Stream<List<EquiposEntity>> watchAll() {
    return _client
        .from(EquiposSupabaseModel.tableName)
        .stream(primaryKey: ['id'])
        .order('equipo')
        .map(EquiposSupabaseModel.fromJsonList);
  }

  @override
  Stream<EquiposEntity?> watchById(String id) {
    return _client
        .from(EquiposSupabaseModel.tableName)
        .stream(primaryKey: ['id'])
        .eq('id', int.parse(id))
        .map((data) =>
            data.isEmpty ? null : EquiposSupabaseModel.fromJson(data.first));
  }

  @override
  Future<int> count() async {
    try {
      final response =
          await _client.from(EquiposSupabaseModel.tableName).select('id');
      return response.length;
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to count equipos',
        originalError: e,
      );
    }
  }

  @override
  Future<bool> exists(String id) async {
    try {
      final response = await _client
          .from(EquiposSupabaseModel.tableName)
          .select('id')
          .eq('id', int.parse(id))
          .maybeSingle();
      return response != null;
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to check if equipo exists: $id',
        originalError: e,
      );
    }
  }

  @override
  Future<List<EquiposEntity>> getByClub(int idclub) async {
    try {
      final response = await _client
          .from(EquiposSupabaseModel.tableName)
          .select()
          .eq('idclub', idclub)
          .order('equipo');
      return EquiposSupabaseModel.fromJsonList(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get equipos by club',
        originalError: e,
      );
    }
  }

  @override
  Future<List<EquiposEntity>> getByCategoria(int idcategoria) async {
    try {
      final response = await _client
          .from(EquiposSupabaseModel.tableName)
          .select()
          .eq('idcategoria', idcategoria)
          .order('equipo');
      return EquiposSupabaseModel.fromJsonList(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get equipos by categoria',
        originalError: e,
      );
    }
  }

  @override
  Future<List<EquiposEntity>> getByTemporada(int idtemporada) async {
    try {
      final response = await _client
          .from(EquiposSupabaseModel.tableName)
          .select()
          .eq('idtemporada', idtemporada)
          .order('equipo');
      return EquiposSupabaseModel.fromJsonList(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get equipos by temporada',
        originalError: e,
      );
    }
  }

  @override
  Future<List<EquiposEntity>> getByClubAndTemporada(
      int idclub, int idtemporada) async {
    try {
      final response = await _client
          .from(EquiposSupabaseModel.tableName)
          .select()
          .eq('idclub', idclub)
          .eq('idtemporada', idtemporada)
          .order('equipo');
      return EquiposSupabaseModel.fromJsonList(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get equipos by club and temporada',
        originalError: e,
      );
    }
  }

  @override
  Future<List<EquiposEntity>> searchByNombre(String query) async {
    try {
      final response = await _client
          .from(EquiposSupabaseModel.tableName)
          .select()
          .ilike('equipo', '%$query%')
          .order('equipo');
      return EquiposSupabaseModel.fromJsonList(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to search equipos by nombre',
        originalError: e,
      );
    }
  }

  @override
  Stream<List<EquiposEntity>> watchByClub(int idclub) {
    return _client
        .from(EquiposSupabaseModel.tableName)
        .stream(primaryKey: ['id'])
        .eq('idclub', idclub)
        .order('equipo')
        .map(EquiposSupabaseModel.fromJsonList);
  }
}

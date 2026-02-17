import 'package:supabase_flutter/supabase_flutter.dart';

import '../../usuarios_contract.dart';
import '../../usuarios_entity.dart';
import 'usuarios_supabase_model.dart';
import '../../../../utils/exceptions/exceptions.dart';

/// Supabase implementation of [UsuariosDataSource]
class SupabaseUsuariosDataSource implements UsuariosDataSource {

  SupabaseUsuariosDataSource({SupabaseClient? client})
      : _client = client ?? Supabase.instance.client;
  final SupabaseClient _client;

  @override
  Future<List<UsuariosEntity>> getAll() async {
    try {
      final response = await _client
          .from(UsuariosSupabaseModel.tableName)
          .select()
          .order('nombre');
      return UsuariosSupabaseModel.fromJsonList(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get all usuarios',
        originalError: e,
      );
    }
  }

  @override
  Future<UsuariosEntity?> getById(String id) async {
    try {
      final response = await _client
          .from(UsuariosSupabaseModel.tableName)
          .select()
          .eq('id', int.parse(id))
          .maybeSingle();
      if (response == null) return null;
      return UsuariosSupabaseModel.fromJson(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get usuario by id: $id',
        originalError: e,
      );
    }
  }

  @override
  Future<UsuariosEntity> create(UsuariosEntity entity) async {
    try {
      final response = await _client
          .from(UsuariosSupabaseModel.tableName)
          .insert(UsuariosSupabaseModel.toJson(entity))
          .select()
          .single();
      return UsuariosSupabaseModel.fromJson(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to create usuario',
        originalError: e,
      );
    }
  }

  @override
  Future<UsuariosEntity> update(UsuariosEntity entity) async {
    try {
      final response = await _client
          .from(UsuariosSupabaseModel.tableName)
          .update(UsuariosSupabaseModel.toJson(entity))
          .eq('id', int.parse(entity.id))
          .select()
          .single();
      return UsuariosSupabaseModel.fromJson(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to update usuario: ${entity.id}',
        originalError: e,
      );
    }
  }

  @override
  Future<bool> delete(String id) async {
    try {
      await _client
          .from(UsuariosSupabaseModel.tableName)
          .delete()
          .eq('id', int.parse(id));
      return true;
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to delete usuario: $id',
        originalError: e,
      );
    }
  }

  @override
  Stream<List<UsuariosEntity>> watchAll() {
    return _client
        .from(UsuariosSupabaseModel.tableName)
        .stream(primaryKey: ['id'])
        .order('nombre')
        .map(UsuariosSupabaseModel.fromJsonList);
  }

  @override
  Stream<UsuariosEntity?> watchById(String id) {
    return _client
        .from(UsuariosSupabaseModel.tableName)
        .stream(primaryKey: ['id'])
        .eq('id', int.parse(id))
        .map((data) =>
            data.isEmpty ? null : UsuariosSupabaseModel.fromJson(data.first));
  }

  @override
  Future<int> count() async {
    try {
      final response =
          await _client.from(UsuariosSupabaseModel.tableName).select('id');
      return response.length;
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to count usuarios',
        originalError: e,
      );
    }
  }

  @override
  Future<bool> exists(String id) async {
    try {
      final response = await _client
          .from(UsuariosSupabaseModel.tableName)
          .select('id')
          .eq('id', int.parse(id))
          .maybeSingle();
      return response != null;
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to check if usuario exists: $id',
        originalError: e,
      );
    }
  }

  @override
  Future<UsuariosEntity?> getByEmail(String email) async {
    try {
      final response = await _client
          .from(UsuariosSupabaseModel.tableName)
          .select()
          .eq('email', email)
          .maybeSingle();
      if (response == null) return null;
      return UsuariosSupabaseModel.fromJson(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get usuario by email: $email',
        originalError: e,
      );
    }
  }

  @override
  Future<List<UsuariosEntity>> getByClub(int idclub) async {
    try {
      final response = await _client
          .from(UsuariosSupabaseModel.tableName)
          .select()
          .eq('idclub', idclub)
          .order('nombre');
      return UsuariosSupabaseModel.fromJsonList(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get usuarios by club',
        originalError: e,
      );
    }
  }

  @override
  Future<List<UsuariosEntity>> getByEquipo(int idequipo) async {
    try {
      final response = await _client
          .from(UsuariosSupabaseModel.tableName)
          .select()
          .eq('idequipo', idequipo)
          .order('nombre');
      return UsuariosSupabaseModel.fromJsonList(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get usuarios by equipo',
        originalError: e,
      );
    }
  }

  @override
  Future<UsuariosEntity?> getByUid(String uid) async {
    try {
      final response = await _client
          .from(UsuariosSupabaseModel.tableName)
          .select()
          .eq('uid', uid)
          .maybeSingle();
      if (response == null) return null;
      return UsuariosSupabaseModel.fromJson(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get usuario by uid: $uid',
        originalError: e,
      );
    }
  }

  @override
  Future<List<UsuariosEntity>> searchByNombre(String query) async {
    try {
      final response = await _client
          .from(UsuariosSupabaseModel.tableName)
          .select()
          .or('nombre.ilike.%$query%,apellidos.ilike.%$query%')
          .order('nombre');
      return UsuariosSupabaseModel.fromJsonList(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to search usuarios by nombre',
        originalError: e,
      );
    }
  }

  @override
  Future<List<UsuariosEntity>> getByPermisos(int permisos) async {
    try {
      final response = await _client
          .from(UsuariosSupabaseModel.tableName)
          .select()
          .eq('permisos', permisos)
          .order('nombre');
      return UsuariosSupabaseModel.fromJsonList(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to get usuarios by permisos',
        originalError: e,
      );
    }
  }

  @override
  Future<UsuariosEntity?> authenticate(String email, String password) async {
    try {
      final response = await _client
          .from(UsuariosSupabaseModel.tableName)
          .select()
          .eq('email', email)
          .eq('password', password)
          .maybeSingle();
      if (response == null) return null;
      return UsuariosSupabaseModel.fromJson(response);
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to authenticate usuario',
        originalError: e,
      );
    }
  }

  @override
  Stream<List<UsuariosEntity>> watchByClub(int idclub) {
    return _client
        .from(UsuariosSupabaseModel.tableName)
        .stream(primaryKey: ['id'])
        .eq('idclub', idclub)
        .order('nombre')
        .map(UsuariosSupabaseModel.fromJsonList);
  }

  @override
  Future<void> updatePassword(String id, String newPassword) async {
    try {
      await _client
          .from(UsuariosSupabaseModel.tableName)
          .update({'password': newPassword})
          .eq('id', int.parse(id));
    } catch (e) {
      throw DatasourceException(
        message: 'Failed to update password',
        originalError: e,
      );
    }
  }
}

import '../../core/base_datasource.dart';
import 'usuarios_entity.dart';

/// Contract for usuarios datasource operations
abstract class UsuariosDataSource extends BaseDatasource<UsuariosEntity> {
  /// Gets users by email
  Future<UsuariosEntity?> getByEmail(String email);

  /// Gets users by club
  Future<List<UsuariosEntity>> getByClub(int idclub);

  /// Gets users by team
  Future<List<UsuariosEntity>> getByEquipo(int idequipo);

  /// Gets users by Firebase UID
  Future<UsuariosEntity?> getByUid(String uid);

  /// Searches users by name
  Future<List<UsuariosEntity>> searchByNombre(String query);

  /// Gets users by permission level
  Future<List<UsuariosEntity>> getByPermisos(int permisos);

  /// Authenticates user
  Future<UsuariosEntity?> authenticate(String email, String password);

  /// Streams users by club
  Stream<List<UsuariosEntity>> watchByClub(int idclub);

  /// Updates user password
  Future<void> updatePassword(String id, String newPassword);
}

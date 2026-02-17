import '../../core/base_datasource.dart';
import 'clubes_entity.dart';

/// Contract for clubes datasource operations
abstract class ClubesDataSource extends BaseDatasource<ClubesEntity> {
  /// Retrieves clubs by province
  Future<List<ClubesEntity>> getByProvincia(int idprovincia);

  /// Finds a club by code
  Future<ClubesEntity?> getByCodigo(String codigo);

  /// Finds clubs by name (partial match)
  Future<List<ClubesEntity>> searchByNombre(String query);

  /// Gets validated clubs only
  Future<List<ClubesEntity>> getValidados();

  /// Gets clubs ordered by name
  Future<List<ClubesEntity>> getOrderedByNombre();

  /// Streams clubs ordered by name
  Stream<List<ClubesEntity>> watchOrdered();

  /// Gets clubs with teams count
  Future<List<Map<String, dynamic>>> getWithTeamsCount();
}

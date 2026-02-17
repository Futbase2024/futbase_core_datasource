import '../../core/base_datasource.dart';
import 'equipos_entity.dart';

/// Contract for equipos datasource operations
abstract class EquiposDataSource extends BaseDatasource<EquiposEntity> {
  /// Gets teams by club
  Future<List<EquiposEntity>> getByClub(int idclub);

  /// Gets teams by category
  Future<List<EquiposEntity>> getByCategoria(int idcategoria);

  /// Gets teams by season
  Future<List<EquiposEntity>> getByTemporada(int idtemporada);

  /// Gets teams by club and season
  Future<List<EquiposEntity>> getByClubAndTemporada(
      int idclub, int idtemporada);

  /// Searches teams by name
  Future<List<EquiposEntity>> searchByNombre(String query);

  /// Streams teams by club
  Stream<List<EquiposEntity>> watchByClub(int idclub);
}

import '../../core/base_datasource.dart';
import 'categorias_entity.dart';

/// Contract for categorias datasource operations
abstract class CategoriasDataSource extends BaseDatasource<CategoriasEntity> {
  /// Retrieves categories ordered by age range
  Future<List<CategoriasEntity>> getOrderedByAge();

  /// Finds a category by name
  Future<CategoriasEntity?> getByCategoria(String categoria);

  /// Gets categories within an age range
  Future<List<CategoriasEntity>> getByAgeRange(int minAge, int maxAge);

  /// Streams categories ordered by name
  Stream<List<CategoriasEntity>> watchOrdered();
}

import 'base_entity.dart';

/// Base datasource interface for CRUD operations
///
/// All datasource contracts must extend this interface
/// to ensure consistent API across all datasources
abstract class BaseDatasource<T extends BaseEntity> {
  /// Retrieves all entities
  Future<List<T>> getAll();

  /// Retrieves an entity by its ID
  ///
  /// Returns null if no entity exists with the given ID
  Future<T?> getById(String id);

  /// Creates a new entity
  ///
  /// Returns the created entity with generated ID
  Future<T> create(T entity);

  /// Updates an existing entity
  ///
  /// Returns the updated entity
  Future<T> update(T entity);

  /// Deletes an entity by its ID
  ///
  /// Returns true if the entity was deleted, false otherwise
  Future<bool> delete(String id);

  /// Streams all entities in real-time
  Stream<List<T>> watchAll();

  /// Streams a single entity by ID in real-time
  Stream<T?> watchById(String id);

  /// Counts all entities
  Future<int> count();

  /// Checks if an entity exists with the given ID
  Future<bool> exists(String id);
}

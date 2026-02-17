import 'package:equatable/equatable.dart';

/// Base entity class for all domain entities
///
/// All entities must extend this class to ensure consistency
/// across the datasource layer
abstract class BaseEntity extends Equatable {
  /// Unique identifier for the entity
  final String id;

  /// When the entity was created
  final DateTime createdAt;

  /// When the entity was last updated
  final DateTime? updatedAt;

  /// Creates a new [BaseEntity] instance
  const BaseEntity({
    required this.id,
    required this.createdAt,
    this.updatedAt,
  });

  /// Converts the entity to a JSON map
  Map<String, dynamic> toJson();

  /// Creates a copy of this entity with the given fields replaced
  BaseEntity copyWith();

  @override
  List<Object?> get props => [id, createdAt, updatedAt];
}

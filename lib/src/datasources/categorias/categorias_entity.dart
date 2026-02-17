import '../../core/base_entity.dart';

/// Entity representing a category (tcategorias)
class CategoriasEntity extends BaseEntity {
  /// Category name
  final String categoria;

  /// Minimum age for this category
  final int? edad1;

  /// Maximum age for this category
  final int? edad2;

  /// Creates a new [CategoriasEntity]
  const CategoriasEntity({
    required super.id,
    required this.categoria,
    this.edad1,
    this.edad2,
    required super.createdAt,
    super.updatedAt,
  });

  /// Creates a [CategoriasEntity] from JSON data
  factory CategoriasEntity.fromJson(Map<String, dynamic> json) {
    return CategoriasEntity(
      id: json['id'].toString(),
      categoria: json['categoria'] as String,
      edad1: json['edad1'] as int?,
      edad2: json['edad2'] as int?,
      createdAt: DateTime.now(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'categoria': categoria,
      'edad1': edad1,
      'edad2': edad2,
    };
  }

  @override
  CategoriasEntity copyWith({
    String? id,
    String? categoria,
    int? edad1,
    int? edad2,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CategoriasEntity(
      id: id ?? this.id,
      categoria: categoria ?? this.categoria,
      edad1: edad1 ?? this.edad1,
      edad2: edad2 ?? this.edad2,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [...super.props, categoria, edad1, edad2];

  @override
  String toString() {
    return 'CategoriasEntity(id: $id, categoria: $categoria, edad1: $edad1, edad2: $edad2)';
  }
}

import '../../categorias_entity.dart';

/// Supabase model for categorias table
///
/// Handles JSON serialization/deserialization for Supabase
class CategoriasSupabaseModel {
  /// Table name in Supabase
  static const String tableName = 'tcategorias';

  /// Creates a [CategoriasEntity] from Supabase JSON response
  static CategoriasEntity fromJson(Map<String, dynamic> json) {
    return CategoriasEntity(
      id: json['id'].toString(),
      categoria: json['categoria'] as String,
      edad1: json['edad1'] as int?,
      edad2: json['edad2'] as int?,
      createdAt: DateTime.now(),
    );
  }

  /// Converts an entity to Supabase insert/update format
  static Map<String, dynamic> toJson(CategoriasEntity entity) {
    return {
      if (entity.id.isNotEmpty && int.tryParse(entity.id) != null)
        'id': int.parse(entity.id),
      'categoria': entity.categoria,
      'edad1': entity.edad1,
      'edad2': entity.edad2,
    };
  }

  /// Converts a list of Supabase JSON responses to entities
  static List<CategoriasEntity> fromJsonList(List<dynamic> jsonList) {
    return jsonList
        .map((json) => fromJson(json as Map<String, dynamic>))
        .toList();
  }
}

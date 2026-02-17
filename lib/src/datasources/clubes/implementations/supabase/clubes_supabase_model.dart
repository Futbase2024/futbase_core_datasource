import '../../clubes_entity.dart';

/// Supabase model for clubes table
class ClubesSupabaseModel {
  /// Table name in Supabase
  static const String tableName = 'tclubes';

  /// Creates a [ClubesEntity] from Supabase JSON response
  static ClubesEntity fromJson(Map<String, dynamic> json) {
    return ClubesEntity(
      id: json['id'].toString(),
      club: json['club'] as String,
      ncorto: json['ncorto'] as String?,
      codigo: json['codigo'] as String,
      cif: json['cif'] as String,
      domicilio: json['domicilio'] as String,
      cpostal: json['cpostal'] as int?,
      telefono: json['telefono'] as String,
      email: json['email'] as String,
      web: json['web'] as String,
      escudo: json['escudo'] as String,
      idcampo: json['idcampo'] as int?,
      idlocalidad: json['idlocalidad'] as int,
      idprovincia: json['idprovincia'] as int,
      validado: json['validado'] as int?,
      asociado: json['asociado'] as int?,
      primeraeq: json['primeraeq'] as int?,
      segundaeq: json['segundaeq'] as int?,
      terceraeq: json['terceraeq'] as int?,
      primeraeqpor: json['primeraeqpor'] as int?,
      segundaeqpor: json['segundaeqpor'] as int?,
      terceraeqpor: json['terceraeqpor'] as int?,
      createdAt: DateTime.now(),
    );
  }

  /// Converts an entity to Supabase insert/update format
  static Map<String, dynamic> toJson(ClubesEntity entity) {
    return {
      if (entity.id.isNotEmpty && int.tryParse(entity.id) != null)
        'id': int.parse(entity.id),
      'club': entity.club,
      'ncorto': entity.ncorto,
      'codigo': entity.codigo,
      'cif': entity.cif,
      'domicilio': entity.domicilio,
      'cpostal': entity.cpostal,
      'telefono': entity.telefono,
      'email': entity.email,
      'web': entity.web,
      'escudo': entity.escudo,
      'idcampo': entity.idcampo,
      'idlocalidad': entity.idlocalidad,
      'idprovincia': entity.idprovincia,
      'validado': entity.validado,
      'asociado': entity.asociado,
      'primeraeq': entity.primeraeq,
      'segundaeq': entity.segundaeq,
      'terceraeq': entity.terceraeq,
      'primeraeqpor': entity.primeraeqpor,
      'segundaeqpor': entity.segundaeqpor,
      'terceraeqpor': entity.terceraeqpor,
    };
  }

  /// Converts a list of Supabase JSON responses to entities
  static List<ClubesEntity> fromJsonList(List<dynamic> jsonList) {
    return jsonList
        .map((json) => fromJson(json as Map<String, dynamic>))
        .toList();
  }
}

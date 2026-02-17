import '../../equipos_entity.dart';

/// Supabase model for equipos table
class EquiposSupabaseModel {
  static const String tableName = 'tequipos';

  static EquiposEntity fromJson(Map<String, dynamic> json) {
    return EquiposEntity(
      id: json['id'].toString(),
      equipo: json['equipo'] as String,
      ncorto: json['ncorto'] as String?,
      idcategoria: json['idcategoria'] as int,
      idtemporada: json['idtemporada'] as int,
      idclub: json['idclub'] as int,
      titulares: json['titulares'] as int?,
      minutos: json['minutos'] as int?,
      camiseta: json['camiseta'] as int?,
      informe: json['informe'] as String?,
      informeestadisticas: json['informeestadisticas'] as String?,
      informeestadisticasjug: json['informeestadisticasjug'] as String?,
      informejugadores: json['informejugadores'] as String?,
      sistema: json['sistema'] as String?,
      createdAt: DateTime.now(),
    );
  }

  static Map<String, dynamic> toJson(EquiposEntity entity) {
    return {
      if (entity.id.isNotEmpty && int.tryParse(entity.id) != null)
        'id': int.parse(entity.id),
      'equipo': entity.equipo,
      'ncorto': entity.ncorto,
      'idcategoria': entity.idcategoria,
      'idtemporada': entity.idtemporada,
      'idclub': entity.idclub,
      'titulares': entity.titulares,
      'minutos': entity.minutos,
      'camiseta': entity.camiseta,
      'informe': entity.informe,
      'informeestadisticas': entity.informeestadisticas,
      'informeestadisticasjug': entity.informeestadisticasjug,
      'informejugadores': entity.informejugadores,
      'sistema': entity.sistema,
    };
  }

  static List<EquiposEntity> fromJsonList(List<dynamic> jsonList) {
    return jsonList
        .map((json) => fromJson(json as Map<String, dynamic>))
        .toList();
  }
}

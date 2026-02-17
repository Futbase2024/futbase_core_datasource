import '../../core/base_entity.dart';

/// Entity representing a team (tequipos)
class EquiposEntity extends BaseEntity {

  const EquiposEntity({
    required super.id,
    required this.equipo,
    this.ncorto,
    required this.idcategoria,
    required this.idtemporada,
    required this.idclub,
    this.titulares,
    this.minutos,
    this.camiseta,
    this.informe,
    this.informeestadisticas,
    this.informeestadisticasjug,
    this.informejugadores,
    this.sistema,
    required required super.createdAt,
    super.updatedAt,
  });

  factory EquiposEntity.fromJson(Map<String, dynamic> json) {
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
    );
  }
  /// Team name
  final String equipo;

  /// Short name
  final String? ncorto;

  /// Category ID
  final int idcategoria;

  /// Season ID
  final int idtemporada;

  /// Club ID
  final int idclub;

  /// Starting players count
  final int? titulares;

  /// Minutes played
  final int? minutos;

  /// Jersey info
  final int? camiseta;

  /// Report
  final String? informe;

  /// Statistics report
  final String? informeestadisticas;

  /// Player statistics report
  final String? informeestadisticasjug;

  /// Players report
  final String? informejugadores;

  /// System/tactics
  final String? sistema;

  @override
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'equipo': equipo,
      'ncorto': ncorto,
      'idcategoria': idcategoria,
      'idtemporada': idtemporada,
      'idclub': idclub,
      'titulares': titulares,
      'minutos': minutos,
      'camiseta': camiseta,
      'informe': informe,
      'informeestadisticas': informeestadisticas,
      'informeestadisticasjug': informeestadisticasjug,
      'informejugadores': informejugadores,
      'sistema': sistema,
    };
  }

  @override
  EquiposEntity copyWith({
    String? id,
    String? equipo,
    String? ncorto,
    int? idcategoria,
    int? idtemporada,
    int? idclub,
    int? titulares,
    int? minutos,
    int? camiseta,
    String? informe,
    String? informeestadisticas,
    String? informeestadisticasjug,
    String? informejugadores,
    String? sistema,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EquiposEntity(
      id: id ?? this.id,
      equipo: equipo ?? this.equipo,
      ncorto: ncorto ?? this.ncorto,
      idcategoria: idcategoria ?? this.idcategoria,
      idtemporada: idtemporada ?? this.idtemporada,
      idclub: idclub ?? this.idclub,
      titulares: titulares ?? this.titulares,
      minutos: minutos ?? this.minutos,
      camiseta: camiseta ?? this.camiseta,
      informe: informe ?? this.informe,
      informeestadisticas: informeestadisticas ?? this.informeestadisticas,
      informeestadisticasjug:
          informeestadisticasjug ?? this.informeestadisticasjug,
      informejugadores: informejugadores ?? this.informejugadores,
      sistema: sistema ?? this.sistema,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        ...super.props,
        equipo,
        ncorto,
        idcategoria,
        idtemporada,
        idclub,
        titulares,
        minutos,
        camiseta,
      ];

  @override
  String toString() {
    return 'EquiposEntity(id: $id, equipo: $equipo, idclub: $idclub)';
  }
}

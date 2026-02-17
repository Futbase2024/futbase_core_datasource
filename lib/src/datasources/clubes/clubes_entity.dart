import '../../core/base_entity.dart';

/// Entity representing a club (tclubes)
class ClubesEntity extends BaseEntity {

  /// Creates a new [ClubesEntity]
  const ClubesEntity({
    required super.id,
    required this.club,
    this.ncorto,
    required this.codigo,
    required this.cif,
    required this.domicilio,
    this.cpostal,
    required this.telefono,
    required this.email,
    required this.web,
    required this.escudo,
    this.idcampo,
    required this.idlocalidad,
    required this.idprovincia,
    this.validado,
    this.asociado,
    this.primeraeq,
    this.segundaeq,
    this.terceraeq,
    this.primeraeqpor,
    this.segundaeqpor,
    this.terceraeqpor,
    required required super.createdAt,
    super.updatedAt,
  });

  /// Creates a [ClubesEntity] from JSON data
  factory ClubesEntity.fromJson(Map<String, dynamic> json) {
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
    );
  }
  /// Club name
  final String club;

  /// Short name
  final String? ncorto;

  /// Club code
  final String codigo;

  /// CIF/NIF
  final String cif;

  /// Address
  final String domicilio;

  /// Postal code
  final int? cpostal;

  /// Phone number
  final String telefono;

  /// Email
  final String email;

  /// Website
  final String web;

  /// Shield/logo URL
  final String escudo;

  /// Field ID
  final int? idcampo;

  /// Locality ID
  final int idlocalidad;

  /// Province ID
  final int idprovincia;

  /// Validated status
  final int? validado;

  /// Associated status
  final int? asociado;

  /// First team players count
  final int? primeraeq;

  /// Second team players count
  final int? segundaeq;

  /// Third team players count
  final int? terceraeq;

  /// First team percentage
  final int? primeraeqpor;

  /// Second team percentage
  final int? segundaeqpor;

  /// Third team percentage
  final int? terceraeqpor;

  @override
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'club': club,
      'ncorto': ncorto,
      'codigo': codigo,
      'cif': cif,
      'domicilio': domicilio,
      'cpostal': cpostal,
      'telefono': telefono,
      'email': email,
      'web': web,
      'escudo': escudo,
      'idcampo': idcampo,
      'idlocalidad': idlocalidad,
      'idprovincia': idprovincia,
      'validado': validado,
      'asociado': asociado,
      'primeraeq': primeraeq,
      'segundaeq': segundaeq,
      'terceraeq': terceraeq,
      'primeraeqpor': primeraeqpor,
      'segundaeqpor': segundaeqpor,
      'terceraeqpor': terceraeqpor,
    };
  }

  @override
  ClubesEntity copyWith({
    String? id,
    String? club,
    String? ncorto,
    String? codigo,
    String? cif,
    String? domicilio,
    int? cpostal,
    String? telefono,
    String? email,
    String? web,
    String? escudo,
    int? idcampo,
    int? idlocalidad,
    int? idprovincia,
    int? validado,
    int? asociado,
    int? primeraeq,
    int? segundaeq,
    int? terceraeq,
    int? primeraeqpor,
    int? segundaeqpor,
    int? terceraeqpor,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ClubesEntity(
      id: id ?? this.id,
      club: club ?? this.club,
      ncorto: ncorto ?? this.ncorto,
      codigo: codigo ?? this.codigo,
      cif: cif ?? this.cif,
      domicilio: domicilio ?? this.domicilio,
      cpostal: cpostal ?? this.cpostal,
      telefono: telefono ?? this.telefono,
      email: email ?? this.email,
      web: web ?? this.web,
      escudo: escudo ?? this.escudo,
      idcampo: idcampo ?? this.idcampo,
      idlocalidad: idlocalidad ?? this.idlocalidad,
      idprovincia: idprovincia ?? this.idprovincia,
      validado: validado ?? this.validado,
      asociado: asociado ?? this.asociado,
      primeraeq: primeraeq ?? this.primeraeq,
      segundaeq: segundaeq ?? this.segundaeq,
      terceraeq: terceraeq ?? this.terceraeq,
      primeraeqpor: primeraeqpor ?? this.primeraeqpor,
      segundaeqpor: segundaeqpor ?? this.segundaeqpor,
      terceraeqpor: terceraeqpor ?? this.terceraeqpor,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        ...super.props,
        club,
        ncorto,
        codigo,
        cif,
        domicilio,
        cpostal,
        telefono,
        email,
        web,
        escudo,
        idcampo,
        idlocalidad,
        idprovincia,
        validado,
        asociado,
      ];

  @override
  String toString() {
    return 'ClubesEntity(id: $id, club: $club, codigo: $codigo)';
  }
}

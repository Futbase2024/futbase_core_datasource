import '../../core/base_entity.dart';

/// Entity representing a user (tusuarios)
class UsuariosEntity extends BaseEntity {

  const UsuariosEntity({
    required super.id,
    required this.nombre,
    required this.apellidos,
    required this.email,
    required this.idclub,
    required this.idequipo,
    this.telefono,
    this.dni,
    this.user,
    this.password,
    this.uid,
    this.photourl,
    this.idtemporada,
    required this.permisos,
    this.observaciones,
    this.dorsal,
    this.idjugador,
    this.idempresa,
    this.notificar,
    this.estadisticas,
    this.entrenamientos,
    this.partidos,
    this.tallapeso,
    this.lesiones,
    this.cuotas,
    this.valoracion,
    this.valpartidos,
    this.valentrenos,
    required required super.createdAt,
    super.updatedAt,
  });

  factory UsuariosEntity.fromJson(Map<String, dynamic> json) {
    return UsuariosEntity(
      id: json['id'].toString(),
      nombre: json['nombre'] as String,
      apellidos: json['apellidos'] as String,
      email: json['email'] as String,
      idclub: json['idclub'] as int,
      idequipo: json['idequipo'] as int,
      telefono: json['telefono'] as String?,
      dni: json['dni'] as String?,
      user: json['user'] as String?,
      password: json['password'] as String?,
      uid: json['uid'] as String?,
      photourl: json['photourl'] as String?,
      idtemporada: json['idtemporada'] as int?,
      permisos: json['permisos'] as int,
      observaciones: json['observaciones'] as String?,
      dorsal: json['dorsal'] as int?,
      idjugador: json['idjugador'] as int?,
      idempresa: json['idempresa'] as int?,
      notificar: json['notificar'] as int?,
      estadisticas: json['estadisticas'] as int?,
      entrenamientos: json['entrenamientos'] as int?,
      partidos: json['partidos'] as int?,
      tallapeso: json['tallapeso'] as int?,
      lesiones: json['lesiones'] as int?,
      cuotas: json['cuotas'] as int?,
      valoracion: (json['valoracion'] as num?)?.toDouble(),
      valpartidos: (json['valpartidos'] as num?)?.toDouble(),
      valentrenos: (json['valentrenos'] as num?)?.toDouble(),
      createdAt: DateTime.now(),
    );
  }
  /// First name
  final String nombre;

  /// Last name
  final String apellidos;

  /// Email
  final String email;

  /// Club ID
  final int idclub;

  /// Team ID
  final int idequipo;

  /// Phone number
  final String? telefono;

  /// DNI
  final String? dni;

  /// User login
  final String? user;

  /// Password (hashed)
  final String? password;

  /// Firebase UID
  final String? uid;

  /// Photo URL
  final String? photourl;

  /// Season ID
  final int? idtemporada;

  /// Permissions level
  final int permisos;

  /// Observations
  final String? observaciones;

  /// Dorsal number
  final int? dorsal;

  /// Player ID
  final int? idjugador;

  /// Company ID
  final int? idempresa;

  /// Notifications enabled
  final int? notificar;

  /// Statistics enabled
  final int? estadisticas;

  /// Trainings enabled
  final int? entrenamientos;

  /// Matches enabled
  final int? partidos;

  /// Height/weight enabled
  final int? tallapeso;

  /// Injuries enabled
  final int? lesiones;

  /// Quotas enabled
  final int? cuotas;

  /// Valuation
  final double? valoracion;

  /// Match valuations
  final double? valpartidos;

  /// Training valuations
  final double? valentrenos;

  /// Full name getter
  String get nombreCompleto => '$nombre $apellidos';

  @override
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'apellidos': apellidos,
      'email': email,
      'idclub': idclub,
      'idequipo': idequipo,
      'telefono': telefono,
      'dni': dni,
      'user': user,
      'password': password,
      'uid': uid,
      'photourl': photourl,
      'idtemporada': idtemporada,
      'permisos': permisos,
      'observaciones': observaciones,
      'dorsal': dorsal,
      'idjugador': idjugador,
      'idempresa': idempresa,
      'notificar': notificar,
      'estadisticas': estadisticas,
      'entrenamientos': entrenamientos,
      'partidos': partidos,
      'tallapeso': tallapeso,
      'lesiones': lesiones,
      'cuotas': cuotas,
      'valoracion': valoracion,
      'valpartidos': valpartidos,
      'valentrenos': valentrenos,
    };
  }

  @override
  UsuariosEntity copyWith({
    String? id,
    String? nombre,
    String? apellidos,
    String? email,
    int? idclub,
    int? idequipo,
    String? telefono,
    String? dni,
    String? user,
    String? password,
    String? uid,
    String? photourl,
    int? idtemporada,
    int? permisos,
    String? observaciones,
    int? dorsal,
    int? idjugador,
    int? idempresa,
    int? notificar,
    int? estadisticas,
    int? entrenamientos,
    int? partidos,
    int? tallapeso,
    int? lesiones,
    int? cuotas,
    double? valoracion,
    double? valpartidos,
    double? valentrenos,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UsuariosEntity(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      apellidos: apellidos ?? this.apellidos,
      email: email ?? this.email,
      idclub: idclub ?? this.idclub,
      idequipo: idequipo ?? this.idequipo,
      telefono: telefono ?? this.telefono,
      dni: dni ?? this.dni,
      user: user ?? this.user,
      password: password ?? this.password,
      uid: uid ?? this.uid,
      photourl: photourl ?? this.photourl,
      idtemporada: idtemporada ?? this.idtemporada,
      permisos: permisos ?? this.permisos,
      observaciones: observaciones ?? this.observaciones,
      dorsal: dorsal ?? this.dorsal,
      idjugador: idjugador ?? this.idjugador,
      idempresa: idempresa ?? this.idempresa,
      notificar: notificar ?? this.notificar,
      estadisticas: estadisticas ?? this.estadisticas,
      entrenamientos: entrenamientos ?? this.entrenamientos,
      partidos: partidos ?? this.partidos,
      tallapeso: tallapeso ?? this.tallapeso,
      lesiones: lesiones ?? this.lesiones,
      cuotas: cuotas ?? this.cuotas,
      valoracion: valoracion ?? this.valoracion,
      valpartidos: valpartidos ?? this.valpartidos,
      valentrenos: valentrenos ?? this.valentrenos,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        ...super.props,
        nombre,
        apellidos,
        email,
        idclub,
        idequipo,
        permisos,
      ];

  @override
  String toString() {
    return 'UsuariosEntity(id: $id, nombre: $nombreCompleto, email: $email)';
  }
}

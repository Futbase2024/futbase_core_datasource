import '../../usuarios_entity.dart';

/// Supabase model for usuarios table
class UsuariosSupabaseModel {
  static const String tableName = 'tusuarios';

  static UsuariosEntity fromJson(Map<String, dynamic> json) {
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

  static Map<String, dynamic> toJson(UsuariosEntity entity) {
    return {
      if (entity.id.isNotEmpty && int.tryParse(entity.id) != null)
        'id': int.parse(entity.id),
      'nombre': entity.nombre,
      'apellidos': entity.apellidos,
      'email': entity.email,
      'idclub': entity.idclub,
      'idequipo': entity.idequipo,
      'telefono': entity.telefono,
      'dni': entity.dni,
      'user': entity.user,
      'password': entity.password,
      'uid': entity.uid,
      'photourl': entity.photourl,
      'idtemporada': entity.idtemporada,
      'permisos': entity.permisos,
      'observaciones': entity.observaciones,
      'dorsal': entity.dorsal,
      'idjugador': entity.idjugador,
      'idempresa': entity.idempresa,
      'notificar': entity.notificar,
      'estadisticas': entity.estadisticas,
      'entrenamientos': entity.entrenamientos,
      'partidos': entity.partidos,
      'tallapeso': entity.tallapeso,
      'lesiones': entity.lesiones,
      'cuotas': entity.cuotas,
      'valoracion': entity.valoracion,
      'valpartidos': entity.valpartidos,
      'valentrenos': entity.valentrenos,
    };
  }

  static List<UsuariosEntity> fromJsonList(List<dynamic> jsonList) {
    return jsonList
        .map((json) => fromJson(json as Map<String, dynamic>))
        .toList();
  }
}

import 'dart:io';

/// Datos comunes de toda credencial.
sealed class Credencial {
  final String nombre;
  final String ci;
  final File foto;
  final File qr;

  const Credencial({
    required this.nombre,
    required this.ci,
    required this.foto,
    required this.qr,
  });

  /// Administrativo = vertical, pasante = horizontal.
  bool get esVertical;

  String get nombreArchivo;
}

class CredencialAdministrativo extends Credencial {
  final String especialidad;
  final String cargo;

  const CredencialAdministrativo({
    required super.nombre,
    required super.ci,
    required super.foto,
    required super.qr,
    required this.especialidad,
    required this.cargo,
  });

  @override
  bool get esVertical => true;

  @override
  String get nombreArchivo => 'credencial_administrativo_$ci';
}

class CredencialPasante extends Credencial {
  final String area;

  const CredencialPasante({
    required super.nombre,
    required super.ci,
    required super.foto,
    required super.qr,
    required this.area,
  });

  @override
  bool get esVertical => false;

  @override
  String get nombreArchivo => 'credencial_pasante_$ci';
}

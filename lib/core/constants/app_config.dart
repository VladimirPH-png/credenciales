/// Usuarios que pueden entrar a la app (usuario: contraseña).
/// Cámbialos aquí. Ojo: están dentro de la app, no es un login con servidor.
class AppConfig {
  AppConfig._();

  static const Map<String, String> usuarios = {
    'admin': 'facebol2026',
    'sistemas': 'sistemas2026',
  };
}

/// Datos de la empresa que se imprimen en la credencial de pasante.
class EmpresaInfo {
  EmpresaInfo._();

  static const telefono = '+591 76266570';
  static const facebook = 'facebook.com/facebolsrl';
  static const direccion =
      'El Alto, Zona Alto Lima Av. Chacaltaya a Dos Cuadras de la Plaza Bolivian';
}

class AppAssets {
  AppAssets._();

  static const logo = 'assets/images/logo.png';
  static const logoBlanco = 'assets/images/logo_blanco.png';
}

/// Medidas de la credencial. Tamaño carnet (CR80): 85,6 x 54 mm.
class CarnetSize {
  CarnetSize._();

  static const double mmLargo = 85.6;
  static const double mmCorto = 54.0;

  // Tamaño base en píxeles lógicos (misma proporción que 85,6 x 54).
  static const double largo = 428;
  static const double corto = 270;
}

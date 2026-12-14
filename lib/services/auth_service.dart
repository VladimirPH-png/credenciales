import '../core/constants/app_config.dart';

class AuthService {
  AuthService._();

  static bool login(String usuario, String clave) {
    final esperada = AppConfig.usuarios[usuario.trim().toLowerCase()];
    return esperada != null && esperada == clave;
  }
}

# Credenciales FaceBol (Flutter)

## Instalar en tu proyecto
1. Borra el contenido de tu carpeta `lib/` y copia aquí la carpeta `lib/` de este proyecto.
2. Copia la carpeta `assets/` (con los dos logos) a la raíz de tu proyecto.
3. En tu `pubspec.yaml` (conserva tu `name:`) deja así las secciones:

```yaml
dependencies:
  flutter:
    sdk: flutter
  image_picker: ^1.0.7
  path_provider: ^2.1.2
  share_plus: ^7.2.2
  pdf: ^3.10.8
  printing: ^5.12.0

flutter:
  uses-material-design: true
  assets:
    - assets/images/logo.png
    - assets/images/logo_blanco.png
```
4. `flutter pub get` y luego `flutter run`.

## Usuarios de acceso
Se editan en `lib/core/constants/app_config.dart`.
Por defecto: `admin` / `facebol2026` y `sistemas` / `sistemas2026`.

## Datos de contacto del pasante
También en `app_config.dart` (clase `EmpresaInfo`): teléfono, Facebook y dirección.

## Impresión
PDF con medidas exactas de carnet (85,6 x 54 mm): horizontal para pasante, vertical para administrativo.

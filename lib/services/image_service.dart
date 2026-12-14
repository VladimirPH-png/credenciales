import 'dart:io';

import 'package:image_picker/image_picker.dart';

class ImageService {
  ImageService._();

  static final _picker = ImagePicker();

  /// Abre la galería y devuelve la imagen elegida (o null si se cancela).
  static Future<File?> desdeGaleria() async {
    final x = await _picker.pickImage(source: ImageSource.gallery);
    return x == null ? null : File(x.path);
  }
}

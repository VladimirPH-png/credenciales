import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

/// Formas geométricas de los costados y franja inferior (credencial vertical).
class FondoAdministrativoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width, h = s.height;
    final ancho = w * .10;

    Paint pintura(Color c, [int alpha = 255]) =>
        Paint()..color = c.withAlpha(alpha);

    void poligono(List<Offset> pts, Paint p) {
      final path = Path()..moveTo(pts.first.dx, pts.first.dy);
      for (final o in pts.skip(1)) {
        path.lineTo(o.dx, o.dy);
      }
      canvas.drawPath(path..close(), p);
    }

    for (final espejo in [false, true]) {
      Offset o(double dx, double dy) =>
          Offset(espejo ? w - dx : dx, h * dy);

      poligono([o(0, .16), o(ancho, .26), o(0, .38)],
          pintura(AppColors.orange, 235));
      poligono([o(0, .38), o(ancho * .8, .43), o(0, .49)],
          pintura(AppColors.navy));
      poligono([o(0, .60), o(ancho * 1.1, .70), o(0, .82)],
          pintura(AppColors.orange, 235));
    }

    // Franja inferior
    canvas.drawRect(Rect.fromLTWH(0, h - 12, w, 12), pintura(AppColors.navy));
    canvas.drawRect(
        Rect.fromLTWH(w * .72, h - 12, w * .28, 12), pintura(AppColors.orange));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

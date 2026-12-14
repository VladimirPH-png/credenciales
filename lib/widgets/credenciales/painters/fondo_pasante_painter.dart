import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

/// Franja azul superior con borde diagonal naranja y barra inferior
/// (credencial horizontal).
class FondoPasantePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width, h = s.height;

    final banda = Path()
      ..moveTo(0, 0)
      ..lineTo(w, 0)
      ..lineTo(w, h * .34)
      ..lineTo(0, h * .51)
      ..close();

    canvas.drawPath(
      banda,
      Paint()
        ..shader = const LinearGradient(
          colors: [AppColors.navyDark, AppColors.navy, AppColors.azul],
        ).createShader(Rect.fromLTWH(0, 0, w, h * .5)),
    );

    // Detalles translúcidos dentro de la franja
    canvas.save();
    canvas.clipPath(banda);
    final detalle = Paint()..color = Colors.white.withAlpha(16);
    canvas.drawPath(
      Path()
        ..moveTo(w * .42, 0)
        ..lineTo(w * .58, 0)
        ..lineTo(w * .34, h * .55)
        ..lineTo(w * .18, h * .55)
        ..close(),
      detalle,
    );
    canvas.drawPath(
      Path()
        ..moveTo(w * .62, 0)
        ..lineTo(w * .68, 0)
        ..lineTo(w * .44, h * .55)
        ..lineTo(w * .38, h * .55)
        ..close(),
      detalle,
    );
    canvas.restore();

    // Filo naranja bajo la franja
    canvas.drawPath(
      Path()
        ..moveTo(0, h * .51)
        ..lineTo(w, h * .34)
        ..lineTo(w, h * .34 + 5)
        ..lineTo(0, h * .51 + 5)
        ..close(),
      Paint()..color = AppColors.orange,
    );

    // Barra inferior
    canvas.drawRect(
        Rect.fromLTWH(0, h - 8, w, 8), Paint()..color = AppColors.navy);
    canvas.drawRect(Rect.fromLTWH(w * .74, h - 8, w * .26, 8),
        Paint()..color = AppColors.orange);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

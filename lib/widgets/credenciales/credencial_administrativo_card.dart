import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_config.dart';
import '../../models/credencial.dart';
import 'fit_text.dart';
import 'painters/fondo_administrativo_painter.dart';

/// Credencial vertical (270 x 428). El QR usa el espacio sobrante,
/// así el contenido nunca se desborda.
class CredencialAdministrativoCard extends StatelessWidget {
  final CredencialAdministrativo data;

  const CredencialAdministrativoCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.white,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: FondoAdministrativoPainter()),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 26),
            child: Column(
              children: [
                SizedBox(
                  height: 36,
                  child: Image.asset(AppAssets.logo, fit: BoxFit.contain),
                ),
                const SizedBox(height: 8),
                _especialidad(),
                const SizedBox(height: 10),
                _foto(),
                const SizedBox(height: 10),
                FitText(
                  data.nombre.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navy,
                    letterSpacing: .3,
                  ),
                ),
                const SizedBox(height: 2),
                FitText(
                  data.cargo.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.orange,
                    letterSpacing: 1.6,
                  ),
                ),
                const SizedBox(height: 6),
                _ci(),
                const SizedBox(height: 8),
                Expanded(child: _qr()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _especialidad() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.navy,
        borderRadius: BorderRadius.circular(20),
      ),
      child: FitText(
        data.especialidad,
        style: const TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _foto() {
    return SizedBox(
      width: 108,
      height: 128,
      child: Stack(
        children: [
          // Sombra naranja desplazada
          Positioned(
            left: 8,
            top: 8,
            right: 0,
            bottom: 0,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.orange,
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          Positioned(
            left: 0,
            top: 0,
            right: 8,
            bottom: 8,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: AppColors.navy, width: 3),
                borderRadius: BorderRadius.circular(16),
              ),
              clipBehavior: Clip.antiAlias,
              child: Image.file(
                data.foto,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _ci() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0xFFEEF2F9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        'C.I. ${data.ci}',
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: AppColors.navy,
        ),
      ),
    );
  }

  Widget _qr() {
    return Center(
      child: AspectRatio(
        aspectRatio: 1,
        child: Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.borde),
          ),
          child: Image.file(data.qr, fit: BoxFit.contain),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_config.dart';
import '../../models/credencial.dart';
import 'fit_text.dart';
import 'painters/fondo_pasante_painter.dart';

/// Credencial horizontal (428 x 270).
/// Izquierda: logo, QR y contacto. Derecha: área, foto, nombre y C.I.
class CredencialPasanteCard extends StatelessWidget {
  final CredencialPasante data;

  const CredencialPasanteCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.white,
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: FondoPasantePainter())),

          // Logo blanco sobre la franja azul
          Positioned(
            left: 16,
            top: 13,
            height: 30,
            child: Image.asset(
              AppAssets.logoBlanco,
              fit: BoxFit.contain,
              alignment: Alignment.centerLeft,
            ),
          ),

          // Área / departamento
          Positioned(
            left: 140,
            right: 128,
            top: 46,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ÁREA / DEPARTAMENTO',
                  style: TextStyle(
                    fontSize: 7.5,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.2,
                    color: Colors.white.withAlpha(200),
                  ),
                ),
                const SizedBox(height: 2),
                FitText(
                  data.area.toUpperCase(),
                  alignment: Alignment.centerLeft,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          // Foto
          Positioned(
            right: 14,
            top: 24,
            width: 104,
            height: 126,
            child: Container(
              padding: const EdgeInsets.all(3.5),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(60),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(11),
                child: Image.file(
                  data.foto,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
            ),
          ),

          // QR en panel blanco
          Positioned(
            left: 14,
            top: 58,
            width: 114,
            height: 114,
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(45),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Image.file(data.qr, fit: BoxFit.contain),
            ),
          ),

          // Contacto
          Positioned(
            left: 16,
            top: 180,
            width: 122,
            height: 76,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.topLeft,
              child: SizedBox(
                width: 122,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _contacto(Icons.phone, EmpresaInfo.telefono),
                    const SizedBox(height: 4),
                    _contacto(Icons.facebook, EmpresaInfo.facebook),
                    const SizedBox(height: 4),
                    _contacto(Icons.location_on, EmpresaInfo.direccion,
                        lineas: 4),
                  ],
                ),
              ),
            ),
          ),

          // Nombre
          Positioned(
            left: 140,
            right: 14,
            top: 158,
            child: FitText(
              data.nombre.toUpperCase(),
              alignment: Alignment.centerLeft,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.w800,
                color: AppColors.navy,
                letterSpacing: .3,
              ),
            ),
          ),

          // Línea divisoria
          Positioned(
            left: 140,
            right: 14,
            top: 192,
            height: 2,
            child: Row(
              children: [
                Container(width: 46, color: AppColors.orange),
                Expanded(child: Container(color: AppColors.borde)),
              ],
            ),
          ),

          // Cargo y C.I.
          Positioned(
            left: 140,
            right: 14,
            top: 202,
            child: Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.orange,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'PASANTE',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FitText(
                    'C.I. ${data.ci}',
                    alignment: Alignment.centerRight,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.navy,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _contacto(IconData icono, String texto, {int lineas = 1}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: const BoxDecoration(
            color: AppColors.navy,
            shape: BoxShape.circle,
          ),
          child: Icon(icono, size: 8.5, color: Colors.white),
        ),
        const SizedBox(width: 5),
        Expanded(
          child: Text(
            texto,
            maxLines: lineas,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 7.5,
              height: 1.25,
              color: AppColors.texto,
            ),
          ),
        ),
      ],
    );
  }
}

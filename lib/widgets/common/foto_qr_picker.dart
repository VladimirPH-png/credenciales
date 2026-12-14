import 'dart:io';

import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

/// Dos recuadros para subir la foto de la persona y el QR desde la galería.
class FotoQrPicker extends StatelessWidget {
  final File? foto;
  final File? qr;
  final VoidCallback onFoto;
  final VoidCallback onQr;

  const FotoQrPicker({
    super.key,
    required this.foto,
    required this.qr,
    required this.onFoto,
    required this.onQr,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _Selector(
            titulo: 'Foto de la persona',
            archivo: foto,
            icono: Icons.add_a_photo_outlined,
            ajuste: BoxFit.cover,
            onTap: onFoto,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: _Selector(
            titulo: 'Código QR',
            archivo: qr,
            icono: Icons.qr_code_2,
            ajuste: BoxFit.contain,
            onTap: onQr,
          ),
        ),
      ],
    );
  }
}

class _Selector extends StatelessWidget {
  final String titulo;
  final File? archivo;
  final IconData icono;
  final BoxFit ajuste;
  final VoidCallback onTap;

  const _Selector({
    required this.titulo,
    required this.archivo,
    required this.icono,
    required this.ajuste,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cargado = archivo != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titulo,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppColors.texto,
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: cargado ? AppColors.navy : AppColors.borde,
                width: cargado ? 2 : 1.5,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: cargado
                ? Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.file(archivo!, fit: ajuste),
                      Positioned(
                        right: 6,
                        bottom: 6,
                        child: CircleAvatar(
                          radius: 14,
                          backgroundColor: AppColors.navy,
                          child: const Icon(Icons.edit,
                              size: 14, color: Colors.white),
                        ),
                      ),
                    ],
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: AppColors.navy.withAlpha(20),
                        child: Icon(icono, color: AppColors.navy, size: 26),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Elegir de galería',
                        style: TextStyle(
                            fontSize: 12, color: AppColors.textoSuave),
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}

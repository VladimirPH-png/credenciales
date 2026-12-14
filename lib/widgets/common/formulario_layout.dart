import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

/// Estructura común de los formularios (pasante y administrativo).
class FormularioLayout extends StatelessWidget {
  final String titulo;
  final String descripcion;
  final GlobalKey<FormState> formKey;
  final List<Widget> campos;
  final Widget imagenes;
  final VoidCallback onGenerar;

  const FormularioLayout({
    super.key,
    required this.titulo,
    required this.descripcion,
    required this.formKey,
    required this.campos,
    required this.imagenes,
    required this.onGenerar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titulo)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          children: [
            Text(
              descripcion,
              style: const TextStyle(
                fontSize: 14,
                height: 1.4,
                color: AppColors.textoSuave,
              ),
            ),
            const SizedBox(height: 18),
            Form(key: formKey, child: Column(children: campos)),
            const SizedBox(height: 4),
            imagenes,
            const SizedBox(height: 26),
            FilledButton.icon(
              onPressed: onGenerar,
              icon: const Icon(Icons.badge_outlined),
              label: const Text('Generar credencial'),
            ),
          ],
        ),
      ),
    );
  }
}

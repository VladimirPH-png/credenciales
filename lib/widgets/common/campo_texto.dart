import 'package:flutter/material.dart';

class CampoTexto extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icono;
  final TextInputType? teclado;
  final TextCapitalization capitalizacion;

  const CampoTexto({
    super.key,
    required this.controller,
    required this.label,
    required this.icono,
    this.teclado,
    this.capitalizacion = TextCapitalization.words,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        keyboardType: teclado,
        textCapitalization: capitalizacion,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icono),
        ),
        validator: (v) =>
            (v == null || v.trim().isEmpty) ? 'Completa este campo' : null,
      ),
    );
  }
}

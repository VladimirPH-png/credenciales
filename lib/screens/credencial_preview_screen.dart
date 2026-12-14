import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../models/credencial.dart';
import '../services/credencial_exporter.dart';
import '../widgets/credenciales/credencial_view.dart';

class CredencialPreviewScreen extends StatefulWidget {
  final Credencial credencial;

  const CredencialPreviewScreen({super.key, required this.credencial});

  @override
  State<CredencialPreviewScreen> createState() =>
      _CredencialPreviewScreenState();
}

class _CredencialPreviewScreenState extends State<CredencialPreviewScreen> {
  final _key = GlobalKey();
  bool _ocupado = false;

  Future<void> _ejecutar(Future<void> Function() accion) async {
    if (_ocupado) return;
    setState(() => _ocupado = true);
    try {
      await accion();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo completar la acción: $e')),
      );
    } finally {
      if (mounted) setState(() => _ocupado = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.credencial;

    return Scaffold(
      appBar: AppBar(title: const Text('Vista previa')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: FittedBox(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(60),
                            blurRadius: 24,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        // Lo que se exporta es el contenido sin esquinas
                        // redondeadas (sangrado completo para imprimir).
                        child: RepaintBoundary(
                          key: _key,
                          child: CredencialView(credencial: c),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(25),
                    blurRadius: 16,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.straighten,
                          size: 16, color: AppColors.textoSuave),
                      SizedBox(width: 6),
                      Text(
                        'Tamaño carnet 85,6 × 54 mm, listo para imprimir',
                        style: TextStyle(
                            fontSize: 12.5, color: AppColors.textoSuave),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    onPressed: _ocupado
                        ? null
                        : () => _ejecutar(
                            () => CredencialExporter.descargarPdf(_key, c)),
                    icon: _ocupado
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white),
                          )
                        : const Icon(Icons.picture_as_pdf_outlined),
                    label: const Text('Descargar PDF'),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _ocupado
                              ? null
                              : () => _ejecutar(
                                  () => CredencialExporter.imprimir(_key, c)),
                          icon: const Icon(Icons.print_outlined),
                          label: const Text('Imprimir'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _ocupado
                              ? null
                              : () => _ejecutar(() =>
                                  CredencialExporter.compartirPng(_key, c)),
                          icon: const Icon(Icons.image_outlined),
                          label: const Text('Imagen PNG'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

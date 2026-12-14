import 'dart:io';

import 'package:flutter/material.dart';

import '../models/credencial.dart';
import '../services/image_service.dart';
import '../widgets/common/campo_texto.dart';
import '../widgets/common/formulario_layout.dart';
import '../widgets/common/foto_qr_picker.dart';
import 'credencial_preview_screen.dart';

class FormularioAdministrativoScreen extends StatefulWidget {
  const FormularioAdministrativoScreen({super.key});

  @override
  State<FormularioAdministrativoScreen> createState() =>
      _FormularioAdministrativoScreenState();
}

class _FormularioAdministrativoScreenState
    extends State<FormularioAdministrativoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _especialidad =
      TextEditingController(text: 'Especialista en Ingeniería de Sistemas');
  final _nombre = TextEditingController();
  final _cargo = TextEditingController();
  final _ci = TextEditingController();

  File? _foto;
  File? _qr;

  @override
  void dispose() {
    _especialidad.dispose();
    _nombre.dispose();
    _cargo.dispose();
    _ci.dispose();
    super.dispose();
  }

  Future<void> _elegir({required bool esFoto}) async {
    final f = await ImageService.desdeGaleria();
    if (f == null) return;
    setState(() => esFoto ? _foto = f : _qr = f);
  }

  void _generar() {
    if (!_formKey.currentState!.validate()) return;
    if (_foto == null || _qr == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Sube la foto de la persona y el QR para continuar.'),
      ));
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CredencialPreviewScreen(
          credencial: CredencialAdministrativo(
            especialidad: _especialidad.text.trim(),
            nombre: _nombre.text.trim(),
            cargo: _cargo.text.trim(),
            ci: _ci.text.trim(),
            foto: _foto!,
            qr: _qr!,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FormularioLayout(
      titulo: 'Personal administrativo',
      descripcion: 'Completa los datos y sube la foto y el QR. '
          'La credencial se genera en formato vertical.',
      formKey: _formKey,
      campos: [
        CampoTexto(
            controller: _especialidad,
            label: 'Especialidad (recuadro superior)',
            icono: Icons.workspace_premium_outlined,
            capitalizacion: TextCapitalization.sentences),
        CampoTexto(
            controller: _nombre,
            label: 'Nombre completo',
            icono: Icons.person_outline),
        CampoTexto(
            controller: _cargo, label: 'Cargo', icono: Icons.work_outline),
        CampoTexto(
          controller: _ci,
          label: 'C.I.',
          icono: Icons.badge_outlined,
          teclado: TextInputType.number,
        ),
      ],
      imagenes: FotoQrPicker(
        foto: _foto,
        qr: _qr,
        onFoto: () => _elegir(esFoto: true),
        onQr: () => _elegir(esFoto: false),
      ),
      onGenerar: _generar,
    );
  }
}

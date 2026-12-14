import 'dart:io';

import 'package:flutter/material.dart';

import '../models/credencial.dart';
import '../services/image_service.dart';
import '../widgets/common/campo_texto.dart';
import '../widgets/common/formulario_layout.dart';
import '../widgets/common/foto_qr_picker.dart';
import 'credencial_preview_screen.dart';

class FormularioPasanteScreen extends StatefulWidget {
  const FormularioPasanteScreen({super.key});

  @override
  State<FormularioPasanteScreen> createState() =>
      _FormularioPasanteScreenState();
}

class _FormularioPasanteScreenState extends State<FormularioPasanteScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombre = TextEditingController();
  final _ci = TextEditingController();
  final _area = TextEditingController();

  File? _foto;
  File? _qr;

  @override
  void dispose() {
    _nombre.dispose();
    _ci.dispose();
    _area.dispose();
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
          credencial: CredencialPasante(
            nombre: _nombre.text.trim(),
            ci: _ci.text.trim(),
            area: _area.text.trim(),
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
      titulo: 'Credencial de pasante',
      descripcion: 'Completa los datos y sube la foto y el QR. '
          'La credencial se genera en formato horizontal.',
      formKey: _formKey,
      campos: [
        CampoTexto(
            controller: _nombre,
            label: 'Nombre completo',
            icono: Icons.person_outline),
        CampoTexto(
          controller: _ci,
          label: 'C.I.',
          icono: Icons.badge_outlined,
          teclado: TextInputType.number,
        ),
        CampoTexto(
            controller: _area,
            label: 'Área / Departamento',
            icono: Icons.apartment_outlined),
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

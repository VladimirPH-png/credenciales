import 'package:flutter/material.dart';

import '../../core/constants/app_config.dart';
import '../../models/credencial.dart';
import 'credencial_administrativo_card.dart';
import 'credencial_pasante_card.dart';

/// Elige el diseño según el tipo de credencial y le da su tamaño base.
class CredencialView extends StatelessWidget {
  final Credencial credencial;

  const CredencialView({super.key, required this.credencial});

  @override
  Widget build(BuildContext context) {
    final vertical = credencial.esVertical;
    return SizedBox(
      width: vertical ? CarnetSize.corto : CarnetSize.largo,
      height: vertical ? CarnetSize.largo : CarnetSize.corto,
      child: switch (credencial) {
        CredencialAdministrativo c => CredencialAdministrativoCard(data: c),
        CredencialPasante c => CredencialPasanteCard(data: c),
      },
    );
  }
}

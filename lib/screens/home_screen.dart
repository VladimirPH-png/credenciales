import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_config.dart';
import 'formulario_administrativo_screen.dart';
import 'formulario_pasante_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatelessWidget {
  final String usuario;

  const HomeScreen({super.key, required this.usuario});

  void _salir(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(
                22, MediaQuery.of(context).padding.top + 12, 12, 30),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.navyDark, AppColors.navy, AppColors.azul],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Image.asset(AppAssets.logoBlanco, height: 34),
                    const Spacer(),
                    IconButton(
                      tooltip: 'Cerrar sesión',
                      onPressed: () => _salir(context),
                      icon: const Icon(Icons.logout, color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Text(
                  'Hola, $usuario',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Generador de credenciales',
                  style: TextStyle(
                      color: Colors.white.withAlpha(210), fontSize: 14),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Text(
                  '¿Qué credencial quieres crear?',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.texto,
                  ),
                ),
                const SizedBox(height: 16),
                _OpcionCard(
                  titulo: 'Pasante',
                  subtitulo: 'Credencial horizontal con QR, área y contacto',
                  vertical: false,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const FormularioPasanteScreen()),
                  ),
                ),
                const SizedBox(height: 14),
                _OpcionCard(
                  titulo: 'Personal administrativo',
                  subtitulo: 'Credencial vertical con cargo y QR',
                  vertical: true,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const FormularioAdministrativoScreen()),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OpcionCard extends StatelessWidget {
  final String titulo;
  final String subtitulo;
  final bool vertical;
  final VoidCallback onTap;

  const _OpcionCard({
    required this.titulo,
    required this.subtitulo,
    required this.vertical,
    required this.onTap,
  });

  Widget _miniatura() {
    return Container(
      width: 78,
      height: 78,
      decoration: BoxDecoration(
        color: AppColors.navy.withAlpha(16),
        borderRadius: BorderRadius.circular(18),
      ),
      alignment: Alignment.center,
      child: Container(
        width: vertical ? 34 : 54,
        height: vertical ? 54 : 34,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: AppColors.navy, width: 2),
        ),
        padding: const EdgeInsets.all(4),
        child: Align(
          alignment: vertical ? Alignment.bottomCenter : Alignment.bottomLeft,
          child: Container(
            width: vertical ? 18 : 22,
            height: 5,
            decoration: BoxDecoration(
              color: AppColors.orange,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      elevation: 2,
      shadowColor: Colors.black.withAlpha(40),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              _miniatura(),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      titulo,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: AppColors.navy,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitulo,
                      style: const TextStyle(
                          fontSize: 12.5,
                          height: 1.3,
                          color: AppColors.textoSuave),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.orange),
            ],
          ),
        ),
      ),
    );
  }
}

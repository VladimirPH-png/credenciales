import 'package:flutter/material.dart';

/// Texto de una sola línea que se reduce solo si no cabe (nunca desborda).
class FitText extends StatelessWidget {
  final String texto;
  final TextStyle style;
  final Alignment alignment;

  const FitText(
    this.texto, {
    super.key,
    required this.style,
    this.alignment = Alignment.center,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: alignment,
        child: Text(texto, maxLines: 1, style: style),
      ),
    );
  }
}

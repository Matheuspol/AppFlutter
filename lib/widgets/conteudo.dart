import 'package:flutter/material.dart';

// Centraliza o conteúdo e limita a largura em telas grandes
class Conteudo extends StatelessWidget {
  const Conteudo({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: child,
      ),
    );
  }
}

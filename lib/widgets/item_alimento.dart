import 'package:flutter/material.dart';

import '../models/alimento.dart';
import '../utils/datas.dart';

// Cartão de um alimento. Arrastar para a esquerda exclui.
class ItemAlimento extends StatelessWidget {
  const ItemAlimento({
    super.key,
    required this.alimento,
    required this.aoExcluir,
  });

  final Alimento alimento;
  final VoidCallback aoExcluir;

  Color get _cor => switch (alimento.status) {
        Status.vencido => Colors.red,
        Status.atencao => Colors.orange,
        Status.emDia => Colors.green,
      };

  IconData get _icone => switch (alimento.status) {
        Status.vencido => Icons.error_outline,
        Status.atencao => Icons.warning_amber_rounded,
        Status.emDia => Icons.check_circle_outline,
      };

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ObjectKey(alimento),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => aoExcluir(),
      background: Container(
        margin: const EdgeInsets.all(4),
        padding: const EdgeInsets.only(right: 24),
        alignment: Alignment.centerRight,
        color: Colors.red,
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: Card(
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: _cor.withAlpha(30),
            child: Icon(_icone, color: _cor),
          ),
          title: Text(alimento.nome),
          subtitle: Text(
            '${alimento.situacao} - ${formatarData(alimento.validade)}',
          ),
        ),
      ),
    );
  }
}

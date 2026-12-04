import 'package:flutter/material.dart' show DateUtils;

enum Status { vencido, atencao, emDia }

class Alimento {
  static const diasDeAlerta = 3;

  final String nome;
  final DateTime validade;

  Alimento(this.nome, this.validade);

  Alimento.fromJson(Map<String, dynamic> json)
      : nome = json['nome'],
        validade = DateTime.parse(json['validade']);

  Map<String, dynamic> toJson() => {
        'nome': nome,
        'validade': validade.toIso8601String(),
      };

  // Negativo significa que já venceu
  int get diasRestantes {
    final hoje = DateUtils.dateOnly(DateTime.now());
    return DateUtils.dateOnly(validade).difference(hoje).inDays;
  }

  Status get status {
    if (diasRestantes < 0) return Status.vencido;
    if (diasRestantes <= diasDeAlerta) return Status.atencao;
    return Status.emDia;
  }

  String get situacao {
    if (diasRestantes < 0) return 'Vencido';
    if (diasRestantes == 0) return 'Vence hoje';
    return 'Vence em $diasRestantes dia(s)';
  }
}

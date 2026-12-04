import 'dart:collection';

import 'package:flutter/foundation.dart';

import '../models/alimento.dart';
import '../services/armazenamento_service.dart';
import '../utils/datas.dart';

// Mantém a lista em memória, salva as mudanças e avisa a tela
class AlimentosController extends ChangeNotifier {
  final _armazenamento = ArmazenamentoService();
  List<Alimento> _alimentos = [];
  bool _carregando = true;

  List<Alimento> get alimentos => UnmodifiableListView(_alimentos);
  bool get carregando => _carregando;

  Future<void> carregar() async {
    _alimentos = await _armazenamento.carregar() ?? _exemplos();
    _carregando = false;
    notifyListeners();
  }

  Future<void> adicionar(Alimento alimento) {
    _alimentos.add(alimento);
    _alimentos.sort((a, b) => a.validade.compareTo(b.validade));
    return _atualizar();
  }

  Future<void> remover(Alimento alimento) {
    _alimentos.remove(alimento);
    return _atualizar();
  }

  Future<void> _atualizar() {
    notifyListeners();
    return _armazenamento.salvar(_alimentos);
  }

  // Dados de demonstração para o primeiro acesso
  List<Alimento> _exemplos() => [
        Alimento('Iogurte', daquiA(-2)),
        Alimento('Leite', daquiA(2)),
        Alimento('Arroz', daquiA(30)),
      ];
}

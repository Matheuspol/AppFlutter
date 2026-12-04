import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/alimento.dart';

// Guarda a lista no aparelho, convertida para texto JSON
class ArmazenamentoService {
  static const _chave = 'alimentos';

  final _preferencias = SharedPreferencesAsync();

  // Retorna null quando nada foi salvo ainda (primeiro acesso)
  Future<List<Alimento>?> carregar() async {
    final texto = await _preferencias.getString(_chave);
    if (texto == null) return null;

    final List<dynamic> lista = jsonDecode(texto);
    return lista.map((item) => Alimento.fromJson(item)).toList();
  }

  Future<void> salvar(List<Alimento> alimentos) {
    return _preferencias.setString(_chave, jsonEncode(alimentos));
  }
}

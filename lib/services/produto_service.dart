import 'dart:convert';

import 'package:http/http.dart' as http;

// Consulta a API pública Open Food Facts pelo código de barras
class ProdutoService {
  // Retorna null se o produto não estiver na base
  Future<String?> buscarNome(String codigo) async {
    final url = Uri.https(
      'world.openfoodfacts.org',
      '/api/v2/product/$codigo.json',
      {'fields': 'product_name,product_name_pt'},
    );

    final resposta = await http.get(url).timeout(const Duration(seconds: 10));

    if (resposta.statusCode == 404) return null;
    if (resposta.statusCode != 200) {
      throw http.ClientException('Erro ${resposta.statusCode}', url);
    }

    final produto = jsonDecode(utf8.decode(resposta.bodyBytes))['product'];

    for (final campo in ['product_name_pt', 'product_name']) {
      final String? nome = produto?[campo];
      if (nome != null && nome.isNotEmpty) return nome;
    }
    return null;
  }
}

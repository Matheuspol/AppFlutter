import 'package:flutter/material.dart';

import '../controllers/alimentos_controller.dart';
import '../models/alimento.dart';
import '../widgets/conteudo.dart';
import '../widgets/item_alimento.dart';
import 'tela_novo_alimento.dart';

class TelaAlimentos extends StatefulWidget {
  const TelaAlimentos({super.key});

  @override
  State<TelaAlimentos> createState() => _TelaAlimentosState();
}

class _TelaAlimentosState extends State<TelaAlimentos> {
  final _controller = AlimentosController();

  @override
  void initState() {
    super.initState();
    _controller.carregar();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _adicionar() async {
    final novo = await Navigator.push<Alimento>(
      context,
      MaterialPageRoute(builder: (context) => const TelaNovoAlimento()),
    );

    if (novo != null) _controller.adicionar(novo);
  }

  @override
  Widget build(BuildContext context) {
    // Redesenha a tela sempre que o controller avisa uma mudança
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) => Scaffold(
        appBar: AppBar(title: const Text('Meus alimentos')),
        body: Conteudo(child: _montarLista()),
        floatingActionButton: _controller.carregando
            ? null
            : FloatingActionButton(
                onPressed: _adicionar,
                child: const Icon(Icons.add),
              ),
      ),
    );
  }

  Widget _montarLista() {
    if (_controller.carregando) return const CircularProgressIndicator();

    final alimentos = _controller.alimentos;
    if (alimentos.isEmpty) return const Text('Nenhum alimento cadastrado.');

    return ListView.builder(
      // Espaço no final para o botão "+" não cobrir o último item
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 88),
      itemCount: alimentos.length,
      itemBuilder: (context, indice) {
        final alimento = alimentos[indice];

        return ItemAlimento(
          alimento: alimento,
          aoExcluir: () => _controller.remover(alimento),
        );
      },
    );
  }
}

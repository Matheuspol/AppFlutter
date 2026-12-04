import 'package:flutter/material.dart';

import '../models/alimento.dart';
import '../services/produto_service.dart';
import '../utils/datas.dart';
import '../widgets/conteudo.dart';
import 'tela_scanner.dart';

class TelaNovoAlimento extends StatefulWidget {
  const TelaNovoAlimento({super.key});

  @override
  State<TelaNovoAlimento> createState() => _TelaNovoAlimentoState();
}

class _TelaNovoAlimentoState extends State<TelaNovoAlimento> {
  final _formKey = GlobalKey<FormState>();
  final _nomeController = TextEditingController();
  final _produtoService = ProdutoService();
  DateTime _validade = DateTime.now();
  bool _buscando = false;

  @override
  void dispose() {
    _nomeController.dispose();
    super.dispose();
  }

  // Lê o código de barras e preenche o nome com a resposta da API
  Future<void> _escanear() async {
    final codigo = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (context) => const TelaScanner()),
    );
    if (codigo == null || !mounted) return;

    setState(() => _buscando = true);
    try {
      final nome = await _produtoService.buscarNome(codigo);
      if (!mounted) return;

      if (nome == null) {
        _avisar('Produto não encontrado. Digite o nome.');
      } else {
        _nomeController.text = nome;
      }
    } catch (_) {
      if (mounted) _avisar('Falha na consulta. Verifique a internet.');
    } finally {
      if (mounted) setState(() => _buscando = false);
    }
  }

  void _avisar(String mensagem) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensagem)),
    );
  }

  Future<void> _escolherData() async {
    final data = await showDatePicker(
      context: context,
      initialDate: _validade,
      firstDate: daquiA(-365),
      lastDate: daquiA(3650),
      helpText: 'Data de validade',
      cancelText: 'Cancelar',
    );

    if (data != null && mounted) {
      setState(() => _validade = data);
    }
  }

  void _salvar() {
    if (_formKey.currentState!.validate()) {
      Navigator.pop(context, Alimento(_nomeController.text.trim(), _validade));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Novo alimento')),
      body: Conteudo(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              OutlinedButton.icon(
                onPressed: _buscando ? null : _escanear,
                icon: const Icon(Icons.qr_code_scanner),
                label: Text(
                  _buscando ? 'Buscando produto...' : 'Ler código de barras',
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _nomeController,
                decoration: const InputDecoration(
                  labelText: 'Nome do alimento',
                ),
                validator: (valor) =>
                    valor!.trim().isEmpty ? 'Informe o nome do alimento' : null,
              ),
              const SizedBox(height: 20),
              OutlinedButton.icon(
                onPressed: _escolherData,
                icon: const Icon(Icons.calendar_today),
                label: Text('Validade: ${formatarData(_validade)}'),
              ),
              const SizedBox(height: 32),
              FilledButton(onPressed: _salvar, child: const Text('SALVAR')),
            ],
          ),
        ),
      ),
    );
  }
}

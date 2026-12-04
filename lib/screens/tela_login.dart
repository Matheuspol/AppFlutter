import 'package:flutter/material.dart';

import '../widgets/conteudo.dart';
import '../widgets/logo_geladeira.dart';
import 'tela_alimentos.dart';

class TelaLogin extends StatefulWidget {
  const TelaLogin({super.key});

  @override
  State<TelaLogin> createState() => _TelaLoginState();
}

class _TelaLoginState extends State<TelaLogin> {
  final _formKey = GlobalKey<FormState>();
  bool _senhaOculta = true;

  // Login de demonstração: só confere o formato dos campos
  void _entrar() {
    if (_formKey.currentState!.validate()) {
      // pushReplacement impede voltar para o login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const TelaAlimentos()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Conteudo(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const LogoGeladeira(),
                const SizedBox(height: 24),
                const Text(
                  'Vence Quando?',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 32),
                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'E-mail',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  validator: (valor) =>
                      valor!.contains('@') ? null : 'Insira um e-mail válido',
                ),
                const SizedBox(height: 20),
                TextFormField(
                  obscureText: _senhaOculta,
                  decoration: InputDecoration(
                    labelText: 'Senha',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _senhaOculta ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() => _senhaOculta = !_senhaOculta);
                      },
                    ),
                  ),
                  validator: (valor) => valor!.length >= 6
                      ? null
                      : 'A senha deve ter no mínimo 6 caracteres',
                ),
                const SizedBox(height: 32),
                FilledButton(onPressed: _entrar, child: const Text('ENTRAR')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

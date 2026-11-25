import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vence Quando?',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.blueAccent,
        inputDecorationTheme: InputDecorationTheme(
          border: const OutlineInputBorder(),
        ),
      ),
      home: const TelaLogin(),
    );
  }
}
 
class Alimento {
  Alimento(this.nome, this.validade);

  final String nome;
  final DateTime validade;

  // Quantos dias faltam para vencer (negativo já venceu)
  int get diasRestantes {
    final hoje = DateUtils.dateOnly(DateTime.now());
    return DateUtils.dateOnly(validade).difference(hoje).inDays;
  }

  Color get cor {
    if (diasRestantes < 0) return Colors.red;
    if (diasRestantes <= 3) return Colors.orange;
    return Colors.green;
  }

  IconData get icone {
    if (diasRestantes < 0) return Icons.error_outline;
    if (diasRestantes <= 3) return Icons.warning_amber_rounded;
    return Icons.check_circle_outline;
  }

  String get situacao {
    if (diasRestantes < 0) return 'Vencido';
    if (diasRestantes == 0) return 'Vence hoje';
    return 'Vence em $diasRestantes dia(s)';
  }
}

// Data de hoje somada a uma quantidade de dias
DateTime daquiA(int dias) => DateTime.now().add(Duration(days: dias));

String formatarData(DateTime data) => '${data.day}/${data.month}/${data.year}';

// ---------- Tela 1: Login ----------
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
      body: Center(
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
                    // Botão para mostrar ou esconder a senha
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

// ---------- Tela 2: Lista de alimentos ----------
class TelaAlimentos extends StatefulWidget {
  const TelaAlimentos({super.key});

  @override
  State<TelaAlimentos> createState() => _TelaAlimentosState();
}

class _TelaAlimentosState extends State<TelaAlimentos> {
  // Os dados ficam só em memória. Um exemplo de cada cor.
  final _alimentos = [
    Alimento('Iogurte', daquiA(-2)),
    Alimento('Leite', daquiA(2)),
    Alimento('Arroz', daquiA(30)),
  ];

  Future<void> _adicionar() async {
    // Abre o formulário e espera ele devolver o alimento criado
    final novo = await Navigator.push<Alimento>(
      context,
      MaterialPageRoute(builder: (context) => const TelaNovoAlimento()),
    );

    // Voltou sem salvar
    if (novo == null) return;

    setState(() {
      _alimentos.add(novo);
      // Quem vence primeiro fica no topo
      _alimentos.sort((a, b) => a.validade.compareTo(b.validade));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Meus alimentos')),
      body: ListView.builder(
        // Espaço no final para o botão "+" não cobrir o último item
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 88),
        itemCount: _alimentos.length,
        itemBuilder: (context, indice) {
          final alimento = _alimentos[indice];

          // Arrastar para a esquerda exclui o alimento
          return Dismissible(
            key: ObjectKey(alimento),
            direction: DismissDirection.endToStart,
            onDismissed: (_) {
              setState(() => _alimentos.remove(alimento));
            },
            // Fundo vermelho que aparece ao arrastar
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
                  backgroundColor: alimento.cor.withAlpha(30),
                  child: Icon(alimento.icone, color: alimento.cor),
                ),
                title: Text(alimento.nome),
                subtitle: Text(
                  '${alimento.situacao} - ${formatarData(alimento.validade)}',
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _adicionar,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// ---------- Tela 3: Novo alimento ----------
class TelaNovoAlimento extends StatefulWidget {
  const TelaNovoAlimento({super.key});

  @override
  State<TelaNovoAlimento> createState() => _TelaNovoAlimentoState();
}

class _TelaNovoAlimentoState extends State<TelaNovoAlimento> {
  final _formKey = GlobalKey<FormState>();
  final _nomeController = TextEditingController();
  DateTime _validade = DateTime.now();

  @override
  void dispose() {
    _nomeController.dispose();
    super.dispose();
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

    if (data != null) {
      setState(() => _validade = data);
    }
  }

  void _salvar() {
    if (_formKey.currentState!.validate()) {
      // Fecha a tela devolvendo o alimento para a lista
      Navigator.pop(context, Alimento(_nomeController.text, _validade));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Novo alimento')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            TextFormField(
              controller: _nomeController,
              decoration: const InputDecoration(labelText: 'Nome do alimento'),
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
    );
  }
}

// ---------- Logo ----------
// Geladeira feita com Containers. O Stack coloca o relógio por cima.
class LogoGeladeira extends StatelessWidget {
  const LogoGeladeira({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 80,
            height: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                colors: [Color(0xFF82B1FF), Color(0xFF2962FF)],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Puxador do congelador
                Container(
                  width: 6,
                  height: 20,
                  margin: const EdgeInsets.all(12),
                  color: Colors.white,
                ),
                // Divisão entre as portas
                const Divider(height: 3, thickness: 3, color: Colors.white),
                // Puxador da geladeira
                Container(
                  width: 6,
                  height: 36,
                  margin: const EdgeInsets.all(12),
                  color: Colors.white,
                ),
              ],
            ),
          ),
          const Positioned(
            right: -14,
            bottom: -8,
            child: CircleAvatar(
              backgroundColor: Colors.green,
              child: Icon(Icons.schedule, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

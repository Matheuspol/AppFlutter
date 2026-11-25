# Vence Quando?

App Flutter para controlar a validade dos alimentos.


Para entrar, use qualquer e-mail com `@` e uma senha com 6 caracteres ou mais.


## Cores

| Cor | Situação |
|---|---|
| Vermelho | Já venceu |
| Laranja | Vence entre hoje e daqui a 3 dias |
| Verde | Vence daqui a mais de 3 dias |


## Onde está cada conceito (em `lib/main.dart`)

| Conceito | Onde procurar |
|---|---|
| Validação de formulário | `validator` e `_formKey.currentState!.validate()` |
| Estilo único para todas as telas | `ThemeData`, na classe `MyApp` |
| Desenho da geladeira | `LogoGeladeira`, com `Stack` e `Container` |
| Troca de login para a lista | `Navigator.pushReplacement` em `_entrar` |
| Ir ao formulário e receber o resultado | `Navigator.push` em `_adicionar` e `Navigator.pop` em `_salvar` |
| Atualização da tela | `setState` |
| Lista | `ListView.builder`, em `TelaAlimentos` |
| Arrastar para excluir | `Dismissible` |
| Regra das cores e dos ícones | `diasRestantes`, `cor` e `icone`, na classe `Alimento` |


## Limitações

- Os dados ficam só em memória e se perdem ao fechar o app.
- O login é de demonstração e não confere usuário nem senha.
- Os nomes dos meses no calendário aparecem em inglês.
- App testado apenas pelo DartPad


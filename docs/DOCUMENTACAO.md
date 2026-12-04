# Documentação do Projeto

Universidade de Passo Fundo · Análise e Desenvolvimento de Sistemas · Desenvolvimento Mobile III

Aluno: _preencher_

## 1. Descrição da solução

**Nome do aplicativo:** Vence Quando?

**Problema:** alimentos vencem esquecidos na geladeira ou no armário, o que gera desperdício e gasto desnecessário.

**Público-alvo:** pessoas que fazem as compras e organizam os alimentos de casa, como famílias e estudantes que moram sozinhos ou em república.

**Principais funcionalidades:**

- Lista de alimentos ordenada pela validade, com cores e ícones de alerta.
- Cadastro com leitura do código de barras pela câmera.
- Busca automática do nome do produto.
- Exclusão ao arrastar o item.
- Dados mantidos no aparelho.

## 2. Requisitos funcionais

| Código | Requisito |
|---|---|
| RF01 | O usuário poderá entrar no app informando e-mail e senha (login de demonstração). |
| RF02 | O usuário poderá consultar os alimentos, ordenados pela data de validade. |
| RF03 | O usuário poderá cadastrar um alimento com nome e data de validade. |
| RF04 | O usuário poderá ler o código de barras para preencher o nome do produto. |
| RF05 | O usuário poderá excluir um alimento. |
| RF06 | O app indicará se cada alimento está vencido, perto de vencer ou em dia. |
| RF07 | O app manterá os alimentos salvos depois de fechado. |

## 3. Tecnologias utilizadas

| Item | Escolha |
|---|---|
| Framework | Flutter 3.50.1 (Dart 3.14) |
| Banco de dados | Local, com `shared_preferences` 2.5.6 (lista em JSON) |
| API externa | Open Food Facts (`/api/v2/product/{código}`), pública e sem chave |
| Requisições | `http` 1.6.0 |
| Recurso do dispositivo | Câmera, com `mobile_scanner` 7.5.0 |
| Serviços | GitHub Actions, para testar o app e gerar o APK |

## 4. Arquitetura da aplicação

### Organização dos diretórios

```
lib/
├── main.dart        Início do app e tema
├── models/          Dados e regras de um alimento
├── services/        Armazenamento local e consulta à API
├── controllers/     Estado da lista
├── screens/         Telas
├── widgets/         Componentes visuais reutilizáveis
└── utils/           Funções de data
test/                Testes automatizados
```

### Padrão arquitetural

MVC em camadas, com os serviços separados:

| Camada | Responsabilidade |
|---|---|
| Model (`Alimento`) | Representa o alimento e calcula sua situação |
| View (`screens` e `widgets`) | Mostra os dados e recebe as ações do usuário |
| Controller (`AlimentosController`) | Altera a lista, manda salvar e avisa a tela |
| Services | Acessam o armazenamento do aparelho e a API |

Fluxo de uma ação: **tela → controller → serviço**. Depois da mudança, o controller avisa a tela, que se redesenha. A consulta do produto é a exceção: a tela de cadastro chama o serviço diretamente, porque o resultado só preenche um campo do formulário.

### Gerenciamento de estado

- **`ChangeNotifier` e `ListenableBuilder`** para a lista de alimentos. O controller chama `notifyListeners()` e a tela da lista, que o observa, é redesenhada.
- **`setState`** para estados que pertencem a uma única tela, como mostrar a senha, a data escolhida e a busca em andamento.

Os dois recursos já fazem parte do Flutter e atendem ao tamanho do projeto sem bibliotecas adicionais.

## 5. Testes

Os testes automatizados, em `test/alimento_test.dart`, conferem a regra de vencimento e se os alimentos continuam salvos ao abrir o app novamente.

## 6. Referências

- Documentação do Flutter: https://docs.flutter.dev
- Open Food Facts (API): https://openfoodfacts.github.io/openfoodfacts-server/api/
- mobile_scanner: https://pub.dev/packages/mobile_scanner
- shared_preferences: https://pub.dev/packages/shared_preferences
- http: https://pub.dev/packages/http
- Uso de inteligência artificial: partes do código e desta documentação foram produzidas com o assistente Claude (Anthropic).

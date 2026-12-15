# 💰 Meu Bolso — Gerenciador Financeiro em Dart

**Trilha:** Desenvolvimento Mobile
**Desafio:** Desafio 3 — Meu Gerenciador Financeiro

**Integrantes:**
- Matheus Oliveira
- Carlos Augusto Olveira

**Vídeo de apresentação:** https://drive.google.com/file/d/1BDiMCRjYKnpGl6K0i4vP8wLAPhdIVmt_/view?usp=drivesdk

## Descrição

O Meu Bolso é um gerenciador financeiro que funciona no terminal. Com ele, o usuário registra receitas e despesas, consulta e filtra suas movimentações, remove registros e acompanha um resumo com o total de receitas, o total de despesas, o saldo e os gastos por categoria. Os dados ficam guardados em memória enquanto o programa está aberto.

## Funcionalidades

- Nome do sistema e mensagem de boas-vindas
- Menu interativo que continua em execução até o usuário escolher sair
- Cadastro de receitas e despesas com ID único, descrição, valor, tipo e categoria
- Listagem de todas as movimentações em formato de tabela
- Filtro por tipo (receita ou despesa) ou por categoria
- Remoção de movimentações pelo ID, com confirmação
- Resumo financeiro com carregamento assíncrono: receitas, despesas, saldo e gastos por categoria (com percentual)
- Valores exibidos em reais, com duas casas decimais (o saldo pode ser negativo)
- Validações: aceita apenas valores numéricos, positivos e finitos; não permite descrição ou categoria vazias; trata opções inválidas e IDs inexistentes sem encerrar o programa

## Conceitos de Dart utilizados

| Conceito | Onde está |
|---|---|
| Classe `Movimentacao` com atributos e construtor | `lib/models/movimentacao.dart` |
| Serviço com as regras financeiras | `lib/services/gerenciador_financeiro.dart` |
| `List` para armazenar as movimentações | `_movimentacoes`, no serviço |
| `Map` para agrupar as despesas por categoria | método `gastosPorCategoria()` |
| `Future`, `async`, `await` e `Future.delayed` | `carregarResumo()` e `mostrarResumo()` |
| `try/catch` e exceções personalizadas | `lib/exceptions/excecoes.dart` e `bin/meu_gerenciador.dart` |
| Leitura do teclado com `stdin.readLineSync()` | `lib/utils/entrada.dart` |

## Estrutura do projeto

```
meu_gerenciador/
├── bin/
│   └── meu_gerenciador.dart        # menu e telas (função main)
├── lib/
│   ├── exceptions/excecoes.dart    # erros personalizados
│   ├── models/
│   │   ├── movimentacao.dart       # classe Movimentacao
│   │   └── resumo_financeiro.dart  # classe do resumo
│   ├── services/
│   │   └── gerenciador_financeiro.dart  # regras e cálculos
│   └── utils/
│       ├── entrada.dart            # leitura e validação do teclado
│       └── formatacao.dart         # formatação em reais
└── pubspec.yaml
```

## Como executar

Pré-requisito: ter o [Dart SDK](https://dart.dev/get-dart) instalado (versão 3.0 ou superior).

```bash
git clone https://github.com/omatholi/meu_gerenciador.git
cd meu_gerenciador
dart pub get
dart run
```

## Uso de Inteligência Artificial

Usamos o Claude como apoio durante o desenvolvimento, para tirar dúvidas, entender os conceitos e corrigir erros, seguindo um passo a passo. Adaptamos o nome do sistema e as mensagens do menu e construímos o projeto em etapas. Para verificar, rodamos `dart analyze` e testamos o programa várias vezes no terminal, inclusive com entradas erradas.
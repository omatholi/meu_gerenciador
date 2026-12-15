import 'dart:io';

import 'package:meu_gerenciador/models/movimentacao.dart';
import 'package:meu_gerenciador/services/gerenciador_financeiro.dart';

void main() {
  final gerenciador = GerenciadorFinanceiro();

  print('=================================');
  print('        💰 MEU BOLSO 💰');
  print('=================================');
  print('Bem-vindo ao seu gerenciador financeiro!');

  var executando = true;

  while (executando) {
    print('');
    print('------------ MENU ------------');
    print('1 - Cadastrar receita');
    print('2 - Cadastrar despesa');
    print('3 - Listar movimentações');
    print('4 - Filtrar movimentações');
    print('5 - Remover movimentação');
    print('6 - Resumo financeiro');
    print('0 - Sair');

    stdout.write('Escolha uma opção: ');
    final opcao = stdin.readLineSync();

    switch (opcao) {
      case '1':
        cadastrar(gerenciador, TipoMovimentacao.receita);
      case '2':
        cadastrar(gerenciador, TipoMovimentacao.despesa);
      case '3':
        // Temporário: só para conferir se o cadastro está funcionando.
        print('Movimentações cadastradas: ${gerenciador.movimentacoes.length}');
      case '4':
        print('Filtrar (em construção)');
      case '5':
        print('Remover (em construção)');
      case '6':
        print('Resumo (em construção)');
      case '0':
        executando = false;
      default:
        print('⚠ Opção inválida! Digite um número de 0 a 6.');
    }
  }

  print('Até logo! 👋');
}

/// Pergunta os dados e cadastra uma receita ou despesa.
void cadastrar(GerenciadorFinanceiro gerenciador, TipoMovimentacao tipo) {
  final nomeTipo = tipo == TipoMovimentacao.receita ? 'receita' : 'despesa';
  print('--- Nova $nomeTipo ---');

  stdout.write('Descrição: ');
  final descricao = stdin.readLineSync() ?? '';

  stdout.write('Valor: ');
  final textoValor = (stdin.readLineSync() ?? '').replaceAll(',', '.');
  final valor = double.parse(textoValor);

  stdout.write('Categoria: ');
  final categoria = stdin.readLineSync() ?? '';

  final nova = gerenciador.adicionar(
    descricao: descricao,
    valor: valor,
    tipo: tipo,
    categoria: categoria,
  );

  print('✅ ${nova.tipoTexto} cadastrada com o ID ${nova.id}!');
}
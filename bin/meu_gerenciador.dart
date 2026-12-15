import 'package:meu_gerenciador/exceptions/excecoes.dart';
import 'package:meu_gerenciador/models/movimentacao.dart';
import 'package:meu_gerenciador/services/gerenciador_financeiro.dart';
import 'package:meu_gerenciador/utils/entrada.dart';
import 'package:meu_gerenciador/utils/formatacao.dart';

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

    final opcao = lerTexto('Escolha uma opção: ');

    try {
      switch (opcao) {
        case '1':
          cadastrar(gerenciador, TipoMovimentacao.receita);
        case '2':
          cadastrar(gerenciador, TipoMovimentacao.despesa);
        case '3':
          listar(gerenciador.movimentacoes);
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
    } on EntradaInvalidaException catch (erro) {
      // Erros de validação que nós mesmos lançamos.
      print('⚠ $erro');
    } catch (erro) {
      // Qualquer outro erro: avisa, mas não fecha o programa.
      print('⚠ Ocorreu um erro inesperado: $erro');
    }
  }

  print('Até logo! 👋');
}

/// Pergunta os dados e cadastra uma receita ou despesa.
void cadastrar(GerenciadorFinanceiro gerenciador, TipoMovimentacao tipo) {
  final nomeTipo = tipo == TipoMovimentacao.receita ? 'receita' : 'despesa';
  print('--- Nova $nomeTipo ---');

  final descricao = lerTextoObrigatorio('Descrição: ', 'A descrição');
  final valor = lerValor('Valor (R\$): ');
  final categoria = lerTextoObrigatorio('Categoria: ', 'A categoria');

  final nova = gerenciador.adicionar(
    descricao: descricao,
    valor: valor,
    tipo: tipo,
    categoria: categoria,
  );

  print('✅ ${nova.tipoTexto} cadastrada com o ID ${nova.id}: '
      '${nova.descricao} - ${formatarReais(nova.valor)}');
}

/// Mostra uma lista de movimentações em forma de tabela.
void listar(List<Movimentacao> lista) {
  if (lista.isEmpty) {
    print('Nenhuma movimentação encontrada.');
    return;
  }

  print('');
  print('${'ID'.padRight(4)}'
      '${'Tipo'.padRight(10)}'
      '${'Descrição'.padRight(22)}'
      '${'Categoria'.padRight(15)}'
      '${'Valor'.padLeft(16)}');
  print('-' * 67);

  for (final m in lista) {
    final sinal = m.ehReceita ? '+' : '-';
    print('${m.id.toString().padRight(4)}'
        '${m.tipoTexto.padRight(10)}'
        '${cortar(m.descricao, 20).padRight(22)}'
        '${cortar(m.categoria, 13).padRight(15)}'
        '${'$sinal ${formatarReais(m.valor)}'.padLeft(16)}');
  }

  print('-' * 67);
  print('Total: ${lista.length} movimentação(ões)');
}
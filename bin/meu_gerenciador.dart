import 'package:meu_gerenciador/exceptions/excecoes.dart';
import 'package:meu_gerenciador/models/movimentacao.dart';
import 'package:meu_gerenciador/services/gerenciador_financeiro.dart';
import 'package:meu_gerenciador/utils/entrada.dart';
import 'package:meu_gerenciador/utils/formatacao.dart';

Future<void> main() async {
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
          filtrar(gerenciador);
        case '5':
          remover(gerenciador);
        case '6':
          await mostrarResumo(gerenciador);
        case '0':
          executando = false;
        default:
          print('⚠ Opção inválida! Digite um número de 0 a 6.');
      }
    } on EntradaInvalidaException catch (erro) {
      // Erros de validação que nós mesmos lançamos.
      print('⚠ $erro');
    } on MovimentacaoNaoEncontradaException catch (erro) {
      // ID que não existe.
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

/// Filtra as movimentações por tipo ou por categoria.
void filtrar(GerenciadorFinanceiro gerenciador) {
  if (gerenciador.estaVazio) {
    print('Nenhuma movimentação cadastrada ainda.');
    return;
  }

  print('--- Filtrar por ---');
  print('1 - Tipo (receita ou despesa)');
  print('2 - Categoria');
  final escolha = lerTexto('Escolha: ');

  if (escolha == '1') {
    print('1 - Receitas');
    print('2 - Despesas');
    final tipo = lerTexto('Escolha o tipo: ');

    if (tipo == '1') {
      listar(gerenciador.filtrarPorTipo(TipoMovimentacao.receita));
    } else if (tipo == '2') {
      listar(gerenciador.filtrarPorTipo(TipoMovimentacao.despesa));
    } else {
      throw EntradaInvalidaException('Tipo inválido. Digite 1 ou 2.');
    }
  } else if (escolha == '2') {
    final categorias = gerenciador.categoriasCadastradas();

    print('Categorias cadastradas:');
    for (var i = 0; i < categorias.length; i++) {
      print('  ${i + 1} - ${categorias[i]}');
    }

    final numero = lerInteiro('Escolha a categoria: ');
    if (numero == null || numero < 1 || numero > categorias.length) {
      throw EntradaInvalidaException('Categoria inválida.');
    }

    listar(gerenciador.filtrarPorCategoria(categorias[numero - 1]));
  } else {
    throw EntradaInvalidaException('Opção de filtro inválida.');
  }
}

/// Mostra a lista, pede um ID e remove depois de confirmar.
void remover(GerenciadorFinanceiro gerenciador) {
  if (gerenciador.estaVazio) {
    print('Nenhuma movimentação para remover.');
    return;
  }

  listar(gerenciador.movimentacoes);

  final id = lerInteiro('Digite o ID da movimentação que deseja remover: ');
  if (id == null) {
    throw EntradaInvalidaException('O ID precisa ser um número inteiro.');
  }

  // Confere antes de pedir confirmação, para não perguntar à toa.
  if (!gerenciador.existe(id)) {
    throw MovimentacaoNaoEncontradaException(id);
  }

  if (!confirmar('Tem certeza que deseja remover o ID $id?')) {
    print('Remoção cancelada.');
    return;
  }

  final removida = gerenciador.remover(id);
  print('🗑 Removida: ${removida.descricao} (${formatarReais(removida.valor)})');
  print('Novo saldo: ${formatarReais(gerenciador.saldo)}');
}

/// Carrega o resumo de forma assíncrona e mostra na tela.
Future<void> mostrarResumo(GerenciadorFinanceiro gerenciador) async {
  print('⏳ Carregando resumo financeiro...');

  final resumo = await gerenciador.carregarResumo();

  print('');
  print('========== 📊 RESUMO FINANCEIRO ==========');
  print('Total de receitas: ${formatarReais(resumo.totalReceitas)}');
  print('Total de despesas: ${formatarReais(resumo.totalDespesas)}');
  print('Saldo:             ${formatarReais(resumo.saldo)}');
  if (resumo.saldo < 0) {
    print('⚠ Atenção: seu saldo está negativo!');
  }

  print('------------------------------------------');
  print('Gastos por categoria:');

  if (resumo.gastosPorCategoria.isEmpty) {
    print('  Nenhuma despesa cadastrada.');
    return;
  }

  // Percorre o Map: cada entrada tem uma chave (categoria) e um valor (total).
  resumo.gastosPorCategoria.forEach((categoria, total) {
    final percentual = total / resumo.totalDespesas * 100;
    final barra = '█' * (percentual / 5).round();
    print('  ${cortar(categoria, 13).padRight(15)}'
        '${formatarReais(total).padLeft(14)}'
        '  ${percentual.toStringAsFixed(1).padLeft(5)}% $barra');
  });
}
import 'dart:io';

import 'package:meu_gerenciador/models/movimentacao.dart';
import 'package:meu_gerenciador/services/gerenciador_financeiro.dart';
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

    stdout.write('Escolha uma opção: ');
    final opcao = stdin.readLineSync();

    switch (opcao) {
      case '1':
        cadastrar(gerenciador, TipoMovimentacao.receita);
      case '2':
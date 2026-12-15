import 'dart:io';

void main() {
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
        print('Cadastrar receita (em construção)');
      case '2':
        print('Cadastrar despesa (em construção)');
      case '3':
        print('Listar (em construção)');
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

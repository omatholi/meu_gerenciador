import 'dart:io';

/// Mostra uma pergunta e lê o que a pessoa digitou.
String lerTexto(String pergunta) {
  stdout.write(pergunta);
  final entrada = stdin.readLineSync();

  // Acontece se a pessoa apertar Ctrl+Z (Windows) ou Ctrl+D (Linux/Mac).
  if (entrada == null) {
    print('\nEntrada encerrada. Até logo!');
    exit(0);
  }

  return entrada.trim();
}

/// Pergunta de novo até a pessoa digitar algo que não esteja vazio.
String lerTextoObrigatorio(String pergunta, String nomeCampo) {
  while (true) {
    final texto = lerTexto(pergunta);
    if (texto.isNotEmpty) {
      return texto;
    }
    print('  ⚠ $nomeCampo não pode ficar em branco. Tente novamente.');
  }
}

/// Pergunta de novo até a pessoa digitar um valor válido.
/// Aceita "150.90" ou "150,90".
double lerValor(String pergunta) {
  while (true) {
    final texto = lerTexto(pergunta).replaceAll(',', '.');

    try {
      final valor = double.parse(texto);

      if (valor.isNaN || valor.isInfinite) {
        print('  ⚠ Digite um número de verdade.');
        continue;
      }
      if (valor > 1000000000) {
        print('  ⚠ Valor muito alto.');
        continue;
      }

      // Arredonda para centavos (ex.: 10.999 vira 11.00).
      final arredondado = (valor * 100).round() / 100;

      if (arredondado <= 0) {
        print('  ⚠ O valor precisa ser maior que zero.');
        continue;
      }

      return arredondado;
    } on FormatException {
      print('  ⚠ Digite apenas números (ex.: 150,90), sem "R\$" e sem ponto de milhar.');
    }
  }
}

/// Lê um número inteiro. Devolve null se a pessoa não digitar um número.
int? lerInteiro(String pergunta) {
  return int.tryParse(lerTexto(pergunta));
}

/// Pergunta de sim ou não. Só "s" ou "sim" contam como sim.
bool confirmar(String pergunta) {
  final resposta = lerTexto('$pergunta (s/n): ').toLowerCase();
  return resposta == 's' || resposta == 'sim';
}
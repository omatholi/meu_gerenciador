/// Formata um número como moeda brasileira.
/// Exemplo: 1234.5 vira "R$ 1.234,50" e -20 vira "-R$ 20,00".
String formatarReais(double valor) {
  final fixo = valor.abs().toStringAsFixed(2); // ex.: "1234.50"
  final negativo = valor < 0 && fixo != '0.00';

  final partes = fixo.split('.');
  final inteiro = partes[0];   // "1234"
  final centavos = partes[1];  // "50"

  // Coloca um ponto a cada 3 dígitos (separador de milhar).
  final buffer = StringBuffer();
  for (var i = 0; i < inteiro.length; i++) {
    if (i > 0 && (inteiro.length - i) % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(inteiro[i]);
  }

  final sinal = negativo ? '-' : '';
  return '${sinal}R\$ $buffer,$centavos';
}

/// Corta textos muito longos para não desalinhar a tabela.
String cortar(String texto, int tamanho) {
  if (texto.length <= tamanho) return texto;
  return '${texto.substring(0, tamanho - 3)}...';
}
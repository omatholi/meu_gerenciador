/// Erro lançado quando algum dado é inválido
/// (descrição vazia, valor negativo, etc.).
class EntradaInvalidaException implements Exception {
  final String mensagem;

  EntradaInvalidaException(this.mensagem);

  @override
  String toString() => mensagem;
}
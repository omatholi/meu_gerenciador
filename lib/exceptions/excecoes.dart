/// Erro lançado quando algum dado é inválido
/// (descrição vazia, valor negativo, etc.).
class EntradaInvalidaException implements Exception {
  final String mensagem;

  EntradaInvalidaException(this.mensagem);

  @override
  String toString() => mensagem;
}

/// Erro lançado quando o usuário informa um ID que não existe.
class MovimentacaoNaoEncontradaException implements Exception {
  final int id;

  MovimentacaoNaoEncontradaException(this.id);

  @override
  String toString() => 'Nenhuma movimentação encontrada com o ID $id.';
}
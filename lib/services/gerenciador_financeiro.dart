import '../exceptions/excecoes.dart';
import '../models/movimentacao.dart';

/// Serviço com as regras financeiras do sistema.
class GerenciadorFinanceiro {
  // A List que guarda todas as movimentações em memória.
  final List<Movimentacao> _movimentacoes = [];

  // Controla o próximo ID, para cada movimentação ter um número único.
  int _proximoId = 1;

  /// Devolve uma cópia que não pode ser alterada por fora.
  List<Movimentacao> get movimentacoes => List.unmodifiable(_movimentacoes);

  /// Valida os dados, cria uma nova movimentação e guarda na lista.
  Movimentacao adicionar({
    required String descricao,
    required double valor,
    required TipoMovimentacao tipo,
    required String categoria,
  }) {
    final descricaoLimpa = descricao.trim();
    final categoriaLimpa = categoria.trim();

    if (descricaoLimpa.isEmpty) {
      throw EntradaInvalidaException('A descrição não pode ficar vazia.');
    }
    if (categoriaLimpa.isEmpty) {
      throw EntradaInvalidaException('A categoria não pode ficar vazia.');
    }
    if (valor.isNaN || valor.isInfinite || valor <= 0) {
      throw EntradaInvalidaException(
          'O valor deve ser um número positivo e finito.');
    }

    final nova = Movimentacao(
      id: _proximoId,
      descricao: descricaoLimpa,
      valor: valor,
      tipo: tipo,
      categoria: categoriaLimpa,
    );
    _proximoId++;
    _movimentacoes.add(nova);
    return nova;
  }
}
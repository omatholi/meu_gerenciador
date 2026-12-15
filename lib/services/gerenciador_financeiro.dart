import '../models/movimentacao.dart';

/// Serviço com as regras financeiras do sistema.
class GerenciadorFinanceiro {
  // A List que guarda todas as movimentações em memória.
  final List<Movimentacao> _movimentacoes = [];

  // Controla o próximo ID, para cada movimentação ter um número único.
  int _proximoId = 1;

  /// Devolve uma cópia que não pode ser alterada por fora.
  List<Movimentacao> get movimentacoes => List.unmodifiable(_movimentacoes);

  /// Cria uma nova movimentação e guarda na lista.
  Movimentacao adicionar({
    required String descricao,
    required double valor,
    required TipoMovimentacao tipo,
    required String categoria,
  }) {
    final nova = Movimentacao(
      id: _proximoId,
      descricao: descricao,
      valor: valor,
      tipo: tipo,
      categoria: categoria,
    );
    _proximoId++;
    _movimentacoes.add(nova);
    return nova;
  }
}
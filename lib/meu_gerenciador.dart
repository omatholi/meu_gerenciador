/// Os dois tipos de movimentação possíveis.
enum TipoMovimentacao {
  receita,
  despesa,
}

/// Representa uma receita ou despesa registrada pelo usuário.
class Movimentacao {
  final int id;
  final String descricao;
  final double valor;
  final TipoMovimentacao tipo;
  final String categoria;

  Movimentacao({
    required this.id,
    required this.descricao,
    required this.valor,
    required this.tipo,
    required this.categoria,
  });

  bool get ehReceita => tipo == TipoMovimentacao.receita;
  bool get ehDespesa => tipo == TipoMovimentacao.despesa;

  String get tipoTexto => ehReceita ? 'Receita' : 'Despesa';
}
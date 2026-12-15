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

  bool get estaVazio => _movimentacoes.isEmpty;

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
      categoria: _padronizarCategoria(categoriaLimpa),
    );
    _proximoId++;
    _movimentacoes.add(nova);
    return nova;
  }

  /// Se já existe "Lazer" e a pessoa digitar "lazer",
  /// reaproveita "Lazer" para não criar duas categorias iguais.
  String _padronizarCategoria(String categoria) {
    for (final m in _movimentacoes) {
      if (m.categoria.toLowerCase() == categoria.toLowerCase()) {
        return m.categoria;
      }
    }
    return categoria;
  }

  /// Devolve só as movimentações do tipo escolhido.
  List<Movimentacao> filtrarPorTipo(TipoMovimentacao tipo) {
    return _movimentacoes.where((m) => m.tipo == tipo).toList();
  }

  /// Devolve só as movimentações da categoria escolhida.
  List<Movimentacao> filtrarPorCategoria(String categoria) {
    final procurada = categoria.trim().toLowerCase();
    return _movimentacoes
        .where((m) => m.categoria.toLowerCase() == procurada)
        .toList();
  }

  /// Lista das categorias já usadas, sem repetição e em ordem alfabética.
  List<String> categoriasCadastradas() {
    final categorias = _movimentacoes.map((m) => m.categoria).toSet().toList();
    categorias.sort();
    return categorias;
  }

  /// Diz se existe uma movimentação com esse ID.
  bool existe(int id) => _movimentacoes.any((m) => m.id == id);

  /// Remove pelo ID e devolve a movimentação removida.
  /// Lança exceção se o ID não existir.
  Movimentacao remover(int id) {
    final posicao = _movimentacoes.indexWhere((m) => m.id == id);
    if (posicao == -1) {
      throw MovimentacaoNaoEncontradaException(id);
    }
    return _movimentacoes.removeAt(posicao);
  }
}
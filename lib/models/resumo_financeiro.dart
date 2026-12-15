/// Guarda os números calculados para o resumo financeiro.
class ResumoFinanceiro {
  final double totalReceitas;
  final double totalDespesas;
  final Map<String, double> gastosPorCategoria;

  ResumoFinanceiro({
    required this.totalReceitas,
    required this.totalDespesas,
    required this.gastosPorCategoria,
  });

  /// O saldo pode ser negativo quando as despesas passam das receitas.
  double get saldo => totalReceitas - totalDespesas;
}
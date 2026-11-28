import 'package:carteira_core/carteira_core.dart';
import 'package:flutter/material.dart';

import 'novo_lancamento_coordinator.dart';
import 'novo_lancamento_view.dart';
import 'novo_lancamento_view_model.dart';

/// Single Factory instantiation entry point for Novo Lançamento Scene.
abstract final class NovoLancamentoFactory {
  static Widget create({
    TransactionRepository? transactionRepository,
    NovoLancamentoCoordinator? coordinator,
  }) {
    final repository = transactionRepository ?? InMemoryTransactionRepository();
    final coord = coordinator ?? const NovoLancamentoCoordinator();
    final viewModel = NovoLancamentoViewModel(transactionRepository: repository);

    return NovoLancamentoView(
      viewModel: viewModel,
      coordinator: coord,
    );
  }
}

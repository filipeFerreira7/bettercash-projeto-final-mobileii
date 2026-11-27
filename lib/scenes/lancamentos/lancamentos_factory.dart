import 'package:carteira_core/carteira_core.dart';
import 'package:flutter/material.dart';

import 'lancamentos_coordinator.dart';
import 'lancamentos_view.dart';
import 'lancamentos_view_model.dart';

/// Single Factory instantiation entry point for Lançamentos Scene.
abstract final class LancamentosFactory {
  static Widget create({
    TransactionRepository? transactionRepository,
    LancamentosCoordinator? coordinator,
    ValueChanged<int>? onNavigateTab,
  }) {
    final repository = transactionRepository ?? InMemoryTransactionRepository();
    final coord = coordinator ?? LancamentosCoordinator(onNavigateTab: onNavigateTab);
    final viewModel = LancamentosViewModel(transactionRepository: repository);

    return LancamentosView(
      viewModel: viewModel,
      coordinator: coord,
    );
  }
}

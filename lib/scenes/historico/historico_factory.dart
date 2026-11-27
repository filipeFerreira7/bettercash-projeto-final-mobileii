import 'package:carteira_core/carteira_core.dart';
import 'package:flutter/material.dart';

import 'historico_coordinator.dart';
import 'historico_view.dart';
import 'historico_view_model.dart';

/// Single Factory instantiation entry point for Histórico Scene.
abstract final class HistoricoFactory {
  static Widget create({
    TransactionRepository? transactionRepository,
    HistoricoCoordinator? coordinator,
    ValueChanged<int>? onNavigateTab,
  }) {
    final repository = transactionRepository ?? InMemoryTransactionRepository();
    final coord = coordinator ?? HistoricoCoordinator(onNavigateTab: onNavigateTab);
    final viewModel = HistoricoViewModel(transactionRepository: repository);

    return HistoricoView(
      viewModel: viewModel,
      coordinator: coord,
    );
  }
}

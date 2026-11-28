import 'package:carteira_core/carteira_core.dart';
import 'package:flutter/material.dart';

import '../novo_lancamento/novo_lancamento_factory.dart';

/// Coordinator handling navigation flow and route transitions for Home Scene.
class HomeCoordinator {
  const HomeCoordinator({
    this.onNavigateTab,
  });

  final ValueChanged<int>? onNavigateTab;

  /// Triggers new transaction creation flow screen/modal.
  void onAddTransaction(BuildContext context, {TransactionRepository? repository}) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => NovoLancamentoFactory.create(
        transactionRepository: repository,
      ),
    );
  }

  /// Triggers options menu action.
  void onOpenOptions(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Abrir Opções da Carteira'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  /// Coordinates navigation when switching tabs.
  void onTabSelected(BuildContext context, int index) {
    if (onNavigateTab != null) {
      onNavigateTab!(index);
    }
  }
}

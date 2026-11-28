import 'package:carteira_core/carteira_core.dart';
import 'package:flutter/material.dart';

import '../../components/transaction_detail_dialog.dart';
import '../novo_lancamento/novo_lancamento_factory.dart';

/// Coordinator handling navigation flow and route transitions for Lançamentos Scene.
class LancamentosCoordinator {
  const LancamentosCoordinator({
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

  /// Triggers options action.
  void onOpenOptions(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opções de Lançamentos'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  /// Triggers filters modal.
  void onOpenFilters(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Filtros Avançados'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  /// Navigates to transaction detail view/dialog fetching data from Mock API on tile tap.
  void onTransactionTap(
    BuildContext context, {
    required Transaction transaction,
    required TransactionRepository repository,
  }) {
    TransactionDetailDialog.show(
      context,
      transactionId: transaction.id,
      repository: repository,
    );
  }

  /// Coordinates navigation when switching tabs.
  void onTabSelected(BuildContext context, int index) {
    if (onNavigateTab != null) {
      onNavigateTab!(index);
    }
  }
}

import 'package:flutter/material.dart';

/// Coordinator handling navigation and dismissal for Novo Lançamento Scene.
class NovoLancamentoCoordinator {
  const NovoLancamentoCoordinator();

  /// Cancels or closes the modal/screen.
  void onCancel(BuildContext context) {
    Navigator.of(context).maybePop();
  }

  /// Triggers on successful save and closes screen with feedback.
  void onSaveSuccess(BuildContext context) {
    if (context.mounted) {
      Navigator.of(context).maybePop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Lançamento salvo com sucesso! (API Mock atualizada)'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  /// Shows repeat rule options snackbar or modal.
  void onOpenRepeatOptions(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Configuração de Repetição'),
        duration: Duration(seconds: 1),
      ),
    );
  }
}

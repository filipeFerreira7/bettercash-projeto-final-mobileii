import 'package:carteira_core/carteira_core.dart';
import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';

/// Modal dialog fetching and displaying complete transaction details from the Mock API.
class TransactionDetailDialog extends StatefulWidget {
  const TransactionDetailDialog({
    required this.transactionId,
    required this.repository,
    super.key,
  });

  final String transactionId;
  final TransactionRepository repository;

  static Future<void> show(
    BuildContext context, {
    required String transactionId,
    required TransactionRepository repository,
  }) {
    return showDialog<void>(
      context: context,
      builder: (context) => TransactionDetailDialog(
        transactionId: transactionId,
        repository: repository,
      ),
    );
  }

  @override
  State<TransactionDetailDialog> createState() => _TransactionDetailDialogState();
}

class _TransactionDetailDialogState extends State<TransactionDetailDialog> {
  bool _isLoading = true;
  String? _errorMessage;
  Transaction? _transaction;

  @override
  void initState() {
    super.initState();
    _fetchDetails();
  }

  Future<void> _fetchDetails() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final result = await widget.repository.getById(widget.transactionId);

    if (mounted) {
      result.when(
        ok: (tx) {
          setState(() {
            _transaction = tx;
            _isLoading = false;
          });
        },
        failure: (error) {
          setState(() {
            _errorMessage = error.message;
            _isLoading = false;
          });
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final semantic = context.semanticColors;

    return Dialog(
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.lgAll),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.xl),
        constraints: const BoxConstraints(maxWidth: 420),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header with title and close icon
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Detalhes da Transação',
                  style: AppTypography.titleLarge.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const Divider(),
            const Gap.sm(),

            if (_isLoading)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.xxl),
                child: StateView.loading(message: 'Buscando dados na API Mock...'),
              )
            else if (_errorMessage != null)
              StateView.error(
                message: _errorMessage!,
                onRetry: _fetchDetails,
              )
            else if (_transaction != null)
              _buildDetailsBody(context, _transaction!, theme, semantic),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailsBody(
    BuildContext context,
    Transaction tx,
    ThemeData theme,
    AppSemanticColors semantic,
  ) {
    final tone = switch (tx.type) {
      TransactionType.income => MoneyTone.income,
      TransactionType.expense => MoneyTone.expense,
      TransactionType.transfer => MoneyTone.neutral,
    };

    final typeLabel = switch (tx.type) {
      TransactionType.income => 'Entrada',
      TransactionType.expense => 'Saída',
      TransactionType.transfer => 'Transferência',
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Main Value Header
        Center(
          child: Column(
            children: [
              MoneyText(
                MoneyFormatter.format(tx.amount),
                tone: tone,
                size: MoneySize.display,
                signed: tx.type != TransactionType.transfer,
              ),
              const Gap.xxs(),
              Text(
                tx.description,
                style: AppTypography.titleMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const Gap.lg(),

        // Metadata Fields
        _DetailRow(label: 'ID da Transação', value: tx.id),
        _DetailRow(label: 'Tipo', value: typeLabel),
        _DetailRow(label: 'Data', value: AppDateFormat.formatFull(tx.date)),
        _DetailRow(label: 'Categoria', value: tx.category ?? 'Geral'),
        _DetailRow(label: 'Conta de Origem', value: tx.account),
        if (tx is Transfer)
          _DetailRow(label: 'Conta de Destino', value: tx.toAccount),
        if (tx.note != null && tx.note!.isNotEmpty)
          _DetailRow(label: 'Observações', value: tx.note!),

        const Gap.xl(),

        // Actions
        AppButton.secondary(
          label: 'Fechar',
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = context.semanticColors.muted;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTypography.bodySmall.copyWith(color: muted),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: AppTypography.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

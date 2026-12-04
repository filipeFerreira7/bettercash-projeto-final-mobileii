import 'package:carteira_core/carteira_core.dart';
import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'novo_lancamento_coordinator.dart';
import 'novo_lancamento_view_model.dart';

/// Pure UI View Widget for the Novo Lançamento Scene constructed with MVVM + Design System.
class NovoLancamentoView extends StatefulWidget {
  const NovoLancamentoView({
    required this.viewModel,
    required this.coordinator,
    super.key,
  });

  final NovoLancamentoViewModel viewModel;
  final NovoLancamentoCoordinator coordinator;

  @override
  State<NovoLancamentoView> createState() => _NovoLancamentoViewState();
}

class _NovoLancamentoViewState extends State<NovoLancamentoView> {
  late final TextEditingController _amountController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    final vm = widget.viewModel;
    _amountController = TextEditingController(text: vm.amount.toStringAsFixed(2).replaceAll('.', ','));
    _descriptionController = TextEditingController(text: vm.description);
    _noteController = TextEditingController(text: vm.note);
  }

  @override
  void dispose() {
    _amountController.dispose();
    _descriptionController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        final vm = widget.viewModel;
        final theme = Theme.of(context);
        final semantic = context.semanticColors;

        final amountColor = switch (vm.selectedType) {
          TransactionType.expense => semantic.expense,
          TransactionType.income => semantic.income,
          TransactionType.transfer => theme.colorScheme.onSurface,
        };

        return AppScaffold(
          showAppBar: false,
          padded: false,
          body: Column(
            children: [
              // Header Return: <- Novo lançamento X
              HeaderReturn(
                title: 'Novo lançamento',
                onBack: () => widget.coordinator.onCancel(context),
                onClose: () => widget.coordinator.onCancel(context),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
                  children: [
                    const Gap.sm(),

                    // Segmented Control: Despesa, Receita, Transf.
                    AppSegmentedControl<String>(
                      options: const ['Despesa', 'Receita', 'Transf.'],
                      selected: vm.selectedSegment,
                      onSelected: vm.selectSegment,
                    ),
                    const Gap.lg(),

                    // Amount Input Section: Quanto foi?
                    Text(
                      'Quanto foi?',
                      style: AppTypography.bodySmall.copyWith(color: semantic.muted),
                    ),
                    const Gap.xxs(),
                    Row(
                      children: [
                        Text(
                          'R\$ ',
                          style: AppTypography.displayLarge.copyWith(
                            fontWeight: FontWeight.bold,
                            color: amountColor,
                          ),
                        ),
                        Expanded(
                          child: TextField(
                            controller: _amountController,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(RegExp(r'^\d*[\,\.]?\d{0,2}')),
                            ],
                            style: AppTypography.displayLarge.copyWith(
                              fontWeight: FontWeight.bold,
                              color: amountColor,
                            ),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              contentPadding: EdgeInsets.zero,
                              fillColor: Colors.transparent,
                              filled: false,
                            ),
                            onChanged: (val) {
                              final parsed = double.tryParse(val.replaceAll(',', '.')) ?? 0.0;
                              vm.setAmount(parsed);
                            },
                          ),
                        ),
                      ],
                    ),
                    const Gap.md(),

                    // Description Field
                    Text(
                      'Descrição',
                      style: AppTypography.bodySmall.copyWith(color: semantic.muted),
                    ),
                    const Gap.xxs(),
                    AppTextField(
                      label: '',
                      hint: 'Mercado Pão de Açúcar',
                      controller: _descriptionController,
                      onChanged: vm.setDescription,
                    ),
                    const Gap.md(),

                    // Category Selector
                    Text(
                      'Categoria',
                      style: AppTypography.bodySmall.copyWith(color: semantic.muted),
                    ),
                    const Gap.xxs(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        borderRadius: AppRadius.mdAll,
                        border: Border.all(color: theme.colorScheme.outline),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: vm.category,
                          isExpanded: true,
                          items: vm.categories.map((cat) {
                            return DropdownMenuItem(
                              value: cat,
                              child: Text(cat, style: AppTypography.bodyMedium),
                            );
                          }).toList(),
                          onChanged: (val) {
                            if (val != null) vm.setCategory(val);
                          },
                        ),
                      ),
                    ),
                    const Gap.md(),

                    // Date & Account Row
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Data',
                                style: AppTypography.bodySmall.copyWith(color: semantic.muted),
                              ),
                              const Gap.xxs(),
                              GestureDetector(
                                onTap: () async {
                                  final picked = await showDatePicker(
                                    context: context,
                                    initialDate: vm.date,
                                    firstDate: DateTime(2020),
                                    lastDate: DateTime(2030),
                                  );
                                  if (picked != null) vm.setDate(picked);
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.md,
                                    vertical: AppSpacing.md,
                                  ),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.surface,
                                    borderRadius: AppRadius.mdAll,
                                    border: Border.all(color: theme.colorScheme.outline),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        '${vm.date.day} de ${AppDateFormat.formatFull(vm.date).split(" de ")[1]}',
                                        style: AppTypography.bodyMedium,
                                      ),
                                      Icon(Icons.calendar_month_outlined, size: 18, color: semantic.muted),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Conta',
                                style: AppTypography.bodySmall.copyWith(color: semantic.muted),
                              ),
                              const Gap.xxs(),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.surface,
                                  borderRadius: AppRadius.mdAll,
                                  border: Border.all(color: theme.colorScheme.outline),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: vm.account,
                                    isExpanded: true,
                                    items: vm.accounts.map((acc) {
                                      return DropdownMenuItem(
                                        value: acc,
                                        child: Text(acc, style: AppTypography.bodyMedium),
                                      );
                                    }).toList(),
                                    onChanged: (val) {
                                      if (val != null) vm.setAccount(val);
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Gap.lg(),

                    // Paid Switch Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Já foi pago',
                              style: AppTypography.titleSmall.copyWith(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              'Incluir no saldo da conta.',
                              style: AppTypography.bodySmall.copyWith(color: semantic.muted),
                            ),
                          ],
                        ),
                        Switch(
                          value: vm.isPaid,
                          onChanged: vm.setIsPaid,
                          activeThumbColor: semantic.income,
                        ),
                      ],
                    ),
                    const Gap.lg(),

                    // Note Field
                    Text(
                      'Observação (opcional)',
                      style: AppTypography.bodySmall.copyWith(color: semantic.muted),
                    ),
                    const Gap.xxs(),
                    AppTextField(
                      label: '',
                      hint: 'Adicionar uma observação',
                      controller: _noteController,
                      onChanged: vm.setNote,
                    ),
                    const Gap.md(),

                    // Repeat Rule
                    PreferenceTile(
                      title: 'Não repetir',
                      icon: Icons.sync_rounded,
                      onTap: () => widget.coordinator.onOpenRepeatOptions(context),
                    ),
                    const Gap.xl(),

                    // Error view if validation fails
                    if (vm.errorMessage != null) ...[
                      Text(
                        vm.errorMessage!,
                        style: AppTypography.bodySmall.copyWith(color: semantic.expense),
                        textAlign: TextAlign.center,
                      ),
                      const Gap.md(),
                    ],

                    // Save Button
                    AppButton(
                      key: const Key('novo_lancamento_submit'),
                      label: vm.isLoading ? 'Salvando...' : 'Salvar lançamento',
                      isLoading: vm.isLoading,
                      onPressed: () async {
                        final success = await vm.saveTransaction();
                        if (success && context.mounted) {
                          widget.coordinator.onSaveSuccess(context);
                        }
                      },
                    ),
                    const Gap.sm(),

                    // Cancel Button
                    Center(
                      child: AppButton.text(
                        label: 'Cancelar',
                        onPressed: () => widget.coordinator.onCancel(context),
                      ),
                    ),
                    const Gap.xxl(),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

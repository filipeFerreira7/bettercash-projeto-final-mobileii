import 'package:carteira_core/carteira_core.dart';
import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';

import '../../components/header_options_menu.dart';
import '../../main.dart';
import 'historico_coordinator.dart';
import 'historico_view_model.dart';

/// Pure UI View Widget for the Histórico Scene constructed with MVVM + Design System.
class HistoricoView extends StatefulWidget {
  const HistoricoView({
    required this.viewModel,
    required this.coordinator,
    super.key,
  });

  final HistoricoViewModel viewModel;
  final HistoricoCoordinator coordinator;

  @override
  State<HistoricoView> createState() => _HistoricoViewState();
}

class _HistoricoViewState extends State<HistoricoView> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.loadData();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        final vm = widget.viewModel;
        final theme = Theme.of(context);
        final semantic = context.semanticColors;

        return AppScaffold(
          showAppBar: false,
          padded: false,
          bottom: NavigationBar(
            selectedIndex: vm.currentTabIndex,
            onDestinationSelected: (index) {
              vm.setTabIndex(index);
              widget.coordinator.onTabSelected(context, index);
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.account_balance_wallet_outlined),
                selectedIcon: Icon(Icons.account_balance_wallet_rounded),
                label: 'Carteira',
              ),
              NavigationDestination(
                icon: Icon(Icons.format_list_bulleted_rounded),
                label: 'Lançamentos',
              ),
              NavigationDestination(
                icon: Icon(Icons.history_rounded),
                selectedIcon: Icon(Icons.history_rounded),
                label: 'Histórico',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(Icons.person_rounded),
                label: 'Perfil',
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            key: const Key('historico_fab_add'),
            onPressed: () => widget.coordinator.onAddTransaction(
              context,
              repository: vm.repository,
            ),
            backgroundColor: semantic.income,
            foregroundColor: Colors.white,
            shape: const CircleBorder(),
            child: const Icon(Icons.add_rounded, size: 28),
          ),
          body: vm.isLoading
              ? const StateView.loading(message: 'Carregando histórico do período...')
              : vm.errorMessage != null
                  ? StateView.error(
                      message: vm.errorMessage!,
                      onRetry: vm.loadData,
                    )
                  : _buildBodyContent(context, vm, theme, semantic),
        );
      },
    );
  }

  Widget _buildBodyContent(
    BuildContext context,
    HistoricoViewModel vm,
    ThemeData theme,
    AppSemanticColors semantic,
  ) {
    final grouped = vm.groupedTransactions;

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
      children: [
        const Gap.md(),

        // Header Title Row: Histórico + Theme Toggle + ...
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Histórico',
              style: AppTypography.displayLarge.copyWith(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const ThemeToggleButton(),
                HeaderOptionsMenu(
                  onNavigateTab: (index) {
                    vm.setTabIndex(index);
                    widget.coordinator.onTabSelected(context, index);
                  },
                ),
              ],
            ),
          ],
        ),
        const Gap.xs(),

        // Subtitle Row: Month Label
        Text(
          vm.monthLabel,
          style: AppTypography.titleMedium.copyWith(
            color: theme.colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        const Gap.sm(),

        // Month Selector Chips Bar
        MonthSelectorBar(
          months: vm.months,
          selectedMonth: vm.months[vm.selectedMonthIndex],
          onMonthSelected: (month) {
            final idx = vm.months.indexOf(month);
            if (idx >= 0) vm.selectMonthIndex(idx);
          },
          onPrevious: () => vm.selectMonthIndex(vm.selectedMonthIndex - 1),
          onNext: () => vm.selectMonthIndex(vm.selectedMonthIndex + 1),
        ),
        const Gap.md(),

        // Date Range Selector Card
        GestureDetector(
          onTap: () => widget.coordinator.onOpenDateRangePicker(context),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: semantic.income.withValues(alpha: 0.12),
                      borderRadius: AppRadius.mdAll,
                    ),
                    child: Icon(
                      Icons.calendar_month_outlined,
                      color: semantic.income,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          vm.dateRangeLabel,
                          style: AppTypography.titleSmall.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const Gap.xxs(),
                        Text(
                          vm.dateRangeSubtitle,
                          style: AppTypography.bodySmall.copyWith(
                            color: semantic.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: semantic.muted,
                  ),
                ],
              ),
            ),
          ),
        ),
        const Gap.lg(),

        // Grouped Transactions List
        if (grouped.isEmpty)
          const FeedbackCard.empty(
            title: 'NENHUM REGISTRO NO HISTÓRICO',
            subtitle: 'Sem movimentações no período',
            description: 'Não encontramos histórico para o mês selecionado.',
          )
        else
          ...grouped.entries.expand((entry) {
            final dateHeader = entry.key;
            final items = entry.value;

            return [
              DateHeader(dateHeader),
              ...items.map((tx) {
                final kind = switch (tx.type) {
                  TransactionType.income => TransactionKind.income,
                  TransactionType.expense => TransactionKind.expense,
                  TransactionType.transfer => TransactionKind.transfer,
                };

                final categoryStr = tx.category ?? (tx is Transfer ? 'Transferência' : 'Geral');
                final subtitleStr = tx is Transfer
                    ? '${tx.account} → ${tx.toAccount}'
                    : '$categoryStr · ${tx.account}';

                return TransactionTile(
                  kind: kind,
                  title: tx.description,
                  subtitle: subtitleStr,
                  amount: MoneyFormatter.format(tx.amount),
                  onTap: () => widget.coordinator.onTransactionTap(
                    context,
                    transaction: tx,
                    repository: vm.repository,
                  ),
                );
              }),
              const Gap.sm(),
            ];
          }),

        const Gap.xxl(),
      ],
    );
  }
}

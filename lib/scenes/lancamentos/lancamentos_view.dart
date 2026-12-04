import 'package:carteira_core/carteira_core.dart';
import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';

import '../../components/header_options_menu.dart';
import '../../main.dart';
import 'lancamentos_coordinator.dart';
import 'lancamentos_view_model.dart';

/// Pure UI View Widget for the Lançamentos Scene constructed with MVVM + Design System.
class LancamentosView extends StatefulWidget {
  const LancamentosView({
    required this.viewModel,
    required this.coordinator,
    super.key,
  });

  final LancamentosViewModel viewModel;
  final LancamentosCoordinator coordinator;

  @override
  State<LancamentosView> createState() => _LancamentosViewState();
}

class _LancamentosViewState extends State<LancamentosView> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    widget.viewModel.loadData();
  }

  @override
  void dispose() {
    _searchController.dispose();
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
                selectedIcon: Icon(Icons.format_list_bulleted_rounded),
                label: 'Lançamentos',
              ),
              NavigationDestination(
                icon: Icon(Icons.history_rounded),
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
            key: const Key('lancamentos_fab_add'),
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
              ? const StateView.loading(message: 'Carregando lançamentos...')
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
    LancamentosViewModel vm,
    ThemeData theme,
    AppSemanticColors semantic,
  ) {
    final grouped = vm.groupedTransactions;

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
      children: [
        const Gap.md(),

        // Header Title Row: Lançamentos + Theme Toggle + ...
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Lançamentos',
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

        // Search Field
        AppTextField(
          label: '',
          hint: 'Buscar por descrição',
          prefixIcon: Icons.search_rounded,
          controller: _searchController,
          onChanged: vm.setSearchQuery,
        ),
        const Gap.md(),

        // Segmented Filter Control: Todos, Receita, Despesa, Transf.
        AppSegmentedControl<String>(
          options: const ['Todos', 'Receita', 'Despesa', 'Transf.'],
          selected: vm.selectedSegment,
          onSelected: vm.selectSegment,
        ),
        const Gap.md(),

        // Filter Options Row: Todas as contas | Filtros
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Todas as contas',
              style: AppTypography.bodySmall.copyWith(
                color: semantic.muted,
                fontWeight: FontWeight.w500,
              ),
            ),
            GestureDetector(
              onTap: () => widget.coordinator.onOpenFilters(context),
              child: Row(
                children: [
                  Icon(
                    Icons.tune_rounded,
                    size: 16,
                    color: semantic.income,
                  ),
                  const SizedBox(width: AppSpacing.xxs),
                  Text(
                    'Filtros',
                    style: AppTypography.bodySmall.copyWith(
                      color: semantic.income,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const Gap.lg(),

        // Grouped Transactions List
        if (grouped.isEmpty)
          FeedbackCard.empty(
            title: 'NENHUM LANÇAMENTO ENCONTRADO',
            subtitle: 'Sem transações para exibir',
            description: vm.searchQuery.isNotEmpty
                ? 'Nenhum resultado para "${vm.searchQuery}".'
                : 'Não encontramos lançamentos para o filtro selecionado.',
            actionLabel: 'Limpar filtros',
            onAction: () {
              _searchController.clear();
              vm.setSearchQuery('');
              vm.selectSegment('Todos');
            },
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

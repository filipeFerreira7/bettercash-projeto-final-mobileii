import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';

/// Screen displaying the user's accounts and wallets.
class AccountsScene extends StatelessWidget {
  const AccountsScene({super.key});

  static Route<void> route() => MaterialPageRoute(builder: (_) => const AccountsScene());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final semantic = context.semanticColors;

    final accounts = const [
      (name: 'Nubank', type: 'Conta Corrente', balance: 'R\$ 2.450,80', icon: Icons.account_balance_rounded),
      (name: 'Itaú', type: 'Conta Salário & Reserva', balance: 'R\$ 1.535,61', icon: Icons.account_balance_rounded),
      (name: 'Carteira', type: 'Dinheiro em Mão', balance: 'R\$ 300,00', icon: Icons.account_balance_wallet_rounded),
    ];

    return AppScaffold(
      showAppBar: false,
      padded: false,
      body: Column(
        children: [
          HeaderReturn(
            title: 'Contas e carteiras',
            onBack: () => Navigator.of(context).pop(),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
              children: [
                const Gap.sm(),
                const AlertBanner(
                  message: 'Suas contas cadastradas para sincronização de saldos e lançamentos.',
                ),
                const Gap.lg(),
                const SectionHeader(title: 'CONTAS ATIVAS'),
                Card(
                  child: Column(
                    children: accounts.map((acc) {
                      return ListTile(
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: semantic.income.withValues(alpha: 0.12),
                            borderRadius: AppRadius.mdAll,
                          ),
                          child: Icon(acc.icon, color: semantic.income, size: 22),
                        ),
                        title: Text(
                          acc.name,
                          style: AppTypography.titleSmall.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        subtitle: Text(
                          acc.type,
                          style: AppTypography.bodySmall.copyWith(color: semantic.muted),
                        ),
                        trailing: Text(
                          acc.balance,
                          style: AppTypography.titleSmall.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const Gap.xl(),
                AppButton(
                  label: 'Adicionar nova conta',
                  icon: Icons.add_rounded,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Nova conta adicionada'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                ),
                const Gap.xxl(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

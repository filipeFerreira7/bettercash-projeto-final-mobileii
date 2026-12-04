import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';

class AccountItem {
  AccountItem({
    required this.name,
    required this.type,
    required this.balance,
    required this.icon,
  });

  final String name;
  final String type;
  final String balance;
  final IconData icon;
}

/// Screen displaying and managing the user's accounts and wallets.
class AccountsScene extends StatefulWidget {
  const AccountsScene({super.key});

  static Route<void> route() => MaterialPageRoute(builder: (_) => const AccountsScene());

  @override
  State<AccountsScene> createState() => _AccountsSceneState();
}

class _AccountsSceneState extends State<AccountsScene> {
  final List<AccountItem> _accounts = [
    AccountItem(name: 'Nubank', type: 'Conta Corrente', balance: 'R\$ 2.450,80', icon: Icons.account_balance_rounded),
    AccountItem(name: 'Itaú', type: 'Conta Salário & Reserva', balance: 'R\$ 1.535,61', icon: Icons.account_balance_rounded),
    AccountItem(name: 'Carteira', type: 'Dinheiro em Mão', balance: 'R\$ 300,00', icon: Icons.account_balance_wallet_rounded),
  ];

  void _showAddAccountDialog(BuildContext context) {
    final nameController = TextEditingController();
    final balanceController = TextEditingController(text: '0,00');
    String accountType = 'Conta Corrente';

    showDialog<void>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return AlertDialog(
              title: const Text('Adicionar Nova Conta'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppTextField(
                    label: 'Nome da Conta ou Banco',
                    hint: 'ex.: Bradesco / Inter',
                    controller: nameController,
                    prefixIcon: Icons.account_balance_outlined,
                  ),
                  const Gap.md(),
                  AppTextField(
                    label: 'Saldo Inicial (R\$)',
                    controller: balanceController,
                    keyboardType: TextInputType.number,
                    prefixIcon: Icons.attach_money_outlined,
                  ),
                  const Gap.md(),
                  DropdownButtonFormField<String>(
                    initialValue: accountType,
                    decoration: const InputDecoration(labelText: 'Tipo de Conta'),
                    items: const [
                      DropdownMenuItem(value: 'Conta Corrente', child: Text('Conta Corrente')),
                      DropdownMenuItem(value: 'Conta Poupança', child: Text('Conta Poupança')),
                      DropdownMenuItem(value: 'Carteira Física', child: Text('Carteira Física')),
                      DropdownMenuItem(value: 'Investimentos', child: Text('Investimentos')),
                    ],
                    onChanged: (val) {
                      if (val != null) setModalState(() => accountType = val);
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: const Text('Cancelar'),
                ),
                FilledButton(
                  onPressed: () {
                    final name = nameController.text.trim();
                    final balance = balanceController.text.trim();

                    if (name.isNotEmpty) {
                      setState(() {
                        _accounts.add(
                          AccountItem(
                            name: name,
                            type: accountType,
                            balance: 'R\$ ${balance.isEmpty ? '0,00' : balance}',
                            icon: Icons.account_balance_rounded,
                          ),
                        );
                      });
                      Navigator.of(ctx).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Conta "$name" cadastrada com sucesso!'),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    }
                  },
                  child: const Text('Adicionar'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final semantic = context.semanticColors;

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
                    children: _accounts.map((acc) {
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
                  onPressed: () => _showAddAccountDialog(context),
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

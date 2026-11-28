import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';

/// Screen for selecting active display currency.
class CurrencyScene extends StatefulWidget {
  const CurrencyScene({super.key});

  static Route<void> route() => MaterialPageRoute(builder: (_) => const CurrencyScene());

  @override
  State<CurrencyScene> createState() => _CurrencySceneState();
}

class _CurrencySceneState extends State<CurrencyScene> {
  String _selectedCode = 'BRL';

  final _currencies = const [
    (code: 'BRL', name: 'Real brasileiro', symbol: 'R\$', flag: '🇧🇷'),
    (code: 'USD', name: 'Dólar americano', symbol: 'US\$', flag: '🇺🇸'),
    (code: 'EUR', name: 'Euro', symbol: '€', flag: '🇪🇺'),
  ];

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
            title: 'Moeda principal',
            onBack: () => Navigator.of(context).pop(),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
              children: [
                const Gap.sm(),
                const AlertBanner(
                  message: 'A moeda selecionada será usada para exibir os saldos e relatórios no app.',
                ),
                const Gap.lg(),
                const SectionHeader(title: 'MOEDAS DISPONÍVEIS'),
                Card(
                  child: Column(
                    children: _currencies.map((curr) {
                      final isSelected = curr.code == _selectedCode;
                      return ListTile(
                        onTap: () {
                          setState(() => _selectedCode = curr.code);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Moeda alterada para ${curr.name} (${curr.symbol})'),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        },
                        leading: Text(
                          curr.flag,
                          style: const TextStyle(fontSize: 24),
                        ),
                        title: Text(
                          curr.name,
                          style: AppTypography.titleSmall.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        subtitle: Text(
                          curr.symbol,
                          style: AppTypography.bodySmall.copyWith(color: semantic.muted),
                        ),
                        trailing: isSelected
                            ? Icon(Icons.check_circle_rounded, color: semantic.income)
                            : Icon(Icons.radio_button_unchecked_rounded, color: semantic.muted),
                      );
                    }).toList(),
                  ),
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

import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';

/// Screen displaying and organizing financial categories.
class CategoriesScene extends StatelessWidget {
  const CategoriesScene({super.key});

  static Route<void> route() => MaterialPageRoute(builder: (_) => const CategoriesScene());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final semantic = context.semanticColors;

    final categories = const [
      (name: 'Moradia', type: 'Despesa', icon: Icons.home_outlined),
      (name: 'Alimentação', type: 'Despesa', icon: Icons.shopping_bag_outlined),
      (name: 'Transporte', type: 'Despesa', icon: Icons.directions_car_outlined),
      (name: 'Saúde', type: 'Despesa', icon: Icons.medical_services_outlined),
      (name: 'Educação', type: 'Despesa', icon: Icons.school_outlined),
      (name: 'Lazer', type: 'Despesa', icon: Icons.movie_outlined),
      (name: 'Salário', type: 'Receita', icon: Icons.payments_outlined),
      (name: 'Outros', type: 'Geral', icon: Icons.more_horiz_outlined),
    ];

    return AppScaffold(
      showAppBar: false,
      padded: false,
      body: Column(
        children: [
          HeaderReturn(
            title: 'Categorias',
            onBack: () => Navigator.of(context).pop(),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
              children: [
                const Gap.sm(),
                const AlertBanner(
                  message: 'Categorias utilizadas para organizar receitas, despesas e relatórios.',
                ),
                const Gap.lg(),
                const SectionHeader(title: 'CATEGORIAS CADASTRADAS'),
                Card(
                  child: Column(
                    children: categories.map((cat) {
                      return ListTile(
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary.withValues(alpha: 0.12),
                            borderRadius: AppRadius.mdAll,
                          ),
                          child: Icon(cat.icon, color: theme.colorScheme.primary, size: 22),
                        ),
                        title: Text(
                          cat.name,
                          style: AppTypography.titleSmall.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        subtitle: Text(
                          cat.type,
                          style: AppTypography.bodySmall.copyWith(color: semantic.muted),
                        ),
                        trailing: Icon(Icons.chevron_right_rounded, color: semantic.muted),
                      );
                    }).toList(),
                  ),
                ),
                const Gap.xl(),
                AppButton(
                  label: 'Criar nova categoria',
                  icon: Icons.add_rounded,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Nova categoria criada'),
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

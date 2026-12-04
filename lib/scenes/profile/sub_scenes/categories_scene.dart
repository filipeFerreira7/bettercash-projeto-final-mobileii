import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';

class CategoryItem {
  CategoryItem({
    required this.name,
    required this.type,
    required this.icon,
  });

  final String name;
  final String type;
  final IconData icon;
}

/// Screen displaying and managing financial categories.
class CategoriesScene extends StatefulWidget {
  const CategoriesScene({super.key});

  static Route<void> route() => MaterialPageRoute(builder: (_) => const CategoriesScene());

  @override
  State<CategoriesScene> createState() => _CategoriesSceneState();
}

class _CategoriesSceneState extends State<CategoriesScene> {
  final List<CategoryItem> _categories = [
    CategoryItem(name: 'Moradia', type: 'Despesa', icon: Icons.home_outlined),
    CategoryItem(name: 'Alimentação', type: 'Despesa', icon: Icons.shopping_bag_outlined),
    CategoryItem(name: 'Transporte', type: 'Despesa', icon: Icons.directions_car_outlined),
    CategoryItem(name: 'Saúde', type: 'Despesa', icon: Icons.medical_services_outlined),
    CategoryItem(name: 'Educação', type: 'Despesa', icon: Icons.school_outlined),
    CategoryItem(name: 'Lazer', type: 'Despesa', icon: Icons.movie_outlined),
    CategoryItem(name: 'Salário', type: 'Receita', icon: Icons.payments_outlined),
    CategoryItem(name: 'Outros', type: 'Geral', icon: Icons.more_horiz_outlined),
  ];

  void _showAddCategoryDialog(BuildContext context) {
    final nameController = TextEditingController();
    String categoryType = 'Despesa';

    showDialog<void>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return AlertDialog(
              title: const Text('Criar Nova Categoria'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppTextField(
                    label: 'Nome da Categoria',
                    hint: 'ex.: Viagens / Mercado',
                    controller: nameController,
                    prefixIcon: Icons.category_outlined,
                  ),
                  const Gap.md(),
                  DropdownButtonFormField<String>(
                    initialValue: categoryType,
                    decoration: const InputDecoration(labelText: 'Tipo de Lançamento'),
                    items: const [
                      DropdownMenuItem(value: 'Despesa', child: Text('Despesa')),
                      DropdownMenuItem(value: 'Receita', child: Text('Receita')),
                      DropdownMenuItem(value: 'Geral', child: Text('Geral')),
                    ],
                    onChanged: (val) {
                      if (val != null) setModalState(() => categoryType = val);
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
                    if (name.isNotEmpty) {
                      setState(() {
                        _categories.add(
                          CategoryItem(
                            name: name,
                            type: categoryType,
                            icon: categoryType == 'Receita'
                                ? Icons.payments_outlined
                                : Icons.label_outline_rounded,
                          ),
                        );
                      });
                      Navigator.of(ctx).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Categoria "$name" criada com sucesso!'),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    }
                  },
                  child: const Text('Criar'),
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
                    children: _categories.map((cat) {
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
                  onPressed: () => _showAddCategoryDialog(context),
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

import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';

import '../main.dart';
import '../scenes/login/login_factory.dart';

/// Functional Options Menu Popup for the top right header (...) across scenes.
class HeaderOptionsMenu extends StatelessWidget {
  const HeaderOptionsMenu({
    super.key,
    this.onNavigateTab,
    this.onLogout,
  });

  final ValueChanged<int>? onNavigateTab;

  /// Custom logout flow (e.g. clear session before redirecting).
  /// When omitted, only redirects to the Login scene.
  final Future<void> Function()? onLogout;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final semantic = context.semanticColors;

    return PopupMenuButton<String>(
      key: const Key('header_options_menu'),
      icon: Icon(
        Icons.more_horiz_rounded,
        color: theme.colorScheme.onSurface,
      ),
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
      onSelected: (value) {
        switch (value) {
          case 'home':
            if (onNavigateTab != null) onNavigateTab!(0);
            break;
          case 'lancamentos':
            if (onNavigateTab != null) onNavigateTab!(1);
            break;
          case 'historico':
            if (onNavigateTab != null) onNavigateTab!(2);
            break;
          case 'profile':
            if (onNavigateTab != null) onNavigateTab!(3);
            break;
          case 'theme':
            final isDark = themeModeNotifier.value == ThemeMode.dark;
            themeModeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark;
            break;
          case 'logout':
            if (onLogout != null) {
              onLogout!();
            } else {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute<void>(builder: (_) => LoginFactory.make()),
                (route) => false,
              );
            }
            break;
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem(
          value: 'home',
          child: Row(
            children: [
              Icon(Icons.account_balance_wallet_outlined, size: 20),
              SizedBox(width: AppSpacing.sm),
              Text('Carteira (Home)'),
            ],
          ),
        ),
        const PopupMenuItem(
          value: 'lancamentos',
          child: Row(
            children: [
              Icon(Icons.format_list_bulleted_rounded, size: 20),
              SizedBox(width: AppSpacing.sm),
              Text('Lançamentos'),
            ],
          ),
        ),
        const PopupMenuItem(
          value: 'historico',
          child: Row(
            children: [
              Icon(Icons.history_rounded, size: 20),
              SizedBox(width: AppSpacing.sm),
              Text('Histórico'),
            ],
          ),
        ),
        const PopupMenuItem(
          value: 'profile',
          child: Row(
            children: [
              Icon(Icons.person_outline_rounded, size: 20),
              SizedBox(width: AppSpacing.sm),
              Text('Meu Perfil'),
            ],
          ),
        ),
        const PopupMenuDivider(),
        PopupMenuItem(
          value: 'theme',
          child: Row(
            children: [
              Icon(
                themeModeNotifier.value == ThemeMode.dark
                    ? Icons.light_mode_rounded
                    : Icons.dark_mode_rounded,
                size: 20,
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                themeModeNotifier.value == ThemeMode.dark
                    ? 'Tema Claro'
                    : 'Tema Escuro',
              ),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'logout',
          child: Row(
            children: [
              Icon(Icons.logout_rounded, size: 20, color: semantic.expense),
              const SizedBox(width: AppSpacing.sm),
              Text('Sair da conta', style: TextStyle(color: semantic.expense)),
            ],
          ),
        ),
      ],
    );
  }
}

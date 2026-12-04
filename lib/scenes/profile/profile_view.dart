import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';

import '../../components/header_options_menu.dart';
import '../../main.dart';
import 'profile_coordinator.dart';
import 'profile_view_model.dart';

/// Pure UI View Widget for the Profile Scene constructed with MVVM + Design System.
class ProfileView extends StatefulWidget {
  const ProfileView({
    required this.viewModel,
    required this.coordinator,
    super.key,
  });

  final ProfileViewModel viewModel;
  final ProfileCoordinator coordinator;

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.loadData();
  }

  @override
  void didUpdateWidget(covariant ProfileView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.viewModel != widget.viewModel) {
      widget.viewModel.loadData();
    }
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
                label: 'Histórico',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(Icons.person_rounded),
                label: 'Perfil',
              ),
            ],
          ),
          body: vm.isLoading
              ? const StateView.loading(message: 'Carregando dados do perfil...')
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
    ProfileViewModel vm,
    ThemeData theme,
    AppSemanticColors semantic,
  ) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
      children: [
        const Gap.md(),

        // Header Title Row: Perfil + Theme Toggle + ...
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Perfil',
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
                  onLogout: () async {
                    final success = await vm.logout();
                    if (success && context.mounted) {
                      widget.coordinator.onSessionClosed(context);
                    }
                  },
                ),
              ],
            ),
          ],
        ),
        const Gap.lg(),

        // User Avatar & Name Section
        Center(
          child: Column(
            children: [
              AppAvatar(
                name: vm.userName,
                imageUrl: vm.avatarUrl,
                size: 72,
              ),
              const Gap.md(),
              Text(
                vm.userName,
                style: AppTypography.titleLarge.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const Gap.xxs(),
              Text(
                vm.userEmail,
                style: AppTypography.bodyMedium.copyWith(
                  color: semantic.muted,
                ),
              ),
              const Gap.xs(),
              GestureDetector(
                onTap: () {
                  widget.coordinator.onEditProfile(
                    context,
                    currentName: vm.userName,
                    currentAvatar: vm.avatarUrl,
                    onSave: (name, avatarUrl) => vm.updateProfile(
                      name: name,
                      avatarUrl: avatarUrl,
                    ),
                  );
                },
                child: Text(
                  'Editar perfil',
                  style: AppTypography.bodySmall.copyWith(
                    color: semantic.income,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        const Gap.xl(),

        // Section 1: SUAS FINANÇAS
        const SectionHeader(title: 'SUAS FINANÇAS'),
        Card(
          child: Column(
            children: [
              PreferenceTile(
                title: 'Contas e carteiras',
                subtitle: 'Nubank, Itaú e Carteira',
                icon: Icons.account_balance_wallet_outlined,
                onTap: () => widget.coordinator.onOpenAccounts(context),
              ),
              const EmptyDivider(),
              PreferenceTile(
                title: 'Categorias',
                subtitle: 'Organize receitas e despesas',
                icon: Icons.category_outlined,
                onTap: () => widget.coordinator.onOpenCategories(context),
              ),
              const EmptyDivider(),
              PreferenceTile(
                title: 'Moeda',
                subtitle: 'Real brasileiro · R\$',
                icon: Icons.monetization_on_outlined,
                onTap: () => widget.coordinator.onOpenCurrency(context),
              ),
            ],
          ),
        ),
        const Gap.lg(),

        // Section 2: PREFERÊNCIAS
        const SectionHeader(title: 'PREFERÊNCIAS'),
        Card(
          child: Column(
            children: [
              PreferenceTile(
                title: 'Notificações',
                subtitle: 'Lembretes de lançamentos',
                icon: Icons.notifications_none_rounded,
                onTap: () => widget.coordinator.onOpenNotifications(context),
              ),
              const EmptyDivider(),
              PreferenceTile(
                title: 'Privacidade e segurança',
                subtitle: 'Cuide dos seus dados',
                icon: Icons.shield_outlined,
                onTap: () => widget.coordinator.onOpenPrivacy(context),
              ),
              const EmptyDivider(),
              PreferenceTile(
                title: 'Ajuda e suporte',
                subtitle: 'Estamos por aqui',
                icon: Icons.help_outline_rounded,
                onTap: () => widget.coordinator.onOpenSupport(context),
              ),
            ],
          ),
        ),
        const Gap.xl(),

        // Logout Button
        AppButton.secondary(
          label: 'Sair da conta',
          onPressed: () {
            widget.coordinator.onLogout(
              context,
              onConfirmed: vm.logout,
            );
          },
        ),
        const Gap.md(),

        // Footer Version Label
        Center(
          child: Text(
            'BetterCash · versão 1.0',
            style: AppTypography.bodySmall.copyWith(
              color: semantic.muted,
            ),
          ),
        ),
        const Gap.xxl(),
      ],
    );
  }
}

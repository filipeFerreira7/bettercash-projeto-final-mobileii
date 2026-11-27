import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';

/// Coordinator handling navigation flow and modal interactions for Profile Scene.
class ProfileCoordinator {
  const ProfileCoordinator({
    this.onNavigateTab,
  });

  final ValueChanged<int>? onNavigateTab;

  /// Opens Edit Profile dialog.
  void onEditProfile(
    BuildContext context, {
    required String currentName,
    required String? currentAvatar,
    required Future<bool> Function(String name, String? avatarUrl) onSave,
  }) {
    final nameController = TextEditingController(text: currentName);
    final avatarController = TextEditingController(text: currentAvatar ?? '');

    showDialog<void>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Editar Perfil'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppTextField(
                label: 'Nome Completo',
                controller: nameController,
                prefixIcon: Icons.person_outline,
              ),
              const Gap.md(),
              AppTextField(
                label: 'URL do Avatar (opcional)',
                controller: avatarController,
                prefixIcon: Icons.image_outlined,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () async {
                final newName = nameController.text.trim();
                final newAvatar = avatarController.text.trim();

                if (newName.isNotEmpty) {
                  final success = await onSave(
                    newName,
                    newAvatar.isNotEmpty ? newAvatar : null,
                  );
                  if (success && ctx.mounted) {
                    Navigator.of(ctx).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Perfil atualizado com sucesso!'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  }
                }
              },
              child: const Text('Salvar'),
            ),
          ],
        );
      },
    );
  }

  /// Opens logout confirmation dialog.
  void onLogout(BuildContext context, {required VoidCallback onConfirmed}) {
    showDialog<void>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Sair da Conta'),
          content: const Text('Tem certeza de que deseja encerrar a sua sessão?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(ctx).colorScheme.error,
              ),
              onPressed: () {
                Navigator.of(ctx).pop();
                onConfirmed();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Sessão encerrada com sucesso.'),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
              child: const Text('Sair'),
            ),
          ],
        );
      },
    );
  }

  void onOpenAccounts(BuildContext context) {
    _showSnackBar(context, 'Contas e carteiras');
  }

  void onOpenCategories(BuildContext context) {
    _showSnackBar(context, 'Gerenciar Categorias');
  }

  void onOpenCurrency(BuildContext context) {
    _showSnackBar(context, 'Seleção de Moeda');
  }

  void onOpenNotifications(BuildContext context) {
    _showSnackBar(context, 'Configurações de Notificações');
  }

  void onOpenPrivacy(BuildContext context) {
    _showSnackBar(context, 'Privacidade e Segurança');
  }

  void onOpenSupport(BuildContext context) {
    _showSnackBar(context, 'Ajuda e Suporte');
  }

  void onTabSelected(BuildContext context, int index) {
    if (onNavigateTab != null) {
      onNavigateTab!(index);
    }
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
      ),
    );
  }
}

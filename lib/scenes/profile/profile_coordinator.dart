import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';

import '../login/login_factory.dart';
import 'sub_scenes/accounts_scene.dart';
import 'sub_scenes/categories_scene.dart';
import 'sub_scenes/currency_scene.dart';
import 'sub_scenes/notifications_scene.dart';
import 'sub_scenes/privacy_scene.dart';
import 'sub_scenes/support_scene.dart';

/// Coordinator handling navigation flow and route transitions for Profile Scene and its sub-scenes.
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

  /// Opens logout confirmation dialog and ends the session once confirmed.
  void onLogout(
    BuildContext context, {
    required Future<bool> Function() onConfirmed,
  }) {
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
              onPressed: () async {
                Navigator.of(ctx).pop();
                final success = await onConfirmed();
                if (!success || !context.mounted) return;
                onSessionClosed(context);
              },
              child: const Text('Sair'),
            ),
          ],
        );
      },
    );
  }

  /// Reports the ended session and returns to the Login scene.
  void onSessionClosed(BuildContext context) {
    final messenger = ScaffoldMessenger.of(context);
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => LoginFactory.make()),
      (route) => false,
    );
    messenger.showSnackBar(
      const SnackBar(
        content: Text('Sessão encerrada com sucesso.'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  /// Navigates to Accounts and Wallets scene screen.
  void onOpenAccounts(BuildContext context) {
    Navigator.of(context).push(AccountsScene.route());
  }

  /// Navigates to Categories scene screen.
  void onOpenCategories(BuildContext context) {
    Navigator.of(context).push(CategoriesScene.route());
  }

  /// Navigates to Currency selection scene screen.
  void onOpenCurrency(BuildContext context) {
    Navigator.of(context).push(CurrencyScene.route());
  }

  /// Navigates to Notifications settings scene screen.
  void onOpenNotifications(BuildContext context) {
    Navigator.of(context).push(NotificationsScene.route());
  }

  /// Navigates to Privacy & Security settings scene screen.
  void onOpenPrivacy(BuildContext context) {
    Navigator.of(context).push(PrivacyScene.route());
  }

  /// Navigates to Help & Support scene screen.
  void onOpenSupport(BuildContext context) {
    Navigator.of(context).push(SupportScene.route());
  }

  /// Coordinates navigation when switching tabs.
  void onTabSelected(BuildContext context, int index) {
    if (onNavigateTab != null) {
      onNavigateTab!(index);
    }
  }
}

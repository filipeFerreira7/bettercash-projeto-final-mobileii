import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projeto_final_bettercash/scenes/profile/sub_scenes/accounts_scene.dart';
import 'package:projeto_final_bettercash/scenes/profile/sub_scenes/categories_scene.dart';
import 'package:projeto_final_bettercash/scenes/profile/sub_scenes/currency_scene.dart';
import 'package:projeto_final_bettercash/scenes/profile/sub_scenes/notifications_scene.dart';
import 'package:projeto_final_bettercash/scenes/profile/sub_scenes/privacy_scene.dart';
import 'package:projeto_final_bettercash/scenes/profile/sub_scenes/support_scene.dart';

void main() {
  group('Profile Sub-Scenes Navigation', () {
    testWidgets('renders AccountsScene with active accounts', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: const AccountsScene(),
        ),
      );

      expect(find.text('Contas e carteiras'), findsOneWidget);
      expect(find.text('Nubank'), findsOneWidget);
      expect(find.text('Itaú'), findsOneWidget);
      expect(find.text('Carteira'), findsOneWidget);
    });

    testWidgets('renders CategoriesScene with category list', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: const CategoriesScene(),
        ),
      );

      expect(find.text('Categorias'), findsOneWidget);
      expect(find.text('Moradia'), findsOneWidget);
      expect(find.text('Alimentação'), findsOneWidget);
    });

    testWidgets('renders CurrencyScene with currency selection', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: const CurrencyScene(),
        ),
      );

      expect(find.text('Moeda principal'), findsOneWidget);
      expect(find.text('Real brasileiro'), findsOneWidget);
    });

    testWidgets('renders NotificationsScene with toggle switches', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: const NotificationsScene(),
        ),
      );

      expect(find.text('Notificações'), findsOneWidget);
      expect(find.text('Lembretes de lançamentos'), findsOneWidget);
    });

    testWidgets('renders PrivacyScene with security options', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: const PrivacyScene(),
        ),
      );

      expect(find.text('Privacidade e segurança'), findsOneWidget);
      expect(find.text('Autenticação biométrica'), findsOneWidget);
    });

    testWidgets('renders SupportScene with help options', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: const SupportScene(),
        ),
      );

      expect(find.text('Ajuda e suporte'), findsOneWidget);
      expect(find.text('Central de Ajuda & FAQ'), findsOneWidget);
    });
  });
}

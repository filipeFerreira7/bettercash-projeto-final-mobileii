import 'package:carteira_core/carteira_core.dart';
import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projeto_final_bettercash/scenes/main_shell.dart';
import 'package:projeto_final_bettercash/scenes/profile/profile_factory.dart';

void main() {
  group('Profile Scene (MVVM + Factory)', () {
    testWidgets('renders Profile View with user info, preferences and sign out', (WidgetTester tester) async {
      final userRepo = InMemoryUserRepository(
        user: SampleData.userAna,
        delay: Duration.zero,
      );
      final authRepo = InMemoryAuthRepository(delay: Duration.zero);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: ProfileFactory.create(
            userRepository: userRepo,
            authRepository: authRepo,
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Perfil'), findsWidgets);
      expect(find.text('Ana Ribeiro'), findsOneWidget);
      expect(find.text('ana@bettercash.dev'), findsOneWidget);
      expect(find.text('SUAS FINANÇAS'), findsOneWidget);
      expect(find.text('Contas e carteiras'), findsOneWidget);

      await tester.drag(find.byType(ListView), const Offset(0, -800));
      await tester.pumpAndSettle();

      expect(find.text('PREFERÊNCIAS'), findsOneWidget);
      expect(find.text('Notificações'), findsOneWidget);
      expect(find.text('Sair da conta'), findsOneWidget);
    });

    testWidgets('confirms sign out and returns to Login scene', (WidgetTester tester) async {
      final userRepo = InMemoryUserRepository(
        user: SampleData.userAna,
        delay: Duration.zero,
      );
      final authRepo = InMemoryAuthRepository(delay: Duration.zero);
      await authRepo.login(
        email: 'ana@bettercash.dev',
        password: SampleData.defaultPassword,
      );
      expect(authRepo.currentSession, isNotNull);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: ProfileFactory.create(
            userRepository: userRepo,
            authRepository: authRepo,
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.drag(find.byType(ListView), const Offset(0, -800));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Sair da conta'));
      await tester.pumpAndSettle();

      expect(find.text('Sair da Conta'), findsOneWidget);

      await tester.tap(find.text('Sair'));
      await tester.pumpAndSettle();

      expect(find.text('Acesse sua carteira digital'), findsOneWidget);
      expect(find.text('Sessão encerrada com sucesso.'), findsOneWidget);
      expect(authRepo.currentSession, isNull);
    });

    testWidgets('keeps profile data when "Meu Perfil" is picked from header menu', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: const MainShell(),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Perfil'));
      await tester.pumpAndSettle();

      expect(find.text('Ana Ribeiro'), findsOneWidget);

      await tester.tap(find.byKey(const Key('header_options_menu')));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Meu Perfil'));
      await tester.pumpAndSettle();

      expect(find.text('Ana Ribeiro'), findsOneWidget);
      expect(find.text('Ana Costa'), findsNothing);
    });
  });
}

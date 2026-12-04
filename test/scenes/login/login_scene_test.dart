import 'package:carteira_core/carteira_core.dart';
import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projeto_final_bettercash/scenes/login/login_factory.dart';

void main() {
  group('Login Scene (MVVM + Factory)', () {
    testWidgets('renders Login View form and performs submit', (WidgetTester tester) async {
      final authRepo = InMemoryAuthRepository(delay: Duration.zero);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: LoginFactory.make(authRepository: authRepo),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Acesse sua carteira digital'), findsOneWidget);
      expect(find.byKey(const Key('login_email')), findsOneWidget);
      expect(find.byKey(const Key('login_password')), findsOneWidget);
      expect(find.byKey(const Key('login_submit')), findsOneWidget);

      await tester.enterText(find.byKey(const Key('login_email')), 'ana@bettercash.dev');
      await tester.enterText(find.byKey(const Key('login_password')), '123456');

      await tester.tap(find.byKey(const Key('login_submit')));
      await tester.pumpAndSettle();

      expect(find.text('Acesse sua carteira digital'), findsNothing);
    });
  });
}

import 'package:carteira_core/carteira_core.dart';
import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projeto_final_bettercash/scenes/lancamentos/lancamentos_factory.dart';

void main() {
  group('Lançamentos Scene (MVVM + Factory)', () {
    testWidgets('renders Lançamentos View with transactions and filters', (WidgetTester tester) async {
      final repo = InMemoryTransactionRepository(delay: Duration.zero);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: LancamentosFactory.create(transactionRepository: repo),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Lançamentos'), findsWidgets);
      expect(find.text('Setembro de 2026'), findsOneWidget);
      expect(find.text('Todas as contas'), findsOneWidget);
      expect(find.text('Filtros'), findsOneWidget);
      expect(find.byType(TextField), findsOneWidget);

      // Filters by segment (Receita)
      await tester.tap(find.text('Receita'));
      await tester.pumpAndSettle();
      expect(find.text('Salário Acme Tecnologia'), findsOneWidget);
    });
  });
}

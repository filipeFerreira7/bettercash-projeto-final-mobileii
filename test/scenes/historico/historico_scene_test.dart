import 'package:carteira_core/carteira_core.dart';
import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projeto_final_bettercash/scenes/historico/historico_factory.dart';

void main() {
  group('Histórico Scene (MVVM + Factory)', () {
    testWidgets('renders Histórico View with date range card and transactions', (WidgetTester tester) async {
      final repo = InMemoryTransactionRepository(delay: Duration.zero);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: HistoricoFactory.create(transactionRepository: repo),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Histórico'), findsWidgets);
      expect(find.text('Setembro de 2026'), findsOneWidget);
      expect(find.text('1 a 30 de setembro'), findsOneWidget);
      expect(find.text('Início: terça-feira, 1 de setembro'), findsOneWidget);
    });
  });
}

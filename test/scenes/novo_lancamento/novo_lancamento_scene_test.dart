import 'package:carteira_core/carteira_core.dart';
import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projeto_final_bettercash/scenes/novo_lancamento/novo_lancamento_factory.dart';

void main() {
  group('Novo Lançamento Scene (MVVM + Factory)', () {
    testWidgets('renders Novo Lançamento form and creates transaction in Mock API', (WidgetTester tester) async {
      final repo = InMemoryTransactionRepository(delay: Duration.zero);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(
            body: NovoLancamentoFactory.create(
              transactionRepository: repo,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Novo lançamento'), findsOneWidget);
      expect(find.text('Quanto foi?'), findsOneWidget);
      expect(find.text('Descrição'), findsOneWidget);

      await tester.drag(find.byType(ListView), const Offset(0, -600));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('novo_lancamento_submit')), findsOneWidget);

      // Tap Salvar lançamento to persist into Mock API
      await tester.tap(find.byKey(const Key('novo_lancamento_submit')));
      await tester.pump();
      await tester.pump();

      // Verify created in repository
      final listRes = await repo.list(const TransactionFilter(query: 'Mercado Pão de Açúcar'));
      expect(listRes.valueOrNull?.total, greaterThan(0));
    });
  });
}

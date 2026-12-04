import 'package:flutter_test/flutter_test.dart';
import 'package:projeto_final_bettercash/main.dart';

void main() {
  testWidgets('BetterCashApp renders Login Scene and accesses digital wallet', (WidgetTester tester) async {
    await tester.pumpWidget(const BetterCashApp());
    await tester.pumpAndSettle();

    expect(find.text('Acesse sua carteira digital'), findsOneWidget);
    expect(find.text('Entrar'), findsOneWidget);
  });
}

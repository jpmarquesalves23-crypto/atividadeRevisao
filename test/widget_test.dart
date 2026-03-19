import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petshop_amigo/main.dart';

void main() {
  testWidgets('adiciona e remove pets da fila de banho', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PetShopAmigoApp());

    expect(find.text('Nenhum pet na fila no momento.'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Thor');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Adicionar à fila'));
    await tester.pumpAndSettle();

    expect(find.text('Thor'), findsOneWidget);
    expect(find.text('Pets aguardando banho: 1'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();

    expect(find.text('Thor'), findsNothing);
    expect(find.text('Pets aguardando banho: 0'), findsOneWidget);
  });
}

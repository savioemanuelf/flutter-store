import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_store/main.dart';

void main() {
  testWidgets('Tela de login renderiza os elementos do mockup', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Minha aplicação'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);

    expect(find.byType(TextField), findsNWidgets(2));

    expect(find.text('Esqueceu a senha?'), findsOneWidget);
    expect(find.text('Não tem uma conta? Cadastre-se'), findsOneWidget);
  });
}

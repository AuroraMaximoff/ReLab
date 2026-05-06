import 'package:flutter_test/flutter_test.dart';
import 'package:projeto2/main.dart';

void main() {
  testWidgets("App inicia na tela de login", (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    expect(find.text("Bem-vindo"), findsOneWidget);
    expect(find.text("Entrar"), findsOneWidget);
    expect(find.text("Criar conta"), findsOneWidget);
  });
}
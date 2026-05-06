import 'package:flutter_test/flutter_test.dart';
import 'package:projeto2/validators.dart';

void main() {
  group("Validators", () {
    test("requiredField retorna erro quando vazio", () {
      expect(Validators.requiredField(""), "Campo obrigatório");
    });

    test("requiredField retorna erro quando nulo", () {
      expect(Validators.requiredField(null), "Campo obrigatório");
    });

    test("requiredField retorna null quando válido", () {
      expect(Validators.requiredField("Maria"), null);
    });

    test("email retorna erro quando vazio", () {
      expect(Validators.email(""), "Campo obrigatório");
    });

    test("email retorna erro quando não contém @", () {
      expect(Validators.email("testeemail.com"), "Email inválido");
    });

    test("email retorna null quando válido", () {
      expect(Validators.email("teste@email.com"), null);
    });

    test("password retorna erro quando vazia", () {
      expect(Validators.password(""), "Campo obrigatório");
    });

    test("password retorna erro quando menor que 6 caracteres", () {
      expect(Validators.password("123"), "Mínimo 6 caracteres");
    });

    test("password retorna null quando válida", () {
      expect(Validators.password("123456"), null);
    });
  });
}
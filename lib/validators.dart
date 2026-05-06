class Validators {
  static String? requiredField(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Campo obrigatório";
    }
    return null;
  }

  static String? email(String? value) {
    final requiredError = requiredField(value);
    if (requiredError != null) return requiredError;

    if (!value!.contains("@")) {
      return "Email inválido";
    }

    return null;
  }

  static String? password(String? value) {
    final requiredError = requiredField(value);
    if (requiredError != null) return requiredError;

    if (value!.length < 6) {
      return "Mínimo 6 caracteres";
    }

    return null;
  }
}
/// Resultado de la validación de contraseña
class ResultadoValidacion {
  final bool valida;
  final List<String> errores;

  ResultadoValidacion({
    required this.valida,
    required this.errores,
  });

  @override
  String toString() {
    if (valida) {
      return 'Contraseña válida ✓';
    }
    return 'Contraseña inválida ✗\nErrores:\n${errores.map((e) => '  - $e').join('\n')}';
  }
}

/// Valida una contraseña según criterios de seguridad.
///
/// Criterios:
///   - Mínimo 8 caracteres
///   - Al menos una mayúscula
///   - Al menos una minúscula
///   - Al menos un número
///   - Al menos un carácter especial (!@#$%^&*)
///
/// Retorna:
///   Un objeto [ResultadoValidacion] con el resultado y errores detallados.
ResultadoValidacion validarContrasena(String contrasena) {
  List<String> errores = [];

  // Validar longitud mínima
  if (contrasena.length < 8) {
    errores.add('Debe tener mínimo 8 caracteres (actuales: ${contrasena.length})');
  }

  // Validar mayúscula
  if (!RegExp(r'[A-Z]').hasMatch(contrasena)) {
    errores.add('Debe contener al menos una letra mayúscula');
  }

  // Validar minúscula
  if (!RegExp(r'[a-z]').hasMatch(contrasena)) {
    errores.add('Debe contener al menos una letra minúscula');
  }

  // Validar número
  if (!RegExp(r'\d').hasMatch(contrasena)) {
    errores.add('Debe contener al menos un número');
  }

  // Validar carácter especial
  if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(contrasena)) {
    errores.add('Debe contener al menos un carácter especial (!@#\$%^&*)');
  }

  return ResultadoValidacion(
    valida: errores.isEmpty,
    errores: errores,
  );
}

/// Retorna el nivel de fortaleza de la contraseña (Débil, Media, Fuerte)
String evaluarFortaleza(String contrasena) {
  int puntos = 0;

  if (contrasena.length >= 8) puntos++;
  if (contrasena.length >= 12) puntos++;
  if (RegExp(r'[A-Z]').hasMatch(contrasena)) puntos++;
  if (RegExp(r'[a-z]').hasMatch(contrasena)) puntos++;
  if (RegExp(r'\d').hasMatch(contrasena)) puntos++;
  if (RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(contrasena)) puntos++;

  if (puntos <= 2) return 'Débil';
  if (puntos <= 4) return 'Media';
  return 'Fuerte';
}

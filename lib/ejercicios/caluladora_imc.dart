/// Clase que representa el resultado del cálculo del IMC
class ResultadoIMC {
  final double imc;
  final String categoria;

  ResultadoIMC({
    required this.imc,
    required this.categoria,
  });

  @override
  String toString() => 'IMC: ${imc.toStringAsFixed(2)}, Categoría: $categoria';
}

/// Calcula el Índice de Masa Corporal (IMC) dado el peso y la altura.
///
/// Parámetros:
///   - [peso]: Peso en kilogramos (kg)
///   - [altura]: Altura en metros (m)
///
/// Retorna:
///   Un objeto [ResultadoIMC] que contiene:
///   - [imc]: El valor del IMC calculado
///   - [categoria]: La categoría del IMC (Bajo peso, Normal, Sobrepeso, Obesidad)
///
/// Ejemplo:
///   ```dart
///   final resultado = calcularIMC(70, 1.75);
///   print(resultado); // IMC: 22.86, Categoría: Normal
///   ```
ResultadoIMC calcularIMC(double peso, double altura) {
  // Validar que los valores sean positivos
  if (peso <= 0 || altura <= 0) {
    throw ArgumentError('Peso y altura deben ser valores positivos');
  }

  // Calcular el IMC: peso / (altura ^ 2)
  double imc = peso / (altura * altura);

  // Determinar la categoría según el IMC
  String categoria;
  if (imc < 18.5) {
    categoria = 'Bajo peso';
  } else if (imc >= 18.5 && imc < 25) {
    categoria = 'Normal';
  } else if (imc >= 25 && imc < 30) {
    categoria = 'Sobrepeso';
  } else {
    categoria = 'Obesidad';
  }

  return ResultadoIMC(imc: imc, categoria: categoria);
}


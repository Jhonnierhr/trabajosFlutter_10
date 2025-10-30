import 'package:flutter_test/flutter_test.dart';
import 'package:trabajos_dark/ejercicios/caluladora_imc.dart';

void main() {
  group('Pruebas de cálculo de IMC', () {
    test('Calcula IMC normal correctamente', () {
      final resultado = calcularIMC(70, 1.75);
      expect(resultado.imc, closeTo(22.86, 0.01));
      expect(resultado.categoria, 'Normal');
    });

    test('Detecta bajo peso', () {
      final resultado = calcularIMC(50, 1.80);
      expect(resultado.categoria, 'Bajo peso');
    });

    test('Detecta sobrepeso', () {
      final resultado = calcularIMC(85, 1.75);
      expect(resultado.categoria, 'Sobrepeso');
    });

    test('Detecta obesidad', () {
      final resultado = calcularIMC(100, 1.70);
      expect(resultado.categoria, 'Obesidad');
    });

    test('Lanza excepción con peso negativo', () {
      expect(() => calcularIMC(-70, 1.75), throwsArgumentError);
    });

    test('Lanza excepción con altura negativa', () {
      expect(() => calcularIMC(70, -1.75), throwsArgumentError);
    });

    test('Formato toString correcto', () {
      final resultado = calcularIMC(70, 1.75);
      expect(resultado.toString(), contains('IMC:'));
      expect(resultado.toString(), contains('Categoría:'));
    });
  });
}

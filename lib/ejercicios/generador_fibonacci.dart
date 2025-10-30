/// Generador de números Fibonacci usando Streams
class GeneradorFibonacci {
  /// Genera una secuencia de Fibonacci usando async*
  /// 
  /// Parámetros:
  ///   - [limite]: Cantidad máxima de números a generar (null = infinito)
  static Stream<int> generarFibonacci({int? limite}) async* {
    int a = 0, b = 1;
    int contador = 0;

    while (limite == null || contador < limite) {
      yield a;
      final temp = a + b;
      a = b;
      b = temp;
      contador++;
    }
  }

  /// Genera Fibonacci con valores grandes usando BigInt
  static Stream<BigInt> generarFibonacciBigInt({int? limite}) async* {
    BigInt a = BigInt.zero;
    BigInt b = BigInt.one;
    int contador = 0;

    while (limite == null || contador < limite) {
      yield a;
      final temp = a + b;
      a = b;
      b = temp;
      contador++;
    }
  }

  /// Genera Fibonacci con un retraso entre números (simula operaciones lentas)
  static Stream<int> generarFibonacciConRetraso({
    int? limite,
    Duration retraso = const Duration(milliseconds: 500),
  }) async* {
    int a = 0, b = 1;
    int contador = 0;

    while (limite == null || contador < limite) {
      yield a;
      await Future.delayed(retraso);
      final temp = a + b;
      a = b;
      b = temp;
      contador++;
    }
  }

  /// Obtiene la posición n en la secuencia de Fibonacci
  static Future<int> obtenerFibonaccibinPosicion(int posicion) async {
    if (posicion < 0) throw ArgumentError('La posición debe ser positiva');
    if (posicion == 0) return 0;
    if (posicion == 1) return 1;

    return await generarFibonacci(limite: posicion + 1)
        .last;
  }

  /// Obtiene todos los números Fibonacci hasta un límite máximo
  static Future<List<int>> obtenerFibonacciHastaLimite(int cantidadNumeros) async {
    return await generarFibonacci(limite: cantidadNumeros).toList();
  }

  /// Filtra números Fibonacci que cumplen una condición
  static Stream<int> generarFibonacciConFiltro({
    required bool Function(int) condicion,
    int? limite,
  }) async* {
    await for (final numero in generarFibonacci(limite: limite)) {
      if (condicion(numero)) {
        yield numero;
      }
    }
  }

  /// Suma los primeros n números de Fibonacci
  static Future<int> sumarPrimerosFibonacci(int cantidad) async {
    int suma = 0;
    await for (final numero in generarFibonacci(limite: cantidad)) {
      suma += numero;
    }
    return suma;
  }

  /// Encuentra números Fibonacci pares
  static Stream<int> obtenerFibonacciPares({int? limite}) {
    return generarFibonacciConFiltro(
      condicion: (n) => n % 2 == 0,
      limite: limite,
    );
  }

  /// Encuentra números Fibonacci mayores a un valor
  static Stream<int> obtenerFibonacciMayorQue(int valor, {int? limite}) {
    return generarFibonacciConFiltro(
      condicion: (n) => n > valor,
      limite: limite,
    );
  }
}

/// Ejemplo de uso con control de flujo
class AnalizadorFibonacci {
  /// Procesa Fibonacci con manejo de errores
  static Future<void> procesarFibonacci({
    required int cantidad,
    required Function(int) onNumero,
    required Function(String) onError,
  }) async {
    try {
      await for (final numero in GeneradorFibonacci.generarFibonacci(limite: cantidad)) {
        onNumero(numero);
      }
    } catch (e) {
      onError('Error procesando Fibonacci: $e');
    }
  }

  /// Obtiene estadísticas de Fibonacci
  static Future<Map<String, dynamic>> obtenerEstadisticas(int cantidad) async {
    final numeros = await GeneradorFibonacci.obtenerFibonacciHastaLimite(cantidad);
    
    return {
      'cantidad': numeros.length,
      'suma': numeros.fold(0, (a, b) => a + b),
      'promedio': numeros.isEmpty ? 0 : numeros.fold(0, (a, b) => a + b) / numeros.length,
      'minimo': numeros.isEmpty ? 0 : numeros.reduce((a, b) => a < b ? a : b),
      'maximo': numeros.isEmpty ? 0 : numeros.reduce((a, b) => a > b ? a : b),
      'numeros': numeros,
    };
  }
}

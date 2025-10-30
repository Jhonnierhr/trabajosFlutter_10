/// Enum para los tipos de temperatura
enum TipoTemperatura { celsius, fahrenheit, kelvin }

/// Extensión para nombrar los tipos de temperatura
extension TipoTemperaturaExtension on TipoTemperatura {
  String get nombre {
    switch (this) {
      case TipoTemperatura.celsius:
        return 'Celsius (°C)';
      case TipoTemperatura.fahrenheit:
        return 'Fahrenheit (°F)';
      case TipoTemperatura.kelvin:
        return 'Kelvin (K)';
    }
  }

  String get abreviatura {
    switch (this) {
      case TipoTemperatura.celsius:
        return '°C';
      case TipoTemperatura.fahrenheit:
        return '°F';
      case TipoTemperatura.kelvin:
        return 'K';
    }
  }
}

/// Clase para manejar conversiones de temperatura
class ConversorTemperatura {
  /// Convierte de un tipo de temperatura a otro
  static double convertir(
    double valor,
    TipoTemperatura desde,
    TipoTemperatura hasta,
  ) {
    // Primero convertir todo a Celsius
    double celsius = _aenCelsius(valor, desde);

    // Luego convertir de Celsius al destino
    return _desdeCelsius(celsius, hasta);
  }

  /// Convierte cualquier temperatura a Celsius
  static double _aenCelsius(double valor, TipoTemperatura tipo) {
    switch (tipo) {
      case TipoTemperatura.celsius:
        return valor;
      case TipoTemperatura.fahrenheit:
        return (valor - 32) * 5 / 9;
      case TipoTemperatura.kelvin:
        return valor - 273.15;
    }
  }

  /// Convierte desde Celsius a cualquier temperatura
  static double _desdeCelsius(double celsius, TipoTemperatura tipo) {
    switch (tipo) {
      case TipoTemperatura.celsius:
        return celsius;
      case TipoTemperatura.fahrenheit:
        return (celsius * 9 / 5) + 32;
      case TipoTemperatura.kelvin:
        return celsius + 273.15;
    }
  }

  /// Conversión rápida: Celsius a Fahrenheit
  static double celsiusAFahrenheit(double celsius) =>
      convertir(celsius, TipoTemperatura.celsius, TipoTemperatura.fahrenheit);

  /// Conversión rápida: Fahrenheit a Celsius
  static double fahrenheitACelsius(double fahrenheit) =>
      convertir(fahrenheit, TipoTemperatura.fahrenheit, TipoTemperatura.celsius);

  /// Conversión rápida: Celsius a Kelvin
  static double celsiusAKelvin(double celsius) =>
      convertir(celsius, TipoTemperatura.celsius, TipoTemperatura.kelvin);

  /// Conversión rápida: Kelvin a Celsius
  static double kelvinACelsius(double kelvin) =>
      convertir(kelvin, TipoTemperatura.kelvin, TipoTemperatura.celsius);

  /// Conversión rápida: Fahrenheit a Kelvin
  static double fahrenheitAKelvin(double fahrenheit) =>
      convertir(fahrenheit, TipoTemperatura.fahrenheit, TipoTemperatura.kelvin);

  /// Conversión rápida: Kelvin a Fahrenheit
  static double kelvinAFahrenheit(double kelvin) =>
      convertir(kelvin, TipoTemperatura.kelvin, TipoTemperatura.fahrenheit);

  /// Retorna el resultado con formato
  static String formatearResultado(
    double valor,
    TipoTemperatura tipo, {
    int decimales = 2,
  }) {
    return '$valor ${tipo.abreviatura}';
  }
}

/// Clase auxiliar para almacenar una temperatura
class Temperatura {
  final double valor;
  final TipoTemperatura tipo;

  Temperatura(this.valor, this.tipo);

  /// Convierte a otro tipo de temperatura
  Temperatura convertir(TipoTemperatura nuevoTipo) {
    double nuevoValor = ConversorTemperatura.convertir(valor, tipo, nuevoTipo);
    return Temperatura(nuevoValor, nuevoTipo);
  }

  @override
  String toString() =>
      '${valor.toStringAsFixed(2)} ${tipo.abreviatura}';

  /// Retorna todas las equivalencias
  Map<String, String> obtenerEquivalencias() {
    return {
      'Celsius': convertir(TipoTemperatura.celsius).toString(),
      'Fahrenheit': convertir(TipoTemperatura.fahrenheit).toString(),
      'Kelvin': convertir(TipoTemperatura.kelvin).toString(),
    };
  }
}

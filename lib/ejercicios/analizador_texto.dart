/// Resultado del análisis de texto
class ResultadoAnalisisTexto {
  final int numPalabras;
  final int numCaracteres;
  final int numVocales;
  final int numConsonantes;
  final String palabraMasLarga;
  final int longitudPalabraMasLarga;
  final double longitudPromedioPalabra;
  final Map<String, int> frecuenciaPalabras;

  ResultadoAnalisisTexto({
    required this.numPalabras,
    required this.numCaracteres,
    required this.numVocales,
    required this.numConsonantes,
    required this.palabraMasLarga,
    required this.longitudPalabraMasLarga,
    required this.longitudPromedioPalabra,
    required this.frecuenciaPalabras,
  });

  @override
  String toString() {
    return '''
┌─ ANÁLISIS DE TEXTO ─┐
│ Palabras: $numPalabras
│ Caracteres: $numCaracteres
│ Vocales: $numVocales
│ Consonantes: $numConsonantes
│ Palabra más larga: "$palabraMasLarga" ($longitudPalabraMasLarga caracteres)
│ Longitud promedio: ${longitudPromedioPalabra.toStringAsFixed(2)} caracteres
└────────────────────┘
    ''';
  }

  /// Retorna el mapa con todas las estadísticas
  Map<String, dynamic> obtenerMapa() {
    return {
      'palabras': numPalabras,
      'caracteres': numCaracteres,
      'vocales': numVocales,
      'consonantes': numConsonantes,
      'palabra_mas_larga': palabraMasLarga,
      'longitud_palabra_mas_larga': longitudPalabraMasLarga,
      'longitud_promedio': longitudPromedioPalabra,
      'frecuencia_palabras': frecuenciaPalabras,
    };
  }
}

/// Analiza un texto y retorna estadísticas detalladas
ResultadoAnalisisTexto analizarTexto(String texto) {
  if (texto.isEmpty) {
    return ResultadoAnalisisTexto(
      numPalabras: 0,
      numCaracteres: 0,
      numVocales: 0,
      numConsonantes: 0,
      palabraMasLarga: '',
      longitudPalabraMasLarga: 0,
      longitudPromedioPalabra: 0,
      frecuenciaPalabras: {},
    );
  }

  // Limpiar y procesar texto
  String textoLimpio = texto.trim();
  int numCaracteres = textoLimpio.replaceAll(' ', '').length;

  // Contar palabras
  List<String> palabras = textoLimpio
      .toLowerCase()
      .split(RegExp(r'[\s\p{P}]+', unicode: true))
      .where((p) => p.isNotEmpty)
      .toList();
  int numPalabras = palabras.length;

  // Contar vocales
  int numVocales = 0;
  final RegExp vocales = RegExp(r'[aeiouáéíóú]', caseSensitive: false);
  for (var char in textoLimpio.split('')) {
    if (vocales.hasMatch(char)) {
      numVocales++;
    }
  }

  // Contar consonantes
  int numConsonantes = 0;
  final RegExp consonantes = RegExp(r'[bcdfghjklmnpqrstvwxyz]', caseSensitive: false);
  for (var char in textoLimpio.split('')) {
    if (consonantes.hasMatch(char)) {
      numConsonantes++;
    }
  }

  // Encontrar palabra más larga
  String palabraMasLarga = '';
  if (palabras.isNotEmpty) {
    palabraMasLarga = palabras.reduce((a, b) => a.length > b.length ? a : b);
  }

  // Calcular longitud promedio
  double longitudPromedioPalabra =
      numPalabras > 0 ? numCaracteres / numPalabras : 0;

  // Contar frecuencia de palabras
  Map<String, int> frecuenciaPalabras = {};
  for (var palabra in palabras) {
    frecuenciaPalabras[palabra] = (frecuenciaPalabras[palabra] ?? 0) + 1;
  }

  return ResultadoAnalisisTexto(
    numPalabras: numPalabras,
    numCaracteres: numCaracteres,
    numVocales: numVocales,
    numConsonantes: numConsonantes,
    palabraMasLarga: palabraMasLarga,
    longitudPalabraMasLarga: palabraMasLarga.length,
    longitudPromedioPalabra: longitudPromedioPalabra,
    frecuenciaPalabras: frecuenciaPalabras,
  );
}

/// Retorna las palabras más frecuentes
List<MapEntry<String, int>> obtenerPalabrasMasFrecuentes(
  String texto, {
  int cantidad = 5,
}) {
  final resultado = analizarTexto(texto);
  final palabras = resultado.frecuenciaPalabras.entries.toList();
  palabras.sort((a, b) => b.value.compareTo(a.value));
  return palabras.take(cantidad).toList();
}

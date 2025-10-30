// ÍNDICE COMPLETO DE LOS 10 EJERCICIOS DE DART

/*
╔══════════════════════════════════════════════════════════════════════════════╗
║                 10 EJERCICIOS COMPLETADOS DE DART Y FLUTTER                ║
╚══════════════════════════════════════════════════════════════════════════════╝

ESTRUCTURA DEL PROYECTO:
lib/ejercicios/
├── 1️⃣  caluladora_imc.dart              ✅ Calculadora de IMC
├── 2️⃣  validador_contrasena.dart        ✅ Validador de Contraseñas
├── 3️⃣  lista_tareas.dart                ✅ Lista de Tareas (CRUD)
├── 4️⃣  conversor_temperaturas.dart      ✅ Conversor de Temperaturas
├── 5️⃣  analizador_texto.dart            ✅ Analizador de Texto
├── 6️⃣  carrito_compras.dart             ✅ Carrito de Compras
├── 7️⃣  generador_fibonacci.dart         ✅ Generador Fibonacci (Streams)
├── 8️⃣  gestor_estudiantes.dart          ✅ Gestor de Estudiantes (Herencia)
├── 9️⃣  sistema_biblioteca.dart          ✅ Sistema de Biblioteca
├── 🔟 simulador_api.dart                ✅ Simulador de API (Async/Await)
└── index.dart                            📦 Índice de exportaciones

bin/
├── ejemplos_completos.dart              🎯 Ejemplos de todos los ejercicios
└── prueba_imc.dart                      📊 Pruebas específicas IMC

test/
├── caluladora_imc_test.dart             🧪 Tests unitarios

CARACTERÍSTICAS POR EJERCICIO:
═══════════════════════════════════════════════════════════════════════════════

1. CALCULADORA DE IMC
   • Función: calcularIMC(peso, altura) → ResultadoIMC
   • Categorías: Bajo peso, Normal, Sobrepeso, Obesidad
   • Validación de datos
   
2. VALIDADOR DE CONTRASEÑAS
   • RegExp para validación
   • Criterios: 8+ caracteres, mayúscula, minúscula, número, especial
   • Evaluación de fortaleza
   
3. LISTA DE TAREAS
   • Clases: Task, TodoList
   • Operaciones: Agregar, completar, eliminar, filtrar
   • Búsqueda y estadísticas
   
4. CONVERSOR DE TEMPERATURAS
   • Enum TipoTemperatura
   • Conversiones bidireccionales
   • Clase Temperatura con equivalencias
   
5. ANALIZADOR DE TEXTO
   • Estadísticas: palabras, caracteres, vocales, consonantes
   • Palabra más larga
   • Frecuencia de palabras
   
6. CARRITO DE COMPRAS
   • Clases: Producto, ItemCarrito, CarritoCompras
   • Descuentos y impuestos
   • Recibo formateado
   
7. GENERADOR DE FIBONACCI
   • Streams con async*
   • Limitación de cantidad
   • BigInt para números grandes
   • Filtros personalizados
   
8. GESTOR DE ESTUDIANTES
   • Herencia: Person → Student, Teacher
   • Polimorfismo
   • Clase Classroom
   • Estadísticas de clase
   
9. SISTEMA DE BIBLIOTECA
   • Clases: Book, Member, Prestamo, Library
   • Búsqueda de libros
   • Gestión de préstamos/devoluciones
   • Reportes y estadísticas
   
10. SIMULADOR DE API
    • Modelos: Usuario, Post, Comentario
    • Future.delayed para simular retraso
    • Manejo de errores (APIException)
    • Operaciones async/await

═══════════════════════════════════════════════════════════════════════════════

CÓMO EJECUTAR:

1. Ejecutar todos los ejemplos:
   $ dart bin/ejemplos_completos.dart

2. Ejecutar prueba IMC:
   $ dart bin/prueba_imc.dart

3. Ejecutar tests:
   $ dart test
   o con Flutter:
   $ flutter test

4. Importar en tu código:
   import 'package:trabajos_dark/ejercicios/index.dart';

═══════════════════════════════════════════════════════════════════════════════

CONCEPTOS DE DART CUBIERTOS:

✅ Funciones y parámetros
✅ Clases y constructores
✅ Herencia (extends)
✅ Clases abstractas
✅ Polimorfismo
✅ Métodos de extensión (extension)
✅ Getters y setters
✅ Enums
✅ Genéricos
✅ Colecciones (List, Map, Set)
✅ Expresiones regulares (RegExp)
✅ Manejo de excepciones
✅ Future y async/await
✅ Streams y async*
✅ Manejo de nulos (null safety)
✅ Try-catch-finally
✅ Operadores ternarios
✅ Lambdas y funciones anónimas

═══════════════════════════════════════════════════════════════════════════════

ARCHIVOS AUXILIARES:

• EJERCICIOS.md   - Documentación detallada de todos los ejercicios
• pubspec.yaml    - Dependencias del proyecto
• analysis_options.yaml - Configuración de análisis

═══════════════════════════════════════════════════════════════════════════════

✨ Todos los 10 ejercicios han sido implementados correctamente
✨ Cada uno en un archivo separado para mejor organización
✨ Código documentado con comentarios explicativos
✨ Ejemplos de uso incluidos

═══════════════════════════════════════════════════════════════════════════════
*/

void main() {
  print('✅ Todos los 10 ejercicios están disponibles en lib/ejercicios/');
  print('📖 Ver EJERCICIOS.md para documentación completa');
  print('🚀 Ejecuta: dart bin/ejemplos_completos.dart');
}

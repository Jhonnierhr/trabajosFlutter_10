📋 RESUMEN: LOS 10 EJERCICIOS DE DART Y FLUTTER
═══════════════════════════════════════════════════════════════

✅ ARCHIVOS CREADOS EN lib/ejercicios/:

1. caluladora_imc.dart
   • Función: calcularIMC(peso, altura) → ResultadoIMC
   • Categorías automáticas según IMC
   • Validación de entrada

2. validador_contrasena.dart
   • Función: validarContrasena(pass) → ResultadoValidacion
   • Función: evaluarFortaleza(pass) → String
   • Validación con RegExp

3. lista_tareas.dart
   • Clases: Task, TodoList
   • Métodos CRUD completos
   • Filtros y búsqueda

4. conversor_temperaturas.dart
   • Enum: TipoTemperatura
   • Clase: ConversorTemperatura (métodos estáticos)
   • Clase: Temperatura (con conversiones)

5. analizador_texto.dart
   • Función: analizarTexto(texto) → ResultadoAnalisisTexto
   • Estadísticas completas del texto
   • Palabras más frecuentes

6. carrito_compras.dart
   • Clases: Producto, ItemCarrito, CarritoCompras
   • Gestión de precios, descuentos, impuestos
   • Método toString() para recibo

7. generador_fibonacci.dart
   • Clase: GeneradorFibonacci (métodos estáticos con Streams)
   • Clase: AnalizadorFibonacci
   • Async* para generación de secuencias

8. gestor_estudiantes.dart
   • Clase abstracta: Person
   • Clases: Student, Teacher (heredan de Person)
   • Clase: Classroom (gestiona ambos tipos)
   • Polimorfismo con métodos abstractos

9. sistema_biblioteca.dart
   • Clases: Book, Member, Prestamo, Library
   • Gestión completa de préstamos
   • Reportes de disponibilidad

10. simulador_api.dart
    • Clases: Usuario, Post, Comentario
    • Clase: APIException (excepción personalizada)
    • Clases: SimuladorAPI, ManejadorAPI, EjecutorPruebasAPI
    • Manejo de errores con try-catch

11. index.dart
    • Archivo de exportación central
    • Importa todos los ejercicios

═══════════════════════════════════════════════════════════════

📂 ESTRUCTURA DE CARPETAS:

trabajos_dark/
├── lib/
│   ├── main.dart (tu app Flutter)
│   └── ejercicios/
│       ├── caluladora_imc.dart ..................... ✅
│       ├── validador_contrasena.dart .............. ✅
│       ├── lista_tareas.dart ....................... ✅
│       ├── conversor_temperaturas.dart ............ ✅
│       ├── analizador_texto.dart .................. ✅
│       ├── carrito_compras.dart ................... ✅
│       ├── generador_fibonacci.dart ............... ✅
│       ├── gestor_estudiantes.dart ................ ✅
│       ├── sistema_biblioteca.dart ................ ✅
│       ├── simulador_api.dart ..................... ✅
│       └── index.dart .............................. ✅
│
├── bin/
│   ├── prueba_imc.dart (pruebas del ejercicio 1)
│   └── ejemplos_completos.dart (todos los ejercicios)
│
└── test/
    └── caluladora_imc_test.dart (pruebas unitarias)

═══════════════════════════════════════════════════════════════

🎯 CÓMO USAR:

En tu código Dart o Flutter, importa:

    import 'package:trabajos_dark/ejercicios/index.dart';

O importa específicamente lo que necesites:

    import 'package:trabajos_dark/ejercicios/caluladora_imc.dart';
    import 'package:trabajos_dark/ejercicios/lista_tareas.dart';
    // etc...

═══════════════════════════════════════════════════════════════

🧪 PRUEBAS:

Ejecutar todos los ejemplos:
    $ dart bin/ejemplos_completos.dart

Pruebas del IMC:
    $ dart bin/prueba_imc.dart

Pruebas unitarias:
    $ dart test

═══════════════════════════════════════════════════════════════

✨ CARACTERÍSTICAS INCLUIDAS:

✓ Documentación completa con comentarios
✓ Validación de datos de entrada
✓ Manejo de excepciones y errores
✓ Métodos toString() para debugging
✓ Métodos de utilidad adicionales
✓ Extensiones (ej: enums con propiedades)
✓ Clases con encapsulación
✓ Herencia y polimorfismo
✓ Streams y async/await
✓ Mapas y estadísticas

═══════════════════════════════════════════════════════════════

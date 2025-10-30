// /// Ejemplos y pruebas de todos los ejercicios
// import 'package:trabajos_dark/ejercicios/index.dart';

// void main() async {
//   print('╔════════════════════════════════════════════════════════╗');
//   print('║     10 EJERCICIOS DE DART Y FLUTTER                   ║');
//   print('╚════════════════════════════════════════════════════════╝');
//   print('');

//   // Ejercicio 1: Calculadora de IMC
//   print('═ EJERCICIO 1: CALCULADORA DE IMC ═');
//   final resultadoIMC = calcularIMC(70, 1.75);
//   print(resultadoIMC);
//   print('');

//   // Ejercicio 2: Validador de Contraseñas
//   print('═ EJERCICIO 2: VALIDADOR DE CONTRASEÑAS ═');
//   final validacion = validarContrasena('MyPassword123!');
//   print(validacion);
//   print('Fortaleza: ${evaluarFortaleza('MyPassword123!')}');
//   print('');

//   // Ejercicio 3: Lista de Tareas
//   print('═ EJERCICIO 3: LISTA DE TAREAS ═');
//   final todoList = TodoList();
//   todoList.agregarTarea('Estudiar Dart', 'Aprender conceptos avanzados');
//   todoList.agregarTarea('Hacer proyecto', 'Crear una app Flutter');
//   todoList.agregarTarea('Revisar código', 'Analizar el código escrito');
  
//   print('Tareas agregadas:');
//   for (var tarea in todoList.obtenerTareas()) {
//     print('  $tarea');
//   }
//   print('Estadísticas: ${todoList.obtenerEstadisticas()}');
//   print('');

//   // Ejercicio 4: Conversor de Temperaturas
//   print('═ EJERCICIO 4: CONVERSOR DE TEMPERATURAS ═');
//   final temp = Temperatura(25, TipoTemperatura.celsius);
//   print('Temperatura: $temp');
//   print('Equivalencias: ${temp.obtenerEquivalencias()}');
//   print('');

//   // Ejercicio 5: Analizador de Texto
//   print('═ EJERCICIO 5: ANALIZADOR DE TEXTO ═');
//   const textoAnalizar = 'Dart es un lenguaje de programación moderno y poderoso';
//   final analisis = analizarTexto(textoAnalizar);
//   print('Texto: "$textoAnalizar"');
//   print(analisis);

//   // Ejercicio 6: Carrito de Compras
//   print('═ EJERCICIO 6: CARRITO DE COMPRAS ═');
//   final carrito = CarritoCompras();
//   carrito.agregarProducto(Producto(nombre: 'Laptop', precio: 800), cantidad: 1);
//   carrito.agregarProducto(Producto(nombre: 'Mouse', precio: 25), cantidad: 2);
//   carrito.aplicarDescuento(10);
//   print(carrito);

//   // Ejercicio 7: Generador de Fibonacci
//   print('═ EJERCICIO 7: GENERADOR DE FIBONACCI ═');
//   print('Primeros 10 números de Fibonacci:');
//   final fibonacci = await GeneradorFibonacci.obtenerFibonacciHastaLimite(10);
//   print(fibonacci);
//   final stats = await AnalizadorFibonacci.obtenerEstadisticas(10);
//   print('Estadísticas: ${stats['suma']} (suma), ${stats['promedio'].toStringAsFixed(2)} (promedio)');
//   print('');

//   // Ejercicio 8: Gestor de Estudiantes
//   print('═ EJERCICIO 8: GESTOR DE ESTUDIANTES ═');
//   final profesor = Teacher(
//     nombre: 'Juan',
//     apellido: 'Martínez',
//     fechaNacimiento: DateTime(1980, 5, 15),
//     numeroEmpleado: 'P001',
//     experiencia: 10,
//   );
//   profesor.agregarAsignatura('Programación');

//   final aula = Classroom(nombreClase: 'Dart Avanzado', profesor: profesor);
//   final estudiante1 = Student(
//     nombre: 'Carlos',
//     apellido: 'López',
//     fechaNacimiento: DateTime(2005, 3, 20),
//     matricula: 'E001',
//     promedio: 4.5,
//   );
//   aula.agregarEstudiante(estudiante1);
//   print(aula.obtenerReporte());

//   // Ejercicio 9: Sistema de Biblioteca
//   print('═ EJERCICIO 9: SISTEMA DE BIBLIOTECA ═');
//   final biblioteca = Library(nombre: 'Biblioteca Central');
//   biblioteca.agregarLibro(Book(isbn: '001', titulo: 'Clean Code', autor: 'Robert Martin'));
//   biblioteca.agregarLibro(Book(isbn: '002', titulo: 'Design Patterns', autor: 'Gang of Four'));
  
//   final miembro = Member(nombre: 'Ana', apellido: 'García');
//   biblioteca.registrarMiembro(miembro);
//   biblioteca.realizarPrestamo(miembro.id, '001');
//   print(biblioteca.generarReporteDisponibilidad());

//   // Ejercicio 10: Simulador de API
//   print('═ EJERCICIO 10: SIMULADOR DE API ═');
//   await EjecutorPruebasAPI.pruebaObtenerUsuario(1);
//   await EjecutorPruebasAPI.pruebaEstadisticas();

//   print('╔════════════════════════════════════════════════════════╗');
//   print('║     ¡Todos los ejercicios completados!                ║');
//   print('╚════════════════════════════════════════════════════════╝');
// }

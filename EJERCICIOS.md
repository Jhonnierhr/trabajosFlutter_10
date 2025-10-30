# 10 Ejercicios de Dart y Flutter

Este proyecto contiene 10 ejercicios prácticos de programación en **Dart** que cubren conceptos como funciones, clases, herencia, async/await, streams y más.

## 📁 Estructura del Proyecto

```
lib/ejercicios/
├── 1. caluladora_imc.dart           # Calculadora de IMC
├── 2. validador_contrasena.dart     # Validador de Contraseñas
├── 3. lista_tareas.dart             # Lista de Tareas
├── 4. conversor_temperaturas.dart   # Conversor de Temperaturas
├── 5. analizador_texto.dart         # Analizador de Texto
├── 6. carrito_compras.dart          # Carrito de Compras
├── 7. generador_fibonacci.dart      # Generador de Fibonacci
├── 8. gestor_estudiantes.dart       # Gestor de Estudiantes
├── 9. sistema_biblioteca.dart       # Sistema de Biblioteca
├── 10. simulador_api.dart           # Simulador de API
└── index.dart                        # Índice de exportaciones
```

---

## 📋 Descripción de Ejercicios

### 1. **Calculadora de IMC** 📊
**Archivo:** `caluladora_imc.dart`

Calcula el Índice de Masa Corporal (IMC) dado el peso en kg y la altura en metros.

**Características:**
- Cálculo de IMC: `peso / (altura²)`
- Categorías: Bajo peso, Normal, Sobrepeso, Obesidad
- Validación de datos

```dart
final resultado = calcularIMC(70, 1.75);
print(resultado); // IMC: 22.86, Categoría: Normal
```

---

### 2. **Validador de Contraseñas** 🔐
**Archivo:** `validador_contrasena.dart`

Valida contraseñas según criterios de seguridad usando **RegExp**.

**Criterios:**
- Mínimo 8 caracteres
- Al menos una mayúscula
- Al menos una minúscula
- Al menos un número
- Al menos un carácter especial

```dart
final resultado = validarContrasena('MyPassword123!');
print(resultado); // Contraseña válida ✓
print(evaluarFortaleza('MyPassword123!')); // Fuerte
```

---

### 3. **Lista de Tareas** ✅
**Archivo:** `lista_tareas.dart`

Sistema de gestión de tareas con operaciones CRUD.

**Clases:**
- `Task`: Representa una tarea individual
- `TodoList`: Gestiona la colección de tareas

**Métodos principales:**
- `agregarTarea(titulo, descripcion)`
- `completarTarea(idTarea)`
- `eliminarTarea(idTarea)`
- `filtrarPorEstado(completada)`
- `buscar(palabra)`
- `obtenerEstadisticas()`

```dart
final todo = TodoList();
todo.agregarTarea('Estudiar', 'Aprender Dart');
todo.completarTarea(taskId);
print(todo.obtenerEstadisticas()); // {total: 1, completadas: 1, pendientes: 0}
```

---

### 4. **Conversor de Temperaturas** 🌡️
**Archivo:** `conversor_temperaturas.dart`

Conversiones bidireccionales entre Celsius, Fahrenheit y Kelvin.

**Características:**
- Enum `TipoTemperatura` para tipos de escala
- Conversiones directas e indirectas
- Clase `Temperatura` para almacenar valores
- Métodos de extensión para nombres

```dart
final temp = Temperatura(25, TipoTemperatura.celsius);
print(temp); // 25.00 °C
print(temp.obtenerEquivalencias());
// {Celsius: 25.00 °C, Fahrenheit: 77.00 °F, Kelvin: 298.15 K}
```

---

### 5. **Analizador de Texto** 📝
**Archivo:** `analizador_texto.dart`

Análisis estadístico de textos.

**Retorna:**
- Número de palabras
- Número de caracteres
- Número de vocales
- Número de consonantes
- Palabra más larga
- Longitud promedio de palabras
- Frecuencia de palabras

```dart
final resultado = analizarTexto('Dart es un lenguaje moderno');
print(resultado);
// Palabras: 5, Caracteres: 24, Vocales: 10, Consonantes: 12
```

---

### 6. **Carrito de Compras** 🛒
**Archivo:** `carrito_compras.dart`

Sistema de carrito con cálculo de totales, descuentos e impuestos.

**Clases:**
- `Producto`: Define un producto con nombre y precio
- `ItemCarrito`: Item en el carrito con cantidad
- `CarritoCompras`: Gestiona el carrito completo

**Métodos principales:**
- `agregarProducto(producto, cantidad)`
- `eliminarProducto(idProducto)`
- `aplicarDescuento(porcentaje)`
- `calcularSubtotal()`
- `calcularImpuestos()`
- `calcularTotal()`

```dart
final carrito = CarritoCompras();
carrito.agregarProducto(Producto(nombre: 'Laptop', precio: 800));
carrito.aplicarDescuento(10); // 10% descuento
print(carrito); // Recibo formateado
```

---

### 7. **Generador de Fibonacci** 🔢
**Archivo:** `generador_fibonacci.dart`

Generador de números Fibonacci usando **Streams** y `async*`.

**Características:**
- Generación con límite configurable
- Soporte para números grandes (BigInt)
- Generación con retraso (simula operaciones lentas)
- Filtrado de números (pares, mayores a valor, etc.)
- Estadísticas

```dart
// Primeros 10 números
final fibonacci = await GeneradorFibonacci.obtenerFibonacciHastaLimite(10);
print(fibonacci); // [0, 1, 1, 2, 3, 5, 8, 13, 21, 34]

// Stream directo
await for (final numero in GeneradorFibonacci.generarFibonacci(limite: 5)) {
  print(numero);
}
```

---

### 8. **Gestor de Estudiantes** 👥
**Archivo:** `gestor_estudiantes.dart`

Sistema con herencia y polimorfismo.

**Clases:**
- `Person` (abstracta): Clase base para personas
- `Student`: Estudiante que extiende Person
- `Teacher`: Profesor que extiende Person
- `Classroom`: Gestiona un aula con profesor y estudiantes

**Características:**
- Cálculo de edad
- Información detallada polimórfica
- Estadísticas de la clase
- Mejor y peor estudiante

```dart
final profesor = Teacher(nombre: 'Juan', ...);
final estudiante = Student(nombre: 'Carlos', matricula: 'E001', promedio: 4.5);
final aula = Classroom(nombreClase: 'Dart 101', profesor: profesor);
aula.agregarEstudiante(estudiante);
print(aula.obtenerReporte());
```

---

### 9. **Sistema de Biblioteca** 📚
**Archivo:** `sistema_biblioteca.dart`

Sistema completo de gestión de biblioteca.

**Clases:**
- `Book`: Libro con ISBN, título, autor
- `Member`: Miembro de la biblioteca
- `Prestamo`: Registro de préstamo/devolución
- `Library`: Gestiona todo

**Funcionalidades:**
- Búsqueda por título, autor, ISBN
- Gestión de préstamos y devoluciones
- Detección de libros atrasados
- Reportes de disponibilidad
- Estadísticas

```dart
final biblioteca = Library(nombre: 'Biblioteca Central');
biblioteca.agregarLibro(Book(isbn: '001', titulo: 'Clean Code', autor: 'Robert Martin'));

final miembro = Member(nombre: 'Ana', apellido: 'García');
biblioteca.registrarMiembro(miembro);
biblioteca.realizarPrestamo(miembro.id, '001');
biblioteca.realizarDevolucion(miembro.id, '001');

print(biblioteca.generarReporteDisponibilidad());
```

---

### 10. **Simulador de API** 🌐
**Archivo:** `simulador_api.dart`

Simulación de API con **Future** y **async/await**.

**Características:**
- Modelos: `Usuario`, `Post`, `Comentario`
- Simulación de retrasos de red
- Manejo de errores con `APIException`
- Operaciones asincrónicas encadenadas
- Procesamiento de datos relacionados

```dart
// Obtener usuario
final usuario = await SimuladorAPI.obtenerUsuario(1);

// Obtener información completa con posts y comentarios
final info = await ManejadorAPI.obtenerInfoUsuarioCompleta(1);

// Obtener estadísticas
final stats = await ManejadorAPI.obtenerEstadisticas();

// Manejo de errores
try {
  await SimuladorAPI.simularError();
} on APIException catch (e) {
  print('Error: $e');
}
```

---

## 🚀 Cómo Ejecutar

### Ejecutar ejemplos completos:
```bash
dart bin/ejemplos_completos.dart
```

### Ejecutar prueba IMC:
```bash
dart bin/prueba_imc.dart
```

### Ejecutar pruebas unitarias:
```bash
dart test
# o con Flutter
flutter test
```

---

## 📚 Conceptos Cubiertos

✅ Funciones y métodos
✅ Clases y objetos
✅ Herencia y polimorfismo
✅ Extensiones de clases
✅ Enums
✅ Excepciones personalizadas
✅ Colecciones (List, Map, Set)
✅ Expresiones regulares (RegExp)
✅ Future y async/await
✅ Streams y async*
✅ Validación de datos
✅ Manejo de errores

---

## 📖 Referencias

- [Documentación oficial de Dart](https://dart.dev)
- [Flutter Docs](https://flutter.dev)
- [Dart API Reference](https://api.dart.dev)

---

## ✨ Autor

Proyecto educativo creado para aprender Dart y Flutter.

**Fecha de creación:** Octubre 2025

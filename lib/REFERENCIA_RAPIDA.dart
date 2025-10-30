// 📋 REFERENCIA RÁPIDA DE CONTENIDOS

// ============================================================================
// 1️⃣ CALCULADORA DE IMC (caluladora_imc.dart)
// ============================================================================
// ├─ Clase: ResultadoIMC
// │  ├─ double imc
// │  ├─ String categoria
// │  └─ String toString()
// │
// └─ Función: ResultadoIMC calcularIMC(double peso, double altura)
//    └─ Categorías: Bajo peso, Normal, Sobrepeso, Obesidad

// ============================================================================
// 2️⃣ VALIDADOR DE CONTRASEÑAS (validador_contrasena.dart)
// ============================================================================
// ├─ Clase: ResultadoValidacion
// │  ├─ bool valida
// │  ├─ List<String> errores
// │  └─ String toString()
// │
// ├─ Función: ResultadoValidacion validarContrasena(String contrasena)
// │  └─ Valida: 8 caracteres, mayúscula, minúscula, número, especial
// │
// └─ Función: String evaluarFortaleza(String contrasena)
//    └─ Retorna: Débil, Media, Fuerte

// ============================================================================
// 3️⃣ LISTA DE TAREAS (lista_tareas.dart)
// ============================================================================
// ├─ Clase: Task
// │  ├─ String id
// │  ├─ String titulo
// │  ├─ String descripcion
// │  ├─ bool completada
// │  └─ DateTime fechaCreacion
// │
// └─ Clase: TodoList
//    ├─ List<Task> obtenerTareas()
//    ├─ void agregarTarea(String titulo, String descripcion)
//    ├─ bool completarTarea(String idTarea)
//    ├─ bool eliminarTarea(String idTarea)
//    ├─ List<Task> filtrarPorEstado(bool completada)
//    ├─ List<Task> obtenerCompletadas()
//    ├─ List<Task> obtenerPendientes()
//    ├─ List<Task> buscar(String palabra)
//    ├─ Map<String, int> obtenerEstadisticas()
//    └─ int limpiarCompletadas()

// ============================================================================
// 4️⃣ CONVERSOR DE TEMPERATURAS (conversor_temperaturas.dart)
// ============================================================================
// ├─ Enum: TipoTemperatura { celsius, fahrenheit, kelvin }
// │
// ├─ Extensión: TipoTemperaturaExtension
// │  ├─ String get nombre
// │  └─ String get abreviatura
// │
// ├─ Clase: ConversorTemperatura
// │  ├─ static double convertir(double valor, TipoTemperatura desde, hasta)
// │  ├─ static double celsiusAFahrenheit(double celsius)
// │  ├─ static double fahrenheitACelsius(double fahrenheit)
// │  ├─ static double celsiusAKelvin(double celsius)
// │  ├─ static double kelvinACelsius(double kelvin)
// │  ├─ static double fahrenheitAKelvin(double fahrenheit)
// │  └─ static double kelvinAFahrenheit(double kelvin)
// │
// └─ Clase: Temperatura
//    ├─ double valor
//    ├─ TipoTemperatura tipo
//    ├─ Temperatura convertir(TipoTemperatura nuevoTipo)
//    └─ Map<String, String> obtenerEquivalencias()

// ============================================================================
// 5️⃣ ANALIZADOR DE TEXTO (analizador_texto.dart)
// ============================================================================
// ├─ Clase: ResultadoAnalisisTexto
// │  ├─ int numPalabras
// │  ├─ int numCaracteres
// │  ├─ int numVocales
// │  ├─ int numConsonantes
// │  ├─ String palabraMasLarga
// │  ├─ int longitudPalabraMasLarga
// │  ├─ double longitudPromedioPalabra
// │  ├─ Map<String, int> frecuenciaPalabras
// │  └─ Map<String, dynamic> obtenerMapa()
// │
// ├─ Función: ResultadoAnalisisTexto analizarTexto(String texto)
// │
// └─ Función: List<MapEntry<String, int>> obtenerPalabrasMasFrecuentes(
//                String texto, {int cantidad = 5})

// ============================================================================
// 6️⃣ CARRITO DE COMPRAS (carrito_compras.dart)
// ============================================================================
// ├─ Clase: Producto
// │  ├─ String id
// │  ├─ String nombre
// │  ├─ double precio
// │  ├─ String descripcion
// │  └─ double precioConDescuento(double porcentajeDescuento)
// │
// ├─ Clase: ItemCarrito
// │  ├─ Producto producto
// │  ├─ int cantidad
// │  └─ double obtenerSubtotal()
// │
// └─ Clase: CarritoCompras
//    ├─ List<ItemCarrito> obtenerItems()
//    ├─ void agregarProducto(Producto producto, {int cantidad})
//    ├─ bool aumentarCantidad(String idProducto)
//    ├─ bool disminuirCantidad(String idProducto)
//    ├─ bool eliminarProducto(String idProducto)
//    ├─ void vaciar()
//    ├─ double calcularSubtotal()
//    ├─ void aplicarDescuento(double porcentaje)
//    ├─ void establecerTasaImpuesto(double tasa)
//    ├─ double calcularMontoDescuento()
//    ├─ double calcularSubtotalConDescuento()
//    ├─ double calcularImpuestos()
//    ├─ double calcularTotal()
//    └─ Map<String, dynamic> obtenerResumen()

// ============================================================================
// 7️⃣ GENERADOR FIBONACCI (generador_fibonacci.dart)
// ============================================================================
// ├─ Clase: GeneradorFibonacci
// │  ├─ static Stream<int> generarFibonacci({int? limite})
// │  ├─ static Stream<BigInt> generarFibonacciBigInt({int? limite})
// │  ├─ static Stream<int> generarFibonacciConRetraso({int? limite, Duration retraso})
// │  ├─ static Future<int> obtenerFibonaccibinPosicion(int posicion)
// │  ├─ static Future<List<int>> obtenerFibonacciHastaLimite(int cantidad)
// │  ├─ static Stream<int> generarFibonacciConFiltro({...})
// │  ├─ static Future<int> sumarPrimerosFibonacci(int cantidad)
// │  ├─ static Stream<int> obtenerFibonacciPares({int? limite})
// │  └─ static Stream<int> obtenerFibonacciMayorQue(int valor, {int? limite})
// │
// └─ Clase: AnalizadorFibonacci
//    ├─ static Future<void> procesarFibonacci({...})
//    └─ static Future<Map<String, dynamic>> obtenerEstadisticas(int cantidad)

// ============================================================================
// 8️⃣ GESTOR DE ESTUDIANTES (gestor_estudiantes.dart)
// ============================================================================
// ├─ Clase abstracta: Person
// │  ├─ String id
// │  ├─ String nombre
// │  ├─ String apellido
// │  ├─ DateTime fechaNacimiento
// │  ├─ int get edad
// │  ├─ String get nombreCompleto
// │  ├─ abstract String obtenerRol()
// │  └─ abstract String obtenerInformacion()
// │
// ├─ Clase: Student extends Person
// │  ├─ String matricula
// │  ├─ double promedio
// │  ├─ List<String> cursos
// │  ├─ void agregarCurso(String curso)
// │  └─ String obtenerEstadoAcademico()
// │
// ├─ Clase: Teacher extends Person
// │  ├─ String numeroEmpleado
// │  ├─ List<String> asignaturas
// │  ├─ int experiencia
// │  ├─ void agregarAsignatura(String asignatura)
// │  └─ String obtenerNivelExperiencia()
// │
// └─ Clase: Classroom
//    ├─ String nombreClase
//    ├─ Teacher profesor
//    ├─ List<Student> estudiantes
//    ├─ void agregarEstudiante(Student estudiante)
//    ├─ bool eliminarEstudiante(String idEstudiante)
//    ├─ double obtenerPromedioGeneral()
//    ├─ Student? obtenerMejorEstudiante()
//    ├─ Student? obtenerEstudianteMenorPromedio()
//    └─ String obtenerReporte()

// ============================================================================
// 9️⃣ SISTEMA DE BIBLIOTECA (sistema_biblioteca.dart)
// ============================================================================
// ├─ Clase: Book
// │  ├─ String isbn
// │  ├─ String titulo
// │  ├─ String autor
// │  ├─ bool disponible
// │  └─ DateTime? fechaUltimaActualizacion
// │
// ├─ Clase: Member
// │  ├─ String id
// │  ├─ String nombre
// │  ├─ String apellido
// │  ├─ List<Book> librosEmpresiados
// │  ├─ DateTime fechaRegistro
// │  ├─ String get nombreCompleto
// │  └─ int get cantidadLibrosEmpresiados
// │
// ├─ Clase: Prestamo
// │  ├─ String id
// │  ├─ Member miembro
// │  ├─ Book libro
// │  ├─ DateTime fechaPrestamo
// │  ├─ DateTime? fechaDevolucion
// │  ├─ bool get activo
// │  └─ int get diasSinDevolver
// │
// └─ Clase: Library
//    ├─ void agregarLibro(Book libro)
//    ├─ List<Book> buscarPorTitulo(String titulo)
//    ├─ List<Book> buscarPorAutor(String autor)
//    ├─ Book? buscarPorISBN(String isbn)
//    ├─ List<Book> obtenerLibrosDisponibles()
//    ├─ List<Book> obtenerLibrosNoDisponibles()
//    ├─ void registrarMiembro(Member miembro)
//    ├─ Member? buscarMiembro(String idMiembro)
//    ├─ bool realizarPrestamo(String idMiembro, String isbn)
//    ├─ bool realizarDevolucion(String idMiembro, String isbn)
//    ├─ List<Prestamo> obtenerPrestamosActivos(String idMiembro)
//    ├─ List<Prestamo> obtenerLibrosAtrasados({int diasLimite})
//    └─ String generarReporte Disponibilidad()

// ============================================================================
// 🔟 SIMULADOR DE API (simulador_api.dart)
// ============================================================================
// ├─ Clase: Usuario
// │  ├─ int id
// │  ├─ String nombre
// │  ├─ String email
// │  └─ String ciudad
// │
// ├─ Clase: Post
// │  ├─ int id
// │  ├─ int userId
// │  ├─ String titulo
// │  └─ String contenido
// │
// ├─ Clase: Comentario
// │  ├─ int id
// │  ├─ int postId
// │  ├─ String autor
// │  └─ String contenido
// │
// ├─ Clase: APIException
// │  ├─ String mensaje
// │  └─ int? codigoError
// │
// ├─ Clase: SimuladorAPI
// │  ├─ static Future<Usuario> obtenerUsuario(int id)
// │  ├─ static Future<List<Usuario>> obtenerTodosUsuarios()
// │  ├─ static Future<List<Post>> obtenerPostsUsuario(int userId)
// │  ├─ static Future<List<Post>> obtenerTodosPosts()
// │  ├─ static Future<List<Comentario>> obtenerComentariosPost(int postId)
// │  ├─ static Future<List<Comentario>> obtenerTodosComentarios()
// │  └─ static Future<void> simularError()
// │
// ├─ Clase: ManejadorAPI
// │  ├─ static Future<Map<String, dynamic>> obtenerInfoUsuarioCompleta(int userId)
// │  ├─ static Future<List<Map>> obtenerPostsConComentarios()
// │  └─ static Future<Map<String, dynamic>> obtenerEstadisticas()
// │
// └─ Clase: EjecutorPruebasAPI
//    ├─ static Future<void> pruebaObtenerUsuario(int id)
//    ├─ static Future<void> pruebaInfoUsuarioCompleta(int id)
//    ├─ static Future<void> pruebaEstadisticas()
//    └─ static Future<void> pruebaManejoDeerrores()

// ============================================================================
// EXPORTS (index.dart)
// ============================================================================
// export 'caluladora_imc.dart';
// export 'validador_contrasena.dart';
// export 'lista_tareas.dart';
// export 'conversor_temperaturas.dart';
// export 'analizador_texto.dart';
// export 'carrito_compras.dart';
// export 'generador_fibonacci.dart';
// export 'gestor_estudiantes.dart';
// export 'sistema_biblioteca.dart';
// export 'simulador_api.dart';

void main() {
  print('Ver este archivo para referencia rápida de clases y funciones');
  print('Toda la documentación en EJERCICIOS.md y RESUMEN.md');
}

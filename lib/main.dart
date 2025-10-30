import 'package:flutter/material.dart';
import 'package:trabajos_dark/ejercicios/index.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '10 Ejercicios de Dart',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const EjerciciosHome(),
    );
  }
}

class EjerciciosHome extends StatefulWidget {
  const EjerciciosHome({super.key});

  @override
  State<EjerciciosHome> createState() => _EjerciciosHomeState();
}

class _EjerciciosHomeState extends State<EjerciciosHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('10 Ejercicios de Dart'),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          // Ejercicio 1: IMC
          ExpansionTile(
            title: const Text('1️⃣ Calculadora de IMC'),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: EjercicioIMC(),
              ),
            ],
          ),
          // Ejercicio 2: Validador Contraseñas
          ExpansionTile(
            title: const Text('2️⃣ Validador de Contraseñas'),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: EjercicioValidador(),
              ),
            ],
          ),
          // Ejercicio 3: Lista Tareas
          ExpansionTile(
            title: const Text('3️⃣ Lista de Tareas'),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: EjercicioTareas(),
              ),
            ],
          ),
          // Ejercicio 4: Conversor Temperaturas
          ExpansionTile(
            title: const Text('4️⃣ Conversor de Temperaturas'),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: EjercicioTemperaturas(),
              ),
            ],
          ),
          // Ejercicio 5: Analizador Texto
          ExpansionTile(
            title: const Text('5️⃣ Analizador de Texto'),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: EjercicioAnalizador(),
              ),
            ],
          ),
          // Ejercicio 6: Carrito
          ExpansionTile(
            title: const Text('6️⃣ Carrito de Compras'),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: EjercicioCarrito(),
              ),
            ],
          ),
          // Ejercicio 7: Fibonacci
          ExpansionTile(
            title: const Text('7️⃣ Generador Fibonacci'),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: EjercicioFibonacci(),
              ),
            ],
          ),
          // Ejercicio 8: Estudiantes
          ExpansionTile(
            title: const Text('8️⃣ Gestor de Estudiantes'),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: EjercicioEstudiantes(),
              ),
            ],
          ),
          // Ejercicio 9: Biblioteca
          ExpansionTile(
            title: const Text('9️⃣ Sistema de Biblioteca'),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: EjercicioBiblioteca(),
              ),
            ],
          ),
          // Ejercicio 10: API
          ExpansionTile(
            title: const Text('🔟 Simulador de API'),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: EjercicioAPI(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// EJERCICIO 1: CALCULADORA DE IMC
// ═══════════════════════════════════════════════════════════════

class EjercicioIMC extends StatefulWidget {
  @override
  State<EjercicioIMC> createState() => _EjercicioIMCState();
}

class _EjercicioIMCState extends State<EjercicioIMC> {
  final pesoCtrl = TextEditingController(text: '70');
  final alturaCtrl = TextEditingController(text: '1.75');
  ResultadoIMC? resultado;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(controller: pesoCtrl, decoration: InputDecoration(label: Text('Peso (kg)'))),
        SizedBox(height: 10),
        TextField(controller: alturaCtrl, decoration: InputDecoration(label: Text('Altura (m)'))),
        SizedBox(height: 10),
        ElevatedButton(
          onPressed: () {
            setState(() {
              resultado = calcularIMC(double.parse(pesoCtrl.text), double.parse(alturaCtrl.text));
            });
          },
          child: Text('Calcular IMC'),
        ),
        if (resultado != null) ...[
          SizedBox(height: 15),
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(resultado.toString(), style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
        ]
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// EJERCICIO 2: VALIDADOR CONTRASEÑAS
// ═══════════════════════════════════════════════════════════════

class EjercicioValidador extends StatefulWidget {
  @override
  State<EjercicioValidador> createState() => _EjercicioValidadorState();
}

class _EjercicioValidadorState extends State<EjercicioValidador> {
  final passCtrl = TextEditingController();
  ResultadoValidacion? resultado;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: passCtrl,
          obscureText: true,
          decoration: InputDecoration(label: Text('Contraseña')),
          onChanged: (v) => setState(() {}),
        ),
        SizedBox(height: 10),
        if (passCtrl.text.isNotEmpty) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Fortaleza: ${evaluarFortaleza(passCtrl.text)}'),
              Text(validarContrasena(passCtrl.text).valida ? '✅ Válida' : '❌ Inválida'),
            ],
          ),
          SizedBox(height: 10),
          if (!validarContrasena(passCtrl.text).valida)
            Card(
              color: Colors.red[100],
              child: Padding(
                padding: EdgeInsets.all(8),
                child: Column(
                  children: validarContrasena(passCtrl.text).errores.map((e) => Text('• $e')).toList(),
                ),
              ),
            )
        ]
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// EJERCICIO 3: LISTA TAREAS
// ═══════════════════════════════════════════════════════════════

class EjercicioTareas extends StatefulWidget {
  @override
  State<EjercicioTareas> createState() => _EjercicioTareasState();
}

class _EjercicioTareasState extends State<EjercicioTareas> {
  final todo = TodoList();
  final tituloCtrl = TextEditingController();
  final descCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    todo.agregarTarea('Estudiar Dart', 'Aprender conceptos avanzados');
    todo.agregarTarea('Hacer proyecto', 'Crear una app Flutter');
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(controller: tituloCtrl, decoration: InputDecoration(label: Text('Título'))),
        TextField(controller: descCtrl, decoration: InputDecoration(label: Text('Descripción'))),
        SizedBox(height: 10),
        ElevatedButton(
          onPressed: () {
            setState(() {
              todo.agregarTarea(tituloCtrl.text, descCtrl.text);
              tituloCtrl.clear();
              descCtrl.clear();
            });
          },
          child: Text('Agregar Tarea'),
        ),
        SizedBox(height: 15),
        ...todo.obtenerTareas().map((t) => ListTile(
          title: Text(t.titulo),
          subtitle: Text(t.descripcion),
          trailing: Icon(t.completada ? Icons.check_circle : Icons.circle),
          onTap: () => setState(() => todo.completarTarea(t.id)),
          onLongPress: () => setState(() => todo.eliminarTarea(t.id)),
        )),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// EJERCICIO 4: CONVERSOR TEMPERATURAS
// ═══════════════════════════════════════════════════════════════

class EjercicioTemperaturas extends StatefulWidget {
  @override
  State<EjercicioTemperaturas> createState() => _EjercicioTemperaturasState();
}

class _EjercicioTemperaturasState extends State<EjercicioTemperaturas> {
  final valorCtrl = TextEditingController(text: '25');
  TipoTemperatura tipoOrigen = TipoTemperatura.celsius;
  Temperatura? temperatura;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(controller: valorCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(label: Text('Valor'))),
        SizedBox(height: 10),
        DropdownButton<TipoTemperatura>(
          value: tipoOrigen,
          items: TipoTemperatura.values.map((t) => DropdownMenuItem(value: t, child: Text(t.nombre))).toList(),
          onChanged: (v) => setState(() => tipoOrigen = v!),
        ),
        SizedBox(height: 10),
        ElevatedButton(
          onPressed: () {
            setState(() {
              temperatura = Temperatura(double.parse(valorCtrl.text), tipoOrigen);
            });
          },
          child: Text('Convertir'),
        ),
        if (temperatura != null) ...[
          SizedBox(height: 15),
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: temperatura!.obtenerEquivalencias().entries.map((e) => Text('${e.key}: ${e.value}')).toList(),
              ),
            ),
          ),
        ]
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// EJERCICIO 5: ANALIZADOR TEXTO
// ═══════════════════════════════════════════════════════════════

class EjercicioAnalizador extends StatefulWidget {
  @override
  State<EjercicioAnalizador> createState() => _EjercicioAnalizadorState();
}

class _EjercicioAnalizadorState extends State<EjercicioAnalizador> {
  final textoCtrl = TextEditingController(text: 'Dart es un lenguaje de programación moderno y poderoso');
  ResultadoAnalisisTexto? resultado;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: textoCtrl,
          maxLines: 3,
          decoration: InputDecoration(label: Text('Texto a analizar')),
          onChanged: (v) => setState(() {
            resultado = analizarTexto(v);
          }),
        ),
        if (resultado != null) ...[
          SizedBox(height: 15),
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Palabras: ${resultado!.numPalabras}'),
                  Text('Caracteres: ${resultado!.numCaracteres}'),
                  Text('Vocales: ${resultado!.numVocales}'),
                  Text('Consonantes: ${resultado!.numConsonantes}'),
                  Text('Palabra más larga: ${resultado!.palabraMasLarga}'),
                  Text('Promedio: ${resultado!.longitudPromedioPalabra.toStringAsFixed(2)}'),
                ],
              ),
            ),
          ),
        ]
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// EJERCICIO 6: CARRITO COMPRAS
// ═══════════════════════════════════════════════════════════════

class EjercicioCarrito extends StatefulWidget {
  @override
  State<EjercicioCarrito> createState() => _EjercicioCarritoState();
}

class _EjercicioCarritoState extends State<EjercicioCarrito> {
  final carrito = CarritoCompras();

  @override
  void initState() {
    super.initState();
    carrito.agregarProducto(Producto(nombre: 'Laptop', precio: 800), cantidad: 1);
    carrito.agregarProducto(Producto(nombre: 'Mouse', precio: 25), cantidad: 2);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...carrito.obtenerItems().map((item) => ListTile(
          title: Text(item.producto.nombre),
          subtitle: Text('\$${item.producto.precio} x ${item.cantidad}'),
          trailing: Text('\$${item.obtenerSubtotal().toStringAsFixed(2)}'),
        )),
        SizedBox(height: 15),
        Card(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Text('Subtotal: \$${carrito.calcularSubtotal().toStringAsFixed(2)}'),
                Text('Total: \$${carrito.calcularTotal().toStringAsFixed(2)}'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// EJERCICIO 7: FIBONACCI
// ═══════════════════════════════════════════════════════════════

class EjercicioFibonacci extends StatefulWidget {
  @override
  State<EjercicioFibonacci> createState() => _EjercicioFibonacciState();
}

class _EjercicioFibonacciState extends State<EjercicioFibonacci> {
  List<int> fibonacci = [];
  bool cargando = false;

  void generarFibonacci() async {
    setState(() => cargando = true);
    fibonacci = await GeneradorFibonacci.obtenerFibonacciHastaLimite(10);
    setState(() => cargando = false);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: generarFibonacci,
          child: Text('Generar Fibonacci (10)'),
        ),
        if (cargando) CircularProgressIndicator(),
        if (fibonacci.isNotEmpty) ...[
          SizedBox(height: 15),
          Text('Secuencia: ${fibonacci.join(", ")}'),
          SizedBox(height: 10),
          Text('Suma: ${fibonacci.fold(0, (a, b) => a + b)}'),
        ]
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// EJERCICIO 8: ESTUDIANTES
// ═══════════════════════════════════════════════════════════════

class EjercicioEstudiantes extends StatefulWidget {
  @override
  State<EjercicioEstudiantes> createState() => _EjercicioEstudiantesState();
}

class _EjercicioEstudiantesState extends State<EjercicioEstudiantes> {
  late Classroom aula;

  @override
  void initState() {
    super.initState();
    final profesor = Teacher(
      nombre: 'Juan',
      apellido: 'Martínez',
      fechaNacimiento: DateTime(1980, 5, 15),
      numeroEmpleado: 'P001',
      experiencia: 10,
    );
    aula = Classroom(nombreClase: 'Dart 101', profesor: profesor);
    aula.agregarEstudiante(Student(
      nombre: 'Carlos',
      apellido: 'López',
      fechaNacimiento: DateTime(2005, 3, 20),
      matricula: 'E001',
      promedio: 4.5,
    ));
    aula.agregarEstudiante(Student(
      nombre: 'Ana',
      apellido: 'García',
      fechaNacimiento: DateTime(2005, 7, 10),
      matricula: 'E002',
      promedio: 3.8,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Text('Profesor: ${aula.profesor.nombreCompleto}'),
                Text('Estudiantes: ${aula.estudiantes.length}'),
                Text('Promedio: ${aula.obtenerPromedioGeneral().toStringAsFixed(2)}'),
              ],
            ),
          ),
        ),
        SizedBox(height: 15),
        ...aula.estudiantes.map((e) => ListTile(
          title: Text(e.nombreCompleto),
          subtitle: Text('Promedio: ${e.promedio.toStringAsFixed(2)}'),
          trailing: Text(e.obtenerEstadoAcademico()),
        )),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// EJERCICIO 9: BIBLIOTECA
// ═══════════════════════════════════════════════════════════════

class EjercicioBiblioteca extends StatefulWidget {
  @override
  State<EjercicioBiblioteca> createState() => _EjercicioBibliotecaState();
}

class _EjercicioBibliotecaState extends State<EjercicioBiblioteca> {
  late Library biblioteca;

  @override
  void initState() {
    super.initState();
    biblioteca = Library(nombre: 'Mi Biblioteca');
    biblioteca.agregarLibro(Book(isbn: '001', titulo: 'Clean Code', autor: 'Robert Martin'));
    biblioteca.agregarLibro(Book(isbn: '002', titulo: 'Design Patterns', autor: 'Gang of Four'));
    biblioteca.agregarLibro(Book(isbn: '003', titulo: 'Dart Guide', autor: 'Official'));
  }

  @override
  Widget build(BuildContext context) {
    final librosDisponibles = biblioteca.obtenerLibrosDisponibles();
    return Column(
      children: [
        Card(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Text('Total: ${biblioteca.obtenerMiembros().length}'),
                Text('Disponibles: ${biblioteca.obtenerLibrosDisponibles().length}'),
              ],
            ),
          ),
        ),
        SizedBox(height: 15),
        ...librosDisponibles.map((libro) => ListTile(
          title: Text(libro.titulo),
          subtitle: Text(libro.autor),
          trailing: Icon(Icons.book_outlined),
        )),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// EJERCICIO 10: API
// ═══════════════════════════════════════════════════════════════

class EjercicioAPI extends StatefulWidget {
  @override
  State<EjercicioAPI> createState() => _EjercicioAPIState();
}

class _EjercicioAPIState extends State<EjercicioAPI> {
  String resultado = '';
  bool cargando = false;

  void simularAPI() async {
    setState(() => cargando = true);
    await Future.delayed(Duration(seconds: 1));
    setState(() {
      resultado = '''
✓ API simulada funcionando
Usuarios: 3
Posts: 3
Comentarios: 3

Datos de prueba cargados exitosamente.
''';
      cargando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: simularAPI,
          child: Text('Simular Llamada API'),
        ),
        if (cargando) CircularProgressIndicator(),
        if (resultado.isNotEmpty) ...[
          SizedBox(height: 15),
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(resultado, style: TextStyle(fontFamily: 'monospace')),
            ),
          ),
        ]
      ],
    );
  }
}

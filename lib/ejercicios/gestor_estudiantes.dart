/// Clase base Person
abstract class Person {
  final String id;
  final String nombre;
  final String apellido;
  final DateTime fechaNacimiento;

  Person({
    String? id,
    required this.nombre,
    required this.apellido,
    required this.fechaNacimiento,
  }) : id = id ?? DateTime.now().millisecondsSinceEpoch.toString();

  /// Calcula la edad de la persona
  int get edad {
    final ahora = DateTime.now();
    int edad = ahora.year - fechaNacimiento.year;
    if (ahora.month < fechaNacimiento.month ||
        (ahora.month == fechaNacimiento.month && ahora.day < fechaNacimiento.day)) {
      edad--;
    }
    return edad;
  }

  String get nombreCompleto => '$nombre $apellido';

  /// Método abstracto que debe implementar cada subclase
  String obtenerRol();

  /// Método abstracto para información detallada
  String obtenerInformacion();

  @override
  String toString() => '$nombreCompleto (${obtenerRol()}) - ${edad} años';
}

/// Clase Student que extiende Person
class Student extends Person {
  final String matricula;
  final double promedio;
  final List<String> cursos;

  Student({
    String? id,
    required String nombre,
    required String apellido,
    required DateTime fechaNacimiento,
    required this.matricula,
    this.promedio = 0.0,
    this.cursos = const [],
  }) : super(
    id: id,
    nombre: nombre,
    apellido: apellido,
    fechaNacimiento: fechaNacimiento,
  );

  /// Agrega un curso al estudiante
  void agregarCurso(String curso) {
    if (!cursos.contains(curso)) {
      cursos.add(curso);
    }
  }

  /// Retorna el estado académico
  String obtenerEstadoAcademico() {
    if (promedio >= 3.5) return 'Excelente';
    if (promedio >= 3.0) return 'Bueno';
    if (promedio >= 2.5) return 'Satisfactorio';
    return 'Necesita mejorar';
  }

  @override
  String obtenerRol() => 'Estudiante';

  @override
  String obtenerInformacion() {
    return '''
Información del Estudiante
─────────────────────────
Nombre: $nombreCompleto
ID: $id
Matrícula: $matricula
Edad: $edad años
Promedio: ${promedio.toStringAsFixed(2)}
Estado: ${obtenerEstadoAcademico()}
Cursos: ${cursos.isEmpty ? 'Ninguno' : cursos.join(', ')}
    ''';
  }
}

/// Clase Teacher que extiende Person
class Teacher extends Person {
  final String numeroEmpleado;
  final List<String> asignaturas;
  final int experiencia; // En años

  Teacher({
    String? id,
    required String nombre,
    required String apellido,
    required DateTime fechaNacimiento,
    required this.numeroEmpleado,
    this.asignaturas = const [],
    this.experiencia = 0,
  }) : super(
    id: id,
    nombre: nombre,
    apellido: apellido,
    fechaNacimiento: fechaNacimiento,
  );

  /// Agrega una asignatura que imparte
  void agregarAsignatura(String asignatura) {
    if (!asignaturas.contains(asignatura)) {
      asignaturas.add(asignatura);
    }
  }

  /// Calcula el nivel de experiencia
  String obtenerNivelExperiencia() {
    if (experiencia >= 10) return 'Experto';
    if (experiencia >= 5) return 'Experimentado';
    if (experiencia >= 2) return 'En desarrollo';
    return 'Principiante';
  }

  @override
  String obtenerRol() => 'Profesor';

  @override
  String obtenerInformacion() {
    return '''
Información del Profesor
────────────────────────
Nombre: $nombreCompleto
ID: $id
Número de Empleado: $numeroEmpleado
Edad: $edad años
Experiencia: $experiencia años (${obtenerNivelExperiencia()})
Asignaturas: ${asignaturas.isEmpty ? 'Ninguna' : asignaturas.join(', ')}
    ''';
  }
}

/// Clase Classroom que gestiona estudiantes y profesores
class Classroom {
  final String nombreClase;
  final Teacher profesor;
  final List<Student> estudiantes = [];

  Classroom({
    required this.nombreClase,
    required this.profesor,
  });

  /// Agrega un estudiante a la clase
  void agregarEstudiante(Student estudiante) {
    if (!estudiantes.contains(estudiante)) {
      estudiantes.add(estudiante);
    }
  }

  /// Elimina un estudiante de la clase
  bool eliminarEstudiante(String idEstudiante) {
    final antes = estudiantes.length;
    estudiantes.removeWhere((e) => e.id == idEstudiante);
    return estudiantes.length < antes;
  }

  /// Obtiene el promedio general de la clase
  double obtenerPromedioGeneral() {
    if (estudiantes.isEmpty) return 0.0;
    double suma = estudiantes.fold(0.0, (total, est) => total + est.promedio);
    return suma / estudiantes.length;
  }

  /// Obtiene el estudiante con mejor promedio
  Student? obtenerMejorEstudiante() {
    if (estudiantes.isEmpty) return null;
    return estudiantes.reduce((a, b) => a.promedio > b.promedio ? a : b);
  }

  /// Obtiene el estudiante con peor promedio
  Student? obtenerEstudianteMenorPromedio() {
    if (estudiantes.isEmpty) return null;
    return estudiantes.reduce((a, b) => a.promedio < b.promedio ? a : b);
  }

  /// Obtiene reporte general de la clase
  String obtenerReporte() {
    final mejorEstudiante = obtenerMejorEstudiante();
    final menorPromedio = obtenerEstudianteMenorPromedio();

    return '''
╔═══════════════════════════════════╗
║     REPORTE DE LA CLASE           ║
╠═══════════════════════════════════╣
║ Clase: $nombreClase
║ Profesor: ${profesor.nombreCompleto}
║ Total de Estudiantes: ${estudiantes.length}
║ Promedio General: ${obtenerPromedioGeneral().toStringAsFixed(2)}
║ Mejor Estudiante: ${mejorEstudiante?.nombreCompleto ?? 'N/A'} (${mejorEstudiante?.promedio.toStringAsFixed(2) ?? 'N/A'})
║ Menor Promedio: ${menorPromedio?.nombreCompleto ?? 'N/A'} (${menorPromedio?.promedio.toStringAsFixed(2) ?? 'N/A'})
╚═══════════════════════════════════╝
    ''';
  }

  /// Imprime información detallada de todos
  @override
  String toString() {
    final buffer = StringBuffer();
    buffer.writeln(profesor.obtenerInformacion());
    buffer.writeln('\nEstudiantes:');
    for (var est in estudiantes) {
      buffer.writeln('  • $est');
    }
    return buffer.toString();
  }
}

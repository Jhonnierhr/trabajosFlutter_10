/// Representa un libro en la biblioteca
class Book {
  final String isbn;
  final String titulo;
  final String autor;
  bool disponible;
  DateTime? fechaUltimaActualizacion;

  Book({
    required this.isbn,
    required this.titulo,
    required this.autor,
    this.disponible = true,
  }) : fechaUltimaActualizacion = DateTime.now();

  @override
  String toString() =>
      '$titulo - $autor${disponible ? ' [Disponible]' : ' [No disponible]'}';
}

/// Representa un miembro de la biblioteca
class Member {
  final String id;
  final String nombre;
  final String apellido;
  final List<Book> librosEmpresiados = [];
  final DateTime fechaRegistro;

  Member({
    String? id,
    required this.nombre,
    required this.apellido,
  })  : id = id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        fechaRegistro = DateTime.now();

  String get nombreCompleto => '$nombre $apellido';

  int get cantidadLibrosEmpresiados => librosEmpresiados.length;

  @override
  String toString() => '$nombreCompleto (ID: $id) - $cantidadLibrosEmpresiados libros';
}

/// Registro de préstamo
class Prestamo {
  final String id;
  final Member miembro;
  final Book libro;
  final DateTime fechaPrestamo;
  DateTime? fechaDevolucion;

  Prestamo({
    String? id,
    required this.miembro,
    required this.libro,
  })  : id = id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        fechaPrestamo = DateTime.now();

  bool get activo => fechaDevolucion == null;

  int get diasSinDevolver {
    if (!activo) return 0;
    return DateTime.now().difference(fechaPrestamo).inDays;
  }

  @override
  String toString() =>
      '${libro.titulo} - ${miembro.nombreCompleto} (${fechaPrestamo.toString().split(' ')[0]})';
}

/// Biblioteca - Gestiona libros y préstamos
class Library {
  final String nombre;
  final List<Book> _libros = [];
  final List<Member> _miembros = [];
  final List<Prestamo> _prestamos = [];

  Library({required this.nombre});

  // ===== LIBROS =====

  /// Agrega un libro a la biblioteca
  void agregarLibro(Book libro) {
    if (!_libros.any((l) => l.isbn == libro.isbn)) {
      _libros.add(libro);
    }
  }

  /// Busca libros por título
  List<Book> buscarPorTitulo(String titulo) {
    return _libros
        .where((l) =>
            l.titulo.toLowerCase().contains(titulo.toLowerCase()))
        .toList();
  }

  /// Busca libros por autor
  List<Book> buscarPorAutor(String autor) {
    return _libros
        .where((l) =>
            l.autor.toLowerCase().contains(autor.toLowerCase()))
        .toList();
  }

  /// Busca un libro por ISBN
  Book? buscarPorISBN(String isbn) {
    try {
      return _libros.firstWhere((l) => l.isbn == isbn);
    } catch (e) {
      return null;
    }
  }

  /// Obtiene libros disponibles
  List<Book> obtenerLibrosDisponibles() {
    return _libros.where((l) => l.disponible).toList();
  }

  /// Obtiene libros NO disponibles
  List<Book> obtenerLibrosNoDisponibles() {
    return _libros.where((l) => !l.disponible).toList();
  }

  // ===== MIEMBROS =====

  /// Registra un nuevo miembro
  void registrarMiembro(Member miembro) {
    if (!_miembros.any((m) => m.id == miembro.id)) {
      _miembros.add(miembro);
    }
  }

  /// Busca un miembro por ID
  Member? buscarMiembro(String idMiembro) {
    try {
      return _miembros.firstWhere((m) => m.id == idMiembro);
    } catch (e) {
      return null;
    }
  }

  /// Obtiene todos los miembros
  List<Member> obtenerMiembros() => List.from(_miembros);

  // ===== PRÉSTAMOS =====

  /// Realiza un préstamo de un libro
  bool realizarPrestamo(String idMiembro, String isbn) {
    final miembro = buscarMiembro(idMiembro);
    final libro = buscarPorISBN(isbn);

    if (miembro == null || libro == null || !libro.disponible) {
      return false;
    }

    libro.disponible = false;
    miembro.librosEmpresiados.add(libro);
    _prestamos.add(Prestamo(miembro: miembro, libro: libro));

    return true;
  }

  /// Realiza la devolución de un libro
  bool realizarDevolucion(String idMiembro, String isbn) {
    final miembro = buscarMiembro(idMiembro);
    final libro = buscarPorISBN(isbn);

    if (miembro == null || libro == null) {
      return false;
    }

    // Buscar el préstamo activo
    try {
      final prestamo =
          _prestamos.firstWhere((p) => p.miembro.id == idMiembro && p.libro.isbn == isbn && p.activo);
      prestamo.fechaDevolucion = DateTime.now();
      libro.disponible = true;
      miembro.librosEmpresiados.removeWhere((l) => l.isbn == isbn);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Obtiene los préstamos activos de un miembro
  List<Prestamo> obtenerPrestamosActivos(String idMiembro) {
    return _prestamos
        .where((p) => p.miembro.id == idMiembro && p.activo)
        .toList();
  }

  /// Obtiene todos los préstamos
  List<Prestamo> obtenerTodosPrestamos() => List.from(_prestamos);

  /// Obtiene los libros atrasados (más de 14 días sin devolver)
  List<Prestamo> obtenerLibrosAtrasados({int diasLimite = 14}) {
    return _prestamos
        .where((p) => p.activo && p.diasSinDevolver > diasLimite)
        .toList();
  }

  // ===== REPORTES =====

  /// Genera reporte de disponibilidad
  String generarReporteDisponibilidad() {
    final librosDisponibles = obtenerLibrosDisponibles();
    final buffer = StringBuffer();

    buffer.writeln('╔════════════════════════════════════════╗');
    buffer.writeln('║   REPORTE DE DISPONIBILIDAD            ║');
    buffer.writeln('╠════════════════════════════════════════╣');
    buffer.writeln('║ Biblioteca: $nombre');
    buffer.writeln('║ Total de Libros: ${_libros.length}');
    buffer.writeln('║ Disponibles: ${librosDisponibles.length}');
    buffer.writeln('║ No Disponibles: ${_libros.length - librosDisponibles.length}');
    buffer.writeln('╠════════════════════════════════════════╣');

    for (var libro in librosDisponibles.take(10)) {
      buffer.writeln('║ ✓ ${libro.titulo.padRight(36)} ║');
    }

    if (librosDisponibles.length > 10) {
      buffer.writeln('║ ... y ${librosDisponibles.length - 10} más');
    }

    buffer.writeln('╚════════════════════════════════════════╝');
    return buffer.toString();
  }

  /// Genera reporte general
  String generarReporteGeneral() {
    final buffer = StringBuffer();

    buffer.writeln('╔════════════════════════════════════════╗');
    buffer.writeln('║      REPORTE GENERAL - $nombre');
    buffer.writeln('╠════════════════════════════════════════╣');
    buffer.writeln('║ Total de Libros: ${_libros.length}');
    buffer.writeln('║ Libros Disponibles: ${obtenerLibrosDisponibles().length}');
    buffer.writeln('║ Miembros Registrados: ${_miembros.length}');
    buffer.writeln('║ Préstamos Activos: ${_prestamos.where((p) => p.activo).length}');
    buffer.writeln('║ Libros Atrasados: ${obtenerLibrosAtrasados().length}');
    buffer.writeln('╚════════════════════════════════════════╝');

    return buffer.toString();
  }

  /// Imprime información de la biblioteca
  @override
  String toString() => generarReporteGeneral();
}

/// Representa una tarea individual
class Task {
  final String id;
  final String titulo;
  final String descripcion;
  bool completada;
  final DateTime fechaCreacion;

  Task({
    required this.titulo,
    required this.descripcion,
    this.completada = false,
    String? id,
    DateTime? fechaCreacion,
  })  : id = id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        fechaCreacion = fechaCreacion ?? DateTime.now();

  @override
  String toString() {
    String estado = completada ? '✓' : '○';
    return '$estado [$titulo] - $descripcion';
  }
}

/// Gestiona una lista de tareas
class TodoList {
  final List<Task> _tareas = [];

  /// Obtiene todas las tareas
  List<Task> obtenerTareas() => List.from(_tareas);

  /// Agrega una nueva tarea
  void agregarTarea(String titulo, String descripcion) {
    _tareas.add(Task(titulo: titulo, descripcion: descripcion));
  }

  /// Marca una tarea como completada
  bool completarTarea(String idTarea) {
    try {
      final tarea = _tareas.firstWhere((t) => t.id == idTarea);
      tarea.completada = true;
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Elimina una tarea
  bool eliminarTarea(String idTarea) {
    final tareaAnterior = _tareas.length;
    _tareas.removeWhere((t) => t.id == idTarea);
    return _tareas.length < tareaAnterior;
  }

  /// Filtra tareas por estado de completitud
  List<Task> filtrarPorEstado(bool completada) {
    return _tareas.where((t) => t.completada == completada).toList();
  }

  /// Obtiene tareas completadas
  List<Task> obtenerCompletadas() => filtrarPorEstado(true);

  /// Obtiene tareas pendientes
  List<Task> obtenerPendientes() => filtrarPorEstado(false);

  /// Busca tareas por palabra clave
  List<Task> buscar(String palabra) {
    return _tareas
        .where((t) =>
            t.titulo.toLowerCase().contains(palabra.toLowerCase()) ||
            t.descripcion.toLowerCase().contains(palabra.toLowerCase()))
        .toList();
  }

  /// Retorna estadísticas de la lista
  Map<String, int> obtenerEstadisticas() {
    return {
      'total': _tareas.length,
      'completadas': obtenerCompletadas().length,
      'pendientes': obtenerPendientes().length,
    };
  }

  /// Limpia todas las tareas completadas
  int limpiarCompletadas() {
    int cantidad = _tareas.length;
    _tareas.removeWhere((t) => t.completada);
    return cantidad - _tareas.length;
  }
}

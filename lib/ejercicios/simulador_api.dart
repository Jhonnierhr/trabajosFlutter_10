// /// Modelo de Usuario
// class Usuario {
//   final int id;
//   final String nombre;
//   final String email;
//   final String ciudad;

//   Usuario({
//     required this.id,
//     required this.nombre,
//     required this.email,
//     required this.ciudad,
//   });

//   @override
//   String toString() => 'Usuario($nombre, $email, $ciudad)';
// }

// /// Modelo de Post
// class Post {
//   final int id;
//   final int userId;
//   final String titulo;
//   final String contenido;

//   Post({
//     required this.id,
//     required this.userId,
//     required this.titulo,
//     required this.contenido,
//   });

//   @override
//   String toString() => 'Post($titulo por Usuario $userId)';
// }

// /// Modelo de Comentario
// class Comentario {
//   final int id;
//   final int postId;
//   final String autor;
//   final String contenido;

//   Comentario({
//     required this.id,
//     required this.postId,
//     required this.autor,
//     required this.contenido,
//   });

//   @override
//   String toString() => 'Comentario($autor en Post $postId)';
// }

// /// Excepción personalizada para errores de API
// class APIException implements Exception {
//   final String mensaje;
//   final int? codigoError;

//   APIException(this.mensaje, [this.codigoError]);

//   @override
//   String toString() =>
//       'Error API${codigoError != null ? ' ($codigoError)' : ''}: $mensaje';
// }

// /// Simulador de API con Future
// class SimuladorAPI {
//   // Datos simulados
//   static final List<Usuario> _usuariosDb = [
//     Usuario(id: 1, nombre: 'Juan Pérez', email: 'juan@example.com', ciudad: 'Madrid'),
//     Usuario(id: 2, nombre: 'María García', email: 'maria@example.com', ciudad: 'Barcelona'),
//     Usuario(id: 3, nombre: 'Carlos López', email: 'carlos@example.com', ciudad: 'Valencia'),
//   ];

//   static final List<Post> _postsDb = [
//     Post(id: 1, userId: 1, titulo: 'Mi primer post', contenido: 'Este es mi primer post en la plataforma'),
//     Post(id: 2, userId: 1, titulo: 'Dart es genial', contenido: 'Me encanta programar con Dart'),
//     Post(id: 3, userId: 2, titulo: 'Flutter tutorial', contenido: 'Hoy aprendí a usar Flutter'),
//   ];

//   static final List<Comentario> _comentariosDb = [
//     Comentario(id: 1, postId: 1, autor: 'María', contenido: 'Bienvenido a la comunidad!'),
//     Comentario(id: 2, postId: 1, autor: 'Carlos', contenido: 'Excelente primer post'),
//     Comentario(id: 3, postId: 2, autor: 'Carlos', contenido: 'Totalmente de acuerdo!'),
//   ];

//   /// Obtiene un usuario por ID
//   static Future<Usuario> obtenerUsuario(int id) async {
//     // Simular retraso de red
//     await Future.delayed(const Duration(milliseconds: 500));

//     final usuario = _usuariosDb.firstWhere(
//       (u) => u.id == id,
//       orElse: () => throw APIException('Usuario no encontrado', 404),
//     );

//     return usuario;
//   }

//   /// Obtiene todos los usuarios
//   static Future<List<Usuario>> obtenerTodosUsuarios() async {
//     await Future.delayed(const Duration(milliseconds: 700));
//     return List.from(_usuariosDb);
//   }

//   /// Obtiene posts de un usuario
//   static Future<List<Post>> obtenerPostsUsuario(int userId) async {
//     await Future.delayed(const Duration(milliseconds: 600));

//     final usuario = await obtenerUsuario(userId);
//     final posts = _postsDb.where((p) => p.userId == userId).toList();

//     if (posts.isEmpty) {
//       throw APIException('No hay posts para este usuario', 404);
//     }

//     return posts;
//   }

//   /// Obtiene todos los posts
//   static Future<List<Post>> obtenerTodosPosts() async {
//     await Future.delayed(const Duration(milliseconds: 800));
//     return List.from(_postsDb);
//   }

//   /// Obtiene comentarios de un post
//   static Future<List<Comentario>> obtenerComentariosPost(int postId) async {
//     await Future.delayed(const Duration(milliseconds: 550));

//     // Verificar que el post exista
//     _postsDb.firstWhere(
//       (p) => p.id == postId,
//       orElse: () => throw APIException('Post no encontrado', 404),
//     );

//     final comentarios = _comentariosDb.where((c) => c.postId == postId).toList();
//     return comentarios;
//   }

//   /// Obtiene todos los comentarios
//   static Future<List<Comentario>> obtenerTodosComentarios() async {
//     await Future.delayed(const Duration(milliseconds: 900));
//     return List.from(_comentariosDb);
//   }

//   /// Simula una solicitud fallida (error de conexión)
//   static Future<void> simularError() async {
//     await Future.delayed(const Duration(milliseconds: 400));
//     throw APIException('Error de conexión con el servidor', 500);
//   }
// }

// /// Manejador de API con manejo de errores
// class ManejadorAPI {
//   /// Obtiene información completa de un usuario con sus posts y comentarios
//   static Future<Map<String, dynamic>> obtenerInfoUsuarioCompleta(int userId) async {
//     try {
//       final usuario = await SimuladorAPI.obtenerUsuario(userId);
//       final posts = await SimuladorAPI.obtenerPostsUsuario(userId);

//       // Obtener comentarios para cada post
//       final comentariosPorPost = <int, List<Comentario>>{};
//       for (var post in posts) {
//         comentariosPorPost[post.id] = await SimuladorAPI.obtenerComentariosPost(post.id);
//       }

//       return {
//         'usuario': usuario,
//         'posts': posts,
//         'comentarios_por_post': comentariosPorPost,
//         'total_posts': posts.length,
//         'total_comentarios': comentariosPorPost.values.fold(0, (sum, list) => sum + list.length),
//       };
//     } on APIException catch (e) {
//       rethrow;
//     } catch (e) {
//       throw APIException('Error inesperado: $e', 500);
//     }
//   }

//   /// Obtiene posts con sus comentarios
//   static Future<List<Map<String, dynamic>>> obtenerPostsConComentarios() async {
//     try {
//       final posts = await SimuladorAPI.obtenerTodosPosts();
//       final resultado = <Map<String, dynamic>>[];

//       for (var post in posts) {
//         final comentarios = await SimuladorAPI.obtenerComentariosPost(post.id);
//         resultado.add({
//           'post': post,
//           'comentarios': comentarios,
//         });
//       }

//       return resultado;
//     } on APIException {
//       rethrow;
//     } catch (e) {
//       throw APIException('Error obteniendo posts: $e', 500);
//     }
//   }

//   /// Obtiene estadísticas generales
//   static Future<Map<String, dynamic>> obtenerEstadisticas() async {
//     try {
//       final usuarios = await SimuladorAPI.obtenerTodosUsuarios();
//       final posts = await SimuladorAPI.obtenerTodosPosts();
//       final comentarios = await SimuladorAPI.obtenerTodosComentarios();

//       return {
//         'total_usuarios': usuarios.length,
//         'total_posts': posts.length,
//         'total_comentarios': comentarios.length,
//         'posts_por_usuario': posts.length / usuarios.length,
//         'comentarios_por_post': posts.isNotEmpty ? comentarios.length / posts.length : 0,
//       };
//     } on APIException {
//       rethrow;
//     } catch (e) {
//       throw APIException('Error obteniendo estadísticas: $e', 500);
//     }
//   }
// }

// /// Ejecutor de pruebas con manejo completo de errores
// class EjecutorPruebasAPI {
//   /// Prueba obtener un usuario
//   static Future<void> pruebaObtenerUsuario(int id) async {
//     try {
//       print('Obteniendo usuario con ID: $id...');
//       final usuario = await SimuladorAPI.obtenerUsuario(id);
//       print('✓ Usuario obtenido: $usuario\n');
//     } on APIException catch (e) {
//       print('✗ Error: $e\n');
//     } catch (e) {
//       print('✗ Error inesperado: $e\n');
//     }
//   }

//   /// Prueba obtener información completa de un usuario
//   static Future<void> pruebaInfoUsuarioCompleta(int id) async {
//     try {
//       print('Obteniendo información completa del usuario $id...');
//       final info = await ManejadorAPI.obtenerInfoUsuarioCompleta(id);
//       print('✓ Información obtenida:');
//       print('  Usuario: ${info['usuario']}');
//       print('  Posts: ${info['total_posts']}');
//       print('  Comentarios totales: ${info['total_comentarios']}\n');
//     } on APIException catch (e) {
//       print('✗ Error: $e\n');
//     } catch (e) {
//       print('✗ Error inesperado: $e\n');
//     }
//   }

//   /// Prueba obtener estadísticas
//   static Future<void> pruebaEstadisticas() async {
//     try {
//       print('Obteniendo estadísticas...');
//       final stats = await ManejadorAPI.obtenerEstadisticas();
//       print('✓ Estadísticas:');
//       for (var entry in stats.entries) {
//         print('  ${entry.key}: ${entry.value}');
//       }
//       print('');
//     } on APIException catch (e) {
//       print('✗ Error: $e\n');
//     } catch (e) {
//       print('✗ Error inesperado: $e\n');
//     }
//   }

//   /// Prueba manejo de errores
//   static Future<void> pruebaManejoDeerrores() async {
//     try {
//       print('Simulando error...');
//       await SimuladorAPI.simularError();
//     } on APIException catch (e) {
//       print('✓ Error capturado correctamente: $e\n');
//     } catch (e) {
//       print('✗ Error inesperado: $e\n');
//     }
//   }
// }

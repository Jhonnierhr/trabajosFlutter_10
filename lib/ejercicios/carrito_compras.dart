/// Representa un producto
class Producto {
  final String id;
  final String nombre;
  final double precio;
  final String descripcion;

  Producto({
    String? id,
    required this.nombre,
    required this.precio,
    this.descripcion = '',
  }) : id = id ?? DateTime.now().millisecondsSinceEpoch.toString();

  @override
  String toString() => '$nombre - \$$precio';

  /// Calcula el precio con descuento
  double precioConDescuento(double porcentajeDescuento) {
    return precio * (1 - porcentajeDescuento / 100);
  }
}

/// Representa un item en el carrito
class ItemCarrito {
  final Producto producto;
  int cantidad;

  ItemCarrito({
    required this.producto,
    this.cantidad = 1,
  });

  /// Calcula el subtotal del item
  double obtenerSubtotal() => producto.precio * cantidad;

  @override
  String toString() => '${producto.nombre} x$cantidad = \$${obtenerSubtotal().toStringAsFixed(2)}';
}

/// Carrito de compras con cálculo de totales e impuestos
class CarritoCompras {
  final List<ItemCarrito> _items = [];
  double _tasaImpuesto = 0.16; // 16% por defecto
  double _descuentoGlobal = 0; // Descuento porcentual global

  /// Obtiene todos los items del carrito
  List<ItemCarrito> obtenerItems() => List.from(_items);

  /// Agrega un producto al carrito
  void agregarProducto(Producto producto, {int cantidad = 1}) {
    // Verificar si el producto ya existe
    try {
      final item = _items.firstWhere((i) => i.producto.id == producto.id);
      item.cantidad += cantidad;
    } catch (e) {
      // Si no existe, agregarlo
      _items.add(ItemCarrito(producto: producto, cantidad: cantidad));
    }
  }

  /// Aumenta la cantidad de un producto
  bool aumentarCantidad(String idProducto) {
    try {
      final item = _items.firstWhere((i) => i.producto.id == idProducto);
      item.cantidad++;
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Disminuye la cantidad de un producto
  bool disminuirCantidad(String idProducto) {
    try {
      final item = _items.firstWhere((i) => i.producto.id == idProducto);
      if (item.cantidad > 1) {
        item.cantidad--;
        return true;
      } else {
        return eliminarProducto(idProducto);
      }
    } catch (e) {
      return false;
    }
  }

  /// Elimina un producto del carrito
  bool eliminarProducto(String idProducto) {
    final antes = _items.length;
    _items.removeWhere((i) => i.producto.id == idProducto);
    return _items.length < antes;
  }

  /// Vacía el carrito
  void vaciar() => _items.clear();

  /// Calcula el subtotal (sin descuentos ni impuestos)
  double calcularSubtotal() {
    return _items.fold(0.0, (total, item) => total + item.obtenerSubtotal());
  }

  /// Establece el descuento global en porcentaje
  void aplicarDescuento(double porcentaje) {
    if (porcentaje >= 0 && porcentaje <= 100) {
      _descuentoGlobal = porcentaje;
    }
  }

  /// Establece la tasa de impuesto
  void establecerTasaImpuesto(double tasa) {
    if (tasa >= 0) {
      _tasaImpuesto = tasa;
    }
  }

  /// Calcula el monto del descuento
  double calcularMontoDescuento() {
    return calcularSubtotal() * (_descuentoGlobal / 100);
  }

  /// Calcula el subtotal después del descuento
  double calcularSubtotalConDescuento() {
    return calcularSubtotal() - calcularMontoDescuento();
  }

  /// Calcula el monto de impuestos
  double calcularImpuestos() {
    return calcularSubtotalConDescuento() * _tasaImpuesto;
  }

  /// Calcula el total final
  double calcularTotal() {
    return calcularSubtotalConDescuento() + calcularImpuestos();
  }

  /// Retorna un resumen del carrito
  Map<String, dynamic> obtenerResumen() {
    return {
      'cantidad_items': _items.length,
      'subtotal': calcularSubtotal(),
      'descuento_porcentaje': _descuentoGlobal,
      'monto_descuento': calcularMontoDescuento(),
      'subtotal_con_descuento': calcularSubtotalConDescuento(),
      'tasa_impuesto': _tasaImpuesto,
      'monto_impuestos': calcularImpuestos(),
      'total': calcularTotal(),
    };
  }

  /// Imprime el recibo del carrito
  @override
  String toString() {
    final resumen = obtenerResumen();
    final buffer = StringBuffer();

    buffer.writeln('╔═══════════════════════════════╗');
    buffer.writeln('║      CARRITO DE COMPRAS      ║');
    buffer.writeln('╠═══════════════════════════════╣');

    for (var item in _items) {
      buffer.writeln('║ ${item.toString().padRight(29)} ║');
    }

    buffer.writeln('╠═══════════════════════════════╣');
    buffer.writeln('║ Subtotal: \$${resumen['subtotal'].toString().padLeft(23)} ║');

    if (resumen['descuento_porcentaje'] > 0) {
      buffer.writeln(
          '║ Descuento ${resumen['descuento_porcentaje']}%: -\$${resumen['monto_descuento'].toString().padLeft(18)} ║');
    }

    buffer.writeln(
        '║ Impuestos (${(resumen['tasa_impuesto'] * 100).toStringAsFixed(0)}%): \$${resumen['monto_impuestos'].toString().padLeft(20)} ║');
    buffer.writeln('╠═══════════════════════════════╣');
    buffer.writeln('║ TOTAL: \$${resumen['total'].toString().padLeft(24)} ║');
    buffer.writeln('╚═══════════════════════════════╝');

    return buffer.toString();
  }
}

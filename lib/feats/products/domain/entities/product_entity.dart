class ProductEntity {
  final int? productoId;
  final String nombre;
  final int precio;
  final String? descripcion;
  final bool estaActivo;
  final bool estaDestacado;
  final int stock;
  final int categoriaId;

  const ProductEntity({
    this.productoId,
    required this.nombre,
    required this.precio,
    this.descripcion,
    required this.estaActivo,
    required this.estaDestacado,
    required this.stock,
    required this.categoriaId,
  });
}

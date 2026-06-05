import 'package:movil_transaccional/feats/products/domain/entities/product_entity.dart';

class ProductModel extends ProductEntity {
  const ProductModel({
    super.productoId,
    required super.nombre,
    required super.precio,
    super.descripcion,
    required super.estaActivo,
    required super.estaDestacado,
    required super.stock,
    required super.categoriaId,
  });

  Map<String, dynamic> toJson() => {
    if (productoId != null) 'producto_id': productoId,
    'nombre': nombre,
    'precio': precio,
    'descripcion': descripcion,
    'esta_activo': estaActivo,
    'esta_destacado': estaDestacado,
    'stock': stock,
    'categoria_id': categoriaId,
  };

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    productoId: json['producto_id'],
    nombre: json['nombre'],
    precio: json['precio'],
    descripcion: json['descripcion'],
    estaActivo: json['esta_activo'],
    estaDestacado: json['esta_destacado'],
    stock: json['stock'] ?? 0,
    categoriaId: json['categoria_id'],
  );
}

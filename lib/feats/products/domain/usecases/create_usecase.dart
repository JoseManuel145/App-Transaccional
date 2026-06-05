import 'package:movil_transaccional/feats/products/domain/entities/product_entity.dart';
import 'package:movil_transaccional/feats/products/domain/repositories/producto_repository.dart';

class CreateUseCase {
  final ProductoRepository _repository;

  CreateUseCase(this._repository);

  Future<ProductEntity> call({
    required String nombre,
    required int precio,
    String? descripcion,
    required bool estaActivo,
    required bool estaDestacado,
    required int stock,
    required int categoriaId,
  }) async {
    if (nombre.trim().isEmpty) {
      throw Exception('El nombre del producto es requerido');
    }
    if (nombre.trim().length < 3) {
      throw Exception('El nombre debe tener al menos 3 caracteres');
    }
    if (precio <= 0) {
      throw Exception('El precio debe ser mayor a 0');
    }

    final product = ProductEntity(
      nombre: nombre,
      precio: precio,
      descripcion: descripcion,
      estaActivo: estaActivo,
      estaDestacado: estaDestacado,
      stock: stock,
      categoriaId: categoriaId,
    );

    return await _repository.create(product: product);
  }
}

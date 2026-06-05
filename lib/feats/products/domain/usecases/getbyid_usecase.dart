import 'package:movil_transaccional/feats/products/domain/entities/product_entity.dart';
import 'package:movil_transaccional/feats/products/domain/repositories/producto_repository.dart';

class GetByIdUseCase {
  final ProductoRepository _repository;

  GetByIdUseCase(this._repository);

  Future<ProductEntity> call({required int productoId}) async {
    if (productoId <= 0) {
      throw Exception('El ID del producto debe ser válido');
    }

    return await _repository.getById(productoId.toString());
  }
}

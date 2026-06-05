import 'package:movil_transaccional/feats/products/domain/repositories/producto_repository.dart';

class DeleteUsecase {
  final ProductoRepository _repo;

  DeleteUsecase(this._repo);

  Future<void> call({required int productoId}) async {
    if (productoId <= 0) {
      throw Exception('El ID del producto debe ser válido');
    }
    return await _repo.delete(productId: productoId.toString());
  }
}

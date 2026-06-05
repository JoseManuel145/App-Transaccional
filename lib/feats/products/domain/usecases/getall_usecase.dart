import 'package:movil_transaccional/feats/products/domain/entities/product_entity.dart';
import 'package:movil_transaccional/feats/products/domain/repositories/producto_repository.dart';

class GetAllUseCase {
  final ProductoRepository repo;

  GetAllUseCase(this.repo);

  Future<List<ProductEntity>> call() async {

    return await repo.getAll();
  }
}

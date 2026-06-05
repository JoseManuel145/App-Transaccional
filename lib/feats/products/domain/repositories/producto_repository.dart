import 'package:movil_transaccional/feats/products/domain/entities/product_entity.dart';

abstract class ProductoRepository {
  Future<ProductEntity> create({required ProductEntity product});
  Future<ProductEntity> update({
    required String productId,
    required ProductEntity updated,
  });
  Future<void> delete({required String productId});
  Future<ProductEntity> getById(String productId);
  Future<List<ProductEntity>> getAll();
}

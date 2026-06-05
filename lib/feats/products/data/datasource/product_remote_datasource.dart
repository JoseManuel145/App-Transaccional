import 'package:movil_transaccional/feats/products/data/models/product_model.dart';

abstract class ProductRemoteDatasource {
  Future<List<ProductModel>> getAll();
  Future<ProductModel> getById(String productoId);
  Future<ProductModel> create(ProductModel product);
  Future<ProductModel> update(String productoId, ProductModel product);
  Future<void> delete(String productoId);
}

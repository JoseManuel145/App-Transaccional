import 'package:movil_transaccional/feats/products/data/datasource/product_remote_datasource.dart';
import 'package:movil_transaccional/feats/products/data/models/product_model.dart';

class ProductRemoteDatasourceImpl implements ProductRemoteDatasource {
  // Aquí deberías inyectar tu cliente HTTP
  // final HttpClient client;
  // ProductRemoteDatasourceImpl(this.client);

  @override
  Future<List<ProductModel>> getAll() async {
    // TODO: Implementar llamada HTTP GET a ProductConstants.getAll
    throw UnimplementedError();
  }

  @override
  Future<ProductModel> getById(String productoId) async {
    // TODO: Implementar llamada HTTP GET a ProductConstants.getById
    throw UnimplementedError();
  }

  @override
  Future<ProductModel> create(ProductModel product) async {
    // TODO: Implementar llamada HTTP POST a ProductConstants.create
    throw UnimplementedError();
  }

  @override
  Future<ProductModel> update(String productoId, ProductModel product) async {
    // TODO: Implementar llamada HTTP PUT/PATCH a ProductConstants.update
    throw UnimplementedError();
  }

  @override
  Future<void> delete(String productoId) async {
    // TODO: Implementar llamada HTTP DELETE a ProductConstants.delete
    throw UnimplementedError();
  }
}

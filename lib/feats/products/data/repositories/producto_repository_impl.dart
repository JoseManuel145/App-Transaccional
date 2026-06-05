import 'package:movil_transaccional/feats/products/domain/entities/product_entity.dart';
import 'package:movil_transaccional/feats/products/domain/repositories/producto_repository.dart';

import 'package:movil_transaccional/feats/products/data/datasource/product_remote_datasource.dart';
import 'package:movil_transaccional/feats/products/data/models/product_model.dart';

class ProductoRepositoryImpl implements ProductoRepository {
  final ProductRemoteDatasource _remoteDatasource;

  ProductoRepositoryImpl(this._remoteDatasource);

  @override
  Future<ProductEntity> create({required ProductEntity product}) async {
    final model = ProductModel(
      productoId: product.productoId,
      nombre: product.nombre,
      precio: product.precio,
      descripcion: product.descripcion,
      estaActivo: product.estaActivo,
      estaDestacado: product.estaDestacado,
      stock: product.stock,
      categoriaId: product.categoriaId,
    );
    return await _remoteDatasource.create(model);
  }

  @override
  Future<ProductEntity> update({required String productId, required ProductEntity updated}) async {
    final model = ProductModel(
      productoId: updated.productoId,
      nombre: updated.nombre,
      precio: updated.precio,
      descripcion: updated.descripcion,
      estaActivo: updated.estaActivo,
      estaDestacado: updated.estaDestacado,
      stock: updated.stock,
      categoriaId: updated.categoriaId,
    );
    return await _remoteDatasource.update(productId, model);
  }

  @override
  Future<void> delete({required String productId}) async {
    await _remoteDatasource.delete(productId);
  }

  @override
  Future<ProductEntity> getById(String productId) async {
    return await _remoteDatasource.getById(productId);
  }

  @override
  Future<List<ProductEntity>> getAll() async {
    return await _remoteDatasource.getAll();
  }
}


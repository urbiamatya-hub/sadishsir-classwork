import 'package:ai39b/view/model/product_model.dart';

abstract class ProductRepo {
  Future<void> addProduct(String id, ProductModel model);
  Future<void> editProduct(String id, ProductModel model);
  Future<void> deleteProduct(String id);
  Future<ProductModel> getProductById(String id);
  Future<List<ProductModel>> getProductsByCategory(String category);
  Future<List<ProductModel>> getAllProducts();
  Future<List<ProductModel>> searchProduct(String query);
}
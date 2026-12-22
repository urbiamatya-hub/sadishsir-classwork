import 'package:ai39b/view/model/product_model.dart';

abstract class ProductRepo {
  Future<void> addProduct(ProductModel model);
  Future<void> editProduct(ProductModel model);
  Future<void> deleteProduct(String id);
  Future<ProductModel> getProductById(String id);
  Future<List<ProductModel>> getAllProduct();
}
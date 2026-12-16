import 'package:ai39b/repo/product_repo.dart';
import 'package:ai39b/view/model/product_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProductRepoImpl implements ProductRepo {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _products =>
      firestore.collection("products");

  @override
  Future<void> addProduct(String id, ProductModel model) {
    return _products.doc(id).set(model.toMap());
  }

  @override
  Future<void> editProduct(String id, ProductModel model) {
    return _products.doc(id).update(model.toMap());
  }

  @override
  Future<void> deleteProduct(String id) {
    return _products.doc(id).delete();
  }

  @override
  Future<ProductModel> getProductById(String id) async {
    final doc = await _products.doc(id).get();
    final data = doc.data();
    if (data == null) {
      throw Exception("product not found");
    }
    return ProductModel.fromMap(data, id: doc.id);
  }

  @override
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    final query = await _products.where('category', isEqualTo: category).get();
    return query.docs
        .map((doc) => ProductModel.fromMap(doc.data(), id: doc.id))
        .toList();
  }

  @override
  Future<List<ProductModel>> getAllProducts() async {
    final query = await _products.get();
    return query.docs
        .map((doc) => ProductModel.fromMap(doc.data(), id: doc.id))
        .toList();
  }

  @override
  Future<List<ProductModel>> searchProduct(String query) async {
    // Firestore has no "contains" query, so filter on the client.
    final all = await getAllProducts();
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return all;
    return all
        .where((p) =>
    p.productName.toLowerCase().contains(q) ||
        p.manufacture.toLowerCase().contains(q) ||
        (p.category ?? '').toLowerCase().contains(q))
        .toList();
  }
}
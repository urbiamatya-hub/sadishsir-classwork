import 'package:ai39b/repo/product_repo.dart';
import 'package:ai39b/view/model/product_model.dart';
import 'package:flutter/material.dart';

class ProductViewModel extends ChangeNotifier {
  final ProductRepo _productRepo;

  ProductViewModel({required ProductRepo repo}) : _productRepo = repo;

  bool _loading = false;
  bool get loading => _loading;

  setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  String? _error;
  String? get error => _error;

  setError(String? value) {
    _error = value;
    notifyListeners();
  }

  ProductModel? _product;
  ProductModel? get product => _product;

  List<ProductModel>? _allProduct;
  List<ProductModel>? get allProduct => _allProduct;

  Future<bool> addProduct(ProductModel model) async {
    setLoading(true);
    setError(null);
    try {
      await _productRepo.addProduct(model);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> editProduct(ProductModel model) async {
    setLoading(true);
    setError(null);
    try {
      await _productRepo.editProduct(model);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> deleteProduct(String id) async {
    setLoading(true);
    setError(null);
    try {
      await _productRepo.deleteProduct(id);
      _allProduct?.removeWhere((p) => p.id == id);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<void> getProductById(String id) async {
    setLoading(true);
    setError(null);
    try {
      _product = await _productRepo.getProductById(id);
    } on Exception catch (e) {
      setError(e.toString());
      _product = null;
    } finally {
      setLoading(false);
    }
  }

  Future<void> getAllProduct() async {
    setLoading(true);
    setError(null);
    try {
      _allProduct = await _productRepo.getAllProduct();
    } on Exception catch (e) {
      setError(e.toString());
      _allProduct = null;
    } finally {
      setLoading(false);
    }
  }
}
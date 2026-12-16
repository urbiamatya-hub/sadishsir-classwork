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

  List<ProductModel> _allProducts = [];
  List<ProductModel> get allProducts => _allProducts;

  List<ProductModel> _searchResults = [];
  List<ProductModel> get searchResults => _searchResults;

  List<ProductModel> _categoryProducts = [];
  List<ProductModel> get categoryProducts => _categoryProducts;

  Future<bool> addProduct(String id, ProductModel model) async {
    setLoading(true);
    setError(null);
    try {
      await _productRepo.addProduct(id, model);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> editProduct(String id, ProductModel model) async {
    setLoading(true);
    setError(null);
    try {
      await _productRepo.editProduct(id, model);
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
      _allProducts.removeWhere((p) => p.id == id);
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

  Future<void> getProductsByCategory(String category) async {
    setLoading(true);
    setError(null);
    try {
      _categoryProducts = await _productRepo.getProductsByCategory(category);
    } on Exception catch (e) {
      setError(e.toString());
      _categoryProducts = [];
    } finally {
      setLoading(false);
    }
  }

  Future<void> getAllProducts() async {
    setLoading(true);
    setError(null);
    try {
      _allProducts = await _productRepo.getAllProducts();
    } on Exception catch (e) {
      setError(e.toString());
      _allProducts = [];
    } finally {
      setLoading(false);
    }
  }

  Future<void> searchProduct(String query) async {
    setLoading(true);
    setError(null);
    try {
      _searchResults = await _productRepo.searchProduct(query);
    } on Exception catch (e) {
      setError(e.toString());
      _searchResults = [];
    } finally {
      setLoading(false);
    }
  }
}
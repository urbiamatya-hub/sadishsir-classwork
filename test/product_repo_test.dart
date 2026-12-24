import 'package:ai39b/view/model/product_model.dart';
import 'package:ai39b/repo/product_repo_impl.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late FakeFirebaseFirestore fakeFirestore;
  late ProductRepoImpl repo;

  // Runs before EVERY test, so each test starts with a clean, empty database.
  setUp(() {
    fakeFirestore = FakeFirebaseFirestore();
    repo = ProductRepoImpl(db: fakeFirestore);
  });

  test('addProduct saves the product and gives it an id', () async {
    final product = ProductModel(name: 'Shoes', price: 50,id:'2' ,description:'adsf' );

    await repo.addProduct(product);

    // The repo sets the id on the model after saving.
    expect(product.id, isNotNull);
    expect(product.id.runtimeType, String);

    // And the document really exists in the (fake) database.
    final saved = await fakeFirestore.collection('products').get();
    expect(saved.docs.length, 1);
    expect(saved.docs.first['name'], 'Shoes');
  });

  test('getAllProduct returns every product', () async {
    await repo.addProduct(ProductModel(name: 'Shoes', price: 50, id:'2' ,description:'qwerty'));
    await repo.addProduct(ProductModel(name: 'Hat', price: 10, id:'' ,description:''));

    final list = await repo.getAllProduct();

    expect(list.length, 2);
    expect(list.map((p) => p.name), containsAll(['Shoes', 'Hat']));
  });

  test('getAllProduct returns an empty list when there is nothing', () async {
    // await repo.addProduct(ProductModel(name: 'Shoes', price: 50));
    // await repo.addProduct(ProductModel(name: 'Hat', price: 10));

    final list = await repo.getAllProduct();
    expect(list, isEmpty);
  });
  test('deleteproduct removes the product', () async {
    final product = ProductModel(name: 'Shoes', price: 50,id:'1' ,description:'sdffds');
    await repo.addProduct(product);

    await repo.deleteProduct(product.id);

    final list = await repo.getAllProduct();
    expect(list, isEmpty);
  });
}
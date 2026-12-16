class ProductModel {

  String? id;
  String productName;
  String price;
  String? quantity;
  String expiry;
  String manufacture;
  String? category;

  ProductModel({
    this.id,
    required this.productName,
    required this.price,
    this.quantity,
    required this.expiry,
    required this.manufacture,
    this.category,
  });

  Map<String, dynamic> toMap() {
    return {
      'productName': productName,
      'price': price,
      'quantity': quantity,
      'expiry': expiry,
      'manufacture': manufacture,
      'category': category,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map, {String? id}) {
    return ProductModel(
      id: id,
      productName: map['productName'] as String,
      price: map['price'] as String,
      quantity: map['quantity'] as String?,
      expiry: map['expiry'] as String,
      manufacture: map['manufacture'] as String,
      category: map['category'] as String?,
    );
  }
}
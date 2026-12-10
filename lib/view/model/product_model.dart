class ProductModel {
  String productName;
  String price;
  String? quantity;
  String expiry;
  String manufacture;

  ProductModel({
    required this.productName,
    required this.price,
    this.quantity,
    required this.expiry,
    required this.manufacture,
  });

  Map<String, dynamic> toMap() {
    return {
      'productName': this.productName,
      'price': this.price,
      'quantity': this.quantity,
      'expiry': this.expiry,
      'manufacture': this.manufacture,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      productName: map['productName'] as String,
      price: map['price'] as String,
      quantity: map['quantity'] as String,
      expiry: map['expiry'] as String,
      manufacture: map['manufacture'] as String,
    );
  }
}
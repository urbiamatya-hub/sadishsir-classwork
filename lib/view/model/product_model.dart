class ProductModel {
  String id;
  String name;
  String? image;
  double price;
  String description;

  ProductModel({
    required this.id,
    required this.name,
    this.image,
    required this.price,
    required this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'price': price,
      'description': description,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      image: map['image'] as String,
      price: (map['price'] as num).toDouble(),
      description: map['description'] ?? '',
    );
  }
}
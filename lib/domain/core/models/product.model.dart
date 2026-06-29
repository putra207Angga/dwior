class Product {
  final String id;
  final String name;
  final double price;
  final String image;
  final String category;
  final String? description;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.category,
    this.description,
  });

  // Helper for mock data
  factory Product.mock({
    required String id,
    required String name,
    required double price,
    required String category,
  }) {
    return Product(
      id: id,
      name: name,
      price: price,
      image: "${name.toLowerCase().replaceAll(' ', '')}.png",
      category: category,
    );
  }
}

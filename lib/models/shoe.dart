class Shoe {
  final String name;
  final String price;
  final String imagePaths;
  final String description;
  final String category;
  int quantity;

  Shoe({
    required this.name,
    required this.price,
    required this.imagePaths,
    required this.description,
    this.category = 'Sneakers',
    this.quantity = 1,
  });

  double get priceAsDouble => double.tryParse(price) ?? 0.0;
  double get totalPrice => priceAsDouble * quantity;
}
class Product {
  final String name;
  final double price;
  final String? imageUrl;
  final String? description;
  final double? originalPrice;
  final int? discount;

  Product(
    this.name,
    this.price, {
    this.imageUrl,
    this.description,
    this.originalPrice,
    this.discount,
  });
}